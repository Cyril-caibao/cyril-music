package com.cyril.app;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

import com.multitrack.app.audio.AudioBufferStore;
import com.multitrack.app.audio.PcmBuffer;
import com.multitrack.app.model.Clip;
import com.multitrack.app.model.Project;

import java.io.File;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * 多声道编辑 / 创建 3~8 声道。
 * 不挂任何悬浮按钮；入口在专业多轨编辑器的「效果 → 立体声声像」菜单：
 * - 创建多声道：把当前单/双声道片段转换为 3~8 声道（按标准布局 L/R/C/LFE/Ls/Rs/Lb/Rb/Cs），
 *   支持在已有 3~8 声道之间互相转换，已有同角色声道保留、缺少的由 L/R 上混生成；
 * - 多声道编辑：对 3~8 声道片段逐声道调节 -24~+24 dB 增益、静音、独奏、立体声监听任意声道。
 */
public final class CyrMultiChannel {
    private static final String TAG = "cyr_mch_btn";
    private static final float MIN_DB = -24f;
    private static final float MAX_DB = 24f;
    private static final int MAX_PROGRESS = (int) ((MAX_DB - MIN_DB) * 2f);
    private static final int MIN_CH = 3;
    private static final int MAX_CH = 8;

    private static Activity activity;
    private static volatile Object editorState;
    private static Dialog dialog;
    private static String dialogBufId;
    private static boolean creating;
    private static boolean appending;
    private static boolean denoising;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private CyrMultiChannel() {
    }

    /** EditorScreen 注入：只缓存 Activity / EditorState 并挂电平表，不创建任何悬浮按钮。 */
    public static void attach(Activity a, Object state) {
        if (a == null) return;
        boolean changed = activity != a;
        activity = a;
        editorState = state;
        if (changed) {
            try {
                View old = a.getWindow().getDecorView().findViewWithTag(TAG);
                if (old != null && old.getParent() instanceof ViewGroup) {
                    ((ViewGroup) old.getParent()).removeView(old);
                }
            } catch (Throwable ignored) {
            }
            try { CyrChannelMeter.attach(a); } catch (Throwable ignored) { }
        }
    }

    public static void detach() {
        try { if (dialog != null) dialog.dismiss(); } catch (Throwable ignored) { }
        dialog = null;
        dialogBufId = null;
        try { CyrFfmpeg.stopMonitor(); } catch (Throwable ignored) { }
        try { CyrChannelMeter.detach(); } catch (Throwable ignored) { }
        activity = null;
        editorState = null;
        creating = false;
    }

    // ------------------------------------------------------------ 菜单入口

    /** 效果 → 立体声声像 → 多声道编辑… */
    public static void openFromMenu(Object state) {
        if (state != null) editorState = state;
        Activity a = resolveActivity(state);
        if (a == null) {
            toast("请先进入多轨编辑器再打开多声道编辑");
            return;
        }
        openDialog(a, false);
    }

    /** 效果 → 立体声声像 → 创建多声道…（3~8 声道） */
    public static void openCreateMulti(Object state) {
        if (state != null) editorState = state;
        Activity a = resolveActivity(state);
        if (a == null) {
            toast("请先进入多轨编辑器再创建多声道");
            return;
        }
        openDialog(a, true);
    }

    /** 兼容旧入口名。 */
    public static void openCreateThree(Object state) {
        openCreateMulti(state);
    }

    private static Activity resolveActivity(Object state) {
        Activity a = activity;
        if (a != null && !a.isFinishing() && !a.isDestroyed()) return a;
        Object st = state != null ? state : editorState;
        if (st != null) {
            try {
                Field f = st.getClass().getDeclaredField("appContext");
                f.setAccessible(true);
                Object c = f.get(st);
                a = unwrapActivity(c);
                if (a != null) return a;
            } catch (Throwable ignored) {
            }
        }
        try {
            Context c = AppCtxProvider.app();
            return unwrapActivity(c);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Activity unwrapActivity(Object c) {
        while (c instanceof Context) {
            if (c instanceof Activity) return (Activity) c;
            if (c instanceof ContextWrapper) {
                Context base = ((ContextWrapper) c).getBaseContext();
                if (base == c) break;
                c = base;
            } else {
                break;
            }
        }
        return null;
    }

    private static void openDialog(final Activity a, boolean focusCreate) {
        List<Object> clips = CyrFfmpeg.editableClips();
        if (clips.isEmpty()) {
            toast("当前工程没有音频片段，请先导入音频");
            return;
        }
        int idx = 0;
        Object selected = CyrFfmpeg.selectedClip(editorState);
        if (selected != null) {
            for (int i = 0; i < clips.size(); i++) {
                if (clips.get(i) == selected) { idx = i; break; }
            }
        }
        showClipDialog(a, clips, idx, focusCreate);
    }

    private static int indexOfClip(List<Object> clips, Object clip) {
        if (clips == null || clip == null) return -1;
        for (int i = 0; i < clips.size(); i++) {
            if (clips.get(i) == clip) return i;
        }
        return -1;
    }

    private static void reopenClip(Activity a, Object clip, boolean focusCreate) {
        if (a == null || a.isFinishing() || a.isDestroyed()) return;
        List<Object> fresh = CyrFfmpeg.editableClips();
        if (fresh.isEmpty()) return;
        int idx = indexOfClip(fresh, clip);
        if (idx < 0) idx = 0;
        showClipDialog(a, fresh, idx, focusCreate);
    }

    // ------------------------------------------------------------ 面板

    private static void showClipDialog(final Activity a, final List<Object> clips, final int idx, final boolean focusCreate) {
        if (clips == null || clips.isEmpty()) return;
        final Object clip = clips.get(idx % clips.size());
        final String bufId = CyrFfmpeg.clipBufferIdOf(clip);
        final int ch = CyrFfmpeg.clipChannelsOf(clip);
        if (bufId == null || ch <= 0) {
            toast("当前片段没有可编辑的音频数据");
            return;
        }
        try { CyrFfmpeg.stopMonitor(); } catch (Throwable ignored) { }
        try { if (dialog != null) dialog.dismiss(); } catch (Throwable ignored) { }
        dialog = null;
        dialogBufId = bufId;

        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(a, 16), dp(a, 14), dp(a, 16), dp(a, 14));
        GradientDrawable rootBg = new GradientDrawable();
        rootBg.setColor(Color.parseColor("#F2121B28"));
        rootBg.setCornerRadius(dp(a, 16));
        rootBg.setStroke(dp(a, 1), Color.parseColor("#33FFFFFF"));
        root.setBackground(rootBg);

        // 标题栏
        LinearLayout header = new LinearLayout(a);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = new TextView(a);
        title.setText("多声道编辑（3–16 声道）");
        title.setTextSize(16);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(Color.parseColor("#E8F7FF"));
        header.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        if (clips.size() > 1) {
            Button next = smallButton(a, "切换片段", false, false);
            LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(dp(a, 70), dp(a, 32));
            nlp.rightMargin = dp(a, 6);
            next.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    showClipDialog(a, clips, (idx + 1) % clips.size(), false);
                }
            });
            header.addView(next, nlp);
        }
        Button close = smallButton(a, "关闭", false, false);
        close.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (dialog != null) dialog.dismiss();
            }
        });
        header.addView(close, new LinearLayout.LayoutParams(dp(a, 54), dp(a, 32)));
        root.addView(header);

        TextView info = new TextView(a);
        info.setText(CyrFfmpeg.clipNameOf(clip) + " · " + ch + " 声道（" + layoutName(ch) + "）");
        info.setTextSize(12);
        info.setTextColor(Color.parseColor("#B8D6EE"));
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ilp.topMargin = dp(a, 6);
        root.addView(info, ilp);

        // 所有片段都可以创建 / 转换 3~8 声道；3 声道以上同时显示逐声道编辑。
        root.addView(buildCreateSection(a, clip, ch, focusCreate), matchingWrap(a, 10));
        if (ch > 2) {
            buildChannelEditor(a, root, clips, idx, clip, bufId, ch);
        }

        ScrollView sv = new ScrollView(a);
        sv.setFillViewport(true);
        sv.addView(root, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        Dialog d = new Dialog(a);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);
        d.setContentView(sv);
        Window w = d.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(0));
            WindowManager.LayoutParams lp = w.getAttributes();
            int sw = a.getResources().getDisplayMetrics().widthPixels;
            int sh = a.getResources().getDisplayMetrics().heightPixels;
            lp.width = (int) (sw * (ch <= 2 ? 0.90f : 0.92f));
            lp.height = ch <= 2 ? WindowManager.LayoutParams.WRAP_CONTENT : (int) (sh * 0.86f);
            lp.gravity = Gravity.CENTER;
            w.setAttributes(lp);
        }
        final String thisBuf = bufId;
        d.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface di) {
                if (dialog == d) {
                    if (thisBuf.equals(dialogBufId)) {
                        try { CyrFfmpeg.stopMonitor(); } catch (Throwable ignored) { }
                        dialogBufId = null;
                    }
                    dialog = null;
                }
            }
        });
        dialog = d;
        d.show();
    }

    private static LinearLayout.LayoutParams matchingWrap(Activity a, int topDp) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(a, topDp);
        return lp;
    }

    // ------------------------------------------------------------ 创建 / 转换 3~8 声道

    private static View buildCreateSection(final Activity a, final Object clip, final int ch, boolean focusCreate) {
        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(a, 12), dp(a, 11), dp(a, 12), dp(a, 11));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor("#24101A26"));
        bg.setCornerRadius(dp(a, 10));
        bg.setStroke(dp(a, 1), Color.parseColor("#22FFFFFF"));
        box.setBackground(bg);

        TextView head = new TextView(a);
        head.setText(ch <= 2 ? "创建多声道（3–8 声道）" : "转换声道数（3–8 声道 · 可添加歌曲扩展至 16 声道）");
        head.setTextSize(14);
        head.setTypeface(Typeface.DEFAULT_BOLD);
        head.setTextColor(Color.parseColor("#D9F4FF"));
        box.addView(head);

        // 3 4 5 6 7 8 选择行
        final int[] target = new int[]{ch >= MIN_CH && ch <= MAX_CH ? ch : 3};
        final Button[] chips = new Button[MAX_CH - MIN_CH + 1];
        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        for (int i = 0; i < chips.length; i++) {
            final int val = MIN_CH + i;
            Button chip = smallButton(a, String.valueOf(val), false, false);
            chip.setTextSize(12);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, dp(a, 34), 1f);
            clp.leftMargin = dp(a, 2);
            clp.rightMargin = dp(a, 2);
            chips[i] = chip;
            row.addView(chip, clp);
        }
        LinearLayout.LayoutParams rlp = matchingWrap(a, 8);
        box.addView(row, rlp);

        final TextView desc = new TextView(a);
        desc.setTextSize(11);
        desc.setTextColor(Color.parseColor("#C7D8E8"));
        desc.setLineSpacing(dp(a, 2), 1f);
        box.addView(desc, matchingWrap(a, 8));

        final Button create = smallButton(a, "创建 3 声道", true, false);
        create.setTextSize(13);
        create.setTypeface(Typeface.DEFAULT_BOLD);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 44));
        clp.topMargin = dp(a, 10);
        box.addView(create, clp);

        final TextView status = new TextView(a);
        status.setText("");
        status.setTextSize(11);
        status.setTextColor(Color.parseColor("#8FD8FF"));
        status.setGravity(Gravity.CENTER);
        box.addView(status, matchingWrap(a, 6));

        final Runnable applyUi = new Runnable() {
            @Override public void run() {
                updateCreateUi(a, ch, target[0], chips, desc, create);
            }
        };
        for (int i = 0; i < chips.length; i++) {
            final int val = MIN_CH + i;
            chips[i].setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    target[0] = val;
                    applyUi.run();
                }
            });
        }
        applyUi.run();

        create.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (ch > 2 && target[0] == ch) return;
                beginCreateMulti(a, clip, target[0], create, status);
            }
        });
        return box;
    }

    private static void updateCreateUi(Activity a, int currentCh, int selected,
                                       Button[] chips, TextView desc, Button create) {
        for (int i = 0; i < chips.length; i++) {
            int val = MIN_CH + i;
            styleSmallButton(chips[i], val == selected, false);
        }
        boolean same = currentCh > 2 && selected == currentCh;
        if (same) {
            create.setText("当前已是 " + selected + " 声道");
            create.setEnabled(false);
            create.setAlpha(0.55f);
        } else {
            create.setText((currentCh <= 2 ? "创建 " : "转换为 ") + selected + " 声道");
            create.setEnabled(!creating);
            create.setAlpha(creating ? 0.6f : 1f);
        }
        StringBuilder sb = new StringBuilder();
        sb.append("布局：").append(layoutName(selected)).append("\n");
        if (selected == 3) {
            sb.append("• L / R 保留原左右声道，C = (L + R) / 2\n");
        } else if (selected == 4) {
            sb.append("• L / R 保留，Ls / Rs 为四声道环绕（由 L/R 上混）\n");
        } else if (selected == 5) {
            sb.append("• 5.0：L / R / C / Ls / Rs\n");
        } else if (selected == 6) {
            sb.append("• 5.1：L / R / C / LFE(120Hz 低通) / Ls / Rs\n");
        } else if (selected == 7) {
            sb.append("• 6.1：L / R / C / LFE / Ls / Rs / Cs\n");
        } else {
            sb.append("• 7.1：L / R / C / LFE / Ls / Rs / Lb / Rb\n");
        }
        sb.append("• 已有同角色声道原样保留，缺少的声道由 L/R 上混生成\n");
        if (same) {
            sb.append("• 当前片段已是 ").append(selected).append(" 声道；可在下方逐声道编辑，或选择其他声道数转换\n");
        } else {
            sb.append("• 转换后可逐声道调节增益 / 静音 / 独奏 / 监听；导出保留 ")
                    .append(selected).append(" 声道，原片段可用「回退」恢复");
        }
        desc.setText(sb.toString());
    }

    // ------------------------------------------------------------ 逐声道编辑

    /** 3~8 声道片段：逐声道增益 / 静音 / 独奏 / 监听。 */
    private static void buildChannelEditor(final Activity a, LinearLayout root,
                                           final List<Object> clips, final int idx,
                                           final Object clip, final String bufId, final int ch) {
        final float[] gains = CyrFfmpeg.channelGainsDb(bufId, ch);
        final boolean[] mutes = CyrFfmpeg.channelMutes(bufId, ch);
        final boolean[] solos = CyrFfmpeg.channelSolos(bufId, ch);

        TextView note = new TextView(a);
        note.setText("逐声道编辑（" + ch + " 声道）：滑块调增益 -24~+24 dB；静音 / 独奏作用于播放、电平表与多声道导出；点「监听」用立体声单独试听该声道。");
        note.setTextSize(10);
        note.setTextColor(Color.parseColor("#8FA6BB"));
        LinearLayout.LayoutParams nlp = matchingWrap(a, 2);
        nlp.bottomMargin = dp(a, 6);
        root.addView(note, nlp);

        Button addAudio = smallButton(a, ch >= 16 ? "已达 16 声道上限" : ("＋ 添加歌曲 / 音频为第 " + (ch + 1) + " 声道"), ch < 16, false);
        addAudio.setTextSize(12);
        addAudio.setTypeface(Typeface.DEFAULT_BOLD);
        if (ch >= 16) {
            addAudio.setEnabled(false);
            addAudio.setAlpha(0.55f);
        } else {
            addAudio.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    showAddChooser(a, clip, bufId, ch);
                }
            });
        }
        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 40));
        alp.topMargin = dp(a, 2);
        alp.bottomMargin = dp(a, 4);
        root.addView(addAudio, alp);
        TextView addNote = new TextView(a);
        addNote.setText("可从工程里其他歌曲/片段选择，或从手机文件导入一首歌追加为最后一个声道（如 5.1 → 第 7 声道）；自动下混单声道、重采样并裁剪/补静音对齐当前片段长度，原声道与增益/静音设置保留。");
        addNote.setTextSize(9.5f);
        addNote.setTextColor(Color.parseColor("#7F96AB"));
        addNote.setLineSpacing(dp(a, 2), 1f);
        LinearLayout.LayoutParams anlp = matchingWrap(a, 2);
        anlp.bottomMargin = dp(a, 8);
        root.addView(addNote, anlp);

        // 4.0.60：多声道 CYL 专属的「全部声道降噪」入口（原立体声降噪路径不动）
        final Button denoiseAll = smallButton(a, "多声道降噪（全部声道 · 80Hz / -50dB）", true, false);
        denoiseAll.setTextSize(12.5f);
        denoiseAll.setTypeface(Typeface.DEFAULT_BOLD);
        denoiseAll.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                beginDenoiseMulti(a, clip, bufId, ch, denoiseAll);
            }
        });
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 40));
        dlp.bottomMargin = dp(a, 3);
        root.addView(denoiseAll, dlp);
        TextView denoiseNote = new TextView(a);
        denoiseNote.setText("对第 1~" + ch + " 声道逐一声道执行高通 + 门限降噪（L/R 使用当前编辑值，3 声道起从源 WAV 流式读取）；生成新缓冲，可用「回退」撤销；原有逐声道增益 / 静音 / 独奏保留。");
        denoiseNote.setTextSize(9.5f);
        denoiseNote.setTextColor(Color.parseColor("#7F96AB"));
        denoiseNote.setLineSpacing(dp(a, 2), 1f);
        LinearLayout.LayoutParams dnlp = matchingWrap(a, 2);
        dnlp.bottomMargin = dp(a, 8);
        root.addView(denoiseNote, dnlp);

        final List<Button> monButtons = new ArrayList<>();
        final List<Button> muteButtons = new ArrayList<>();
        final List<Button> soloButtons = new ArrayList<>();

        for (int i = 0; i < ch; i++) {
            final int ci = i;
            LinearLayout box = new LinearLayout(a);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setPadding(dp(a, 10), dp(a, 8), dp(a, 10), dp(a, 6));
            GradientDrawable rowBg = new GradientDrawable();
            rowBg.setColor(Color.parseColor("#24101A26"));
            rowBg.setCornerRadius(dp(a, 10));
            box.setBackground(rowBg);

            LinearLayout top = new LinearLayout(a);
            top.setOrientation(LinearLayout.HORIZONTAL);
            top.setGravity(Gravity.CENTER_VERTICAL);

            TextView name = new TextView(a);
            name.setText((i + 1) + " " + CyrFfmpeg.channelNameFor(bufId, i, ch));
            name.setTextSize(12);
            name.setTypeface(Typeface.DEFAULT_BOLD);
            name.setTextColor(Color.parseColor("#D9F4FF"));
            top.addView(name, new LinearLayout.LayoutParams(dp(a, 72), ViewGroup.LayoutParams.WRAP_CONTENT));

            final Button mon = smallButton(a, "监听", false, false);
            LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(dp(a, 50), dp(a, 30));
            mlp.rightMargin = dp(a, 4);
            top.addView(mon, mlp);
            monButtons.add(mon);

            final Button mute = smallButton(a, mutes[ci] ? "已静音" : "静音", mutes[ci], true);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(dp(a, 56), dp(a, 30));
            tlp.rightMargin = dp(a, 4);
            top.addView(mute, tlp);
            muteButtons.add(mute);

            final Button solo = smallButton(a, solos[ci] ? "独奏中" : "独奏", solos[ci], false);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(dp(a, 54), dp(a, 30));
            top.addView(solo, slp);
            soloButtons.add(solo);

            final TextView gainVal = new TextView(a);
            gainVal.setText(signedDb(gains[ci]));
            gainVal.setTextSize(11);
            gainVal.setGravity(Gravity.END);
            gainVal.setTextColor(Color.parseColor("#D9F4FF"));
            top.addView(gainVal, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            box.addView(top);

            SeekBar sb = new SeekBar(a);
            sb.setMax(MAX_PROGRESS);
            int prog = Math.round((gains[ci] - MIN_DB) * 2f);
            if (prog < 0) prog = 0;
            if (prog > MAX_PROGRESS) prog = MAX_PROGRESS;
            sb.setProgress(prog);
            try {
                sb.setProgressTintList(android.content.res.ColorStateList.valueOf(Color.parseColor("#4FC3F7")));
                sb.setThumbTintList(android.content.res.ColorStateList.valueOf(Color.parseColor("#8FD8FF")));
            } catch (Throwable ignored) {
            }
            sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override public void onProgressChanged(SeekBar seekBar, int p, boolean fromUser) {
                    float db = p / 2f + MIN_DB;
                    if (fromUser) {
                        CyrUndo.beforeChange();
                        CyrFfmpeg.setChannelGainDb(bufId, ci, db);
                        CyrFfmpeg.refreshMonitorGain(bufId, ci);
                    }
                    gainVal.setText(signedDb(db));
                }

                @Override public void onStartTrackingTouch(SeekBar seekBar) {
                }

                @Override public void onStopTrackingTouch(SeekBar seekBar) {
                }
            });
            box.addView(sb, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 32)));

            final boolean[] muteState = new boolean[]{mutes[ci]};
            final boolean[] soloState = new boolean[]{solos[ci]};
            mon.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    int active = CyrFfmpeg.monitorChannelFor(bufId);
                    if (active == ci) {
                        CyrFfmpeg.setMonitorChannel(null, -1);
                    } else {
                        CyrFfmpeg.setMonitorChannel(bufId, ci);
                    }
                    refreshMonitorButtons(monButtons, bufId, ch);
                }
            });
            mute.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    CyrUndo.beforeChange();
                    muteState[0] = !muteState[0];
                    CyrFfmpeg.setChannelMute(bufId, ci, muteState[0]);
                    CyrFfmpeg.refreshMonitorGain(bufId, ci);
                    styleSmallButton(mute, muteState[0], true);
                    mute.setText(muteState[0] ? "已静音" : "静音");
                }
            });
            solo.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    CyrUndo.beforeChange();
                    soloState[0] = !soloState[0];
                    CyrFfmpeg.setChannelSolo(bufId, ci, soloState[0]);
                    styleSmallButton(solo, soloState[0], false);
                    solo.setText(soloState[0] ? "独奏中" : "独奏");
                }
            });

            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.bottomMargin = dp(a, 6);
            root.addView(box, blp);
        }

        refreshMonitorButtons(monButtons, bufId, ch);

        LinearLayout footer = new LinearLayout(a);
        footer.setOrientation(LinearLayout.HORIZONTAL);
        footer.setGravity(Gravity.CENTER_VERTICAL);
        Button reset = smallButton(a, "全部重置", false, false);
        reset.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                CyrUndo.beforeChange();
                CyrFfmpeg.resetChannelEdits(bufId);
                CyrFfmpeg.stopMonitor();
                reopenClip(a, clip, false);
            }
        });
        footer.addView(reset, new LinearLayout.LayoutParams(0, dp(a, 38), 1f));
        root.addView(footer, matchingWrap(a, 4));
    }

    // ------------------------------------------------------------ 添加歌曲 / 音频为声道

    private static void showAddChooser(final Activity a, final Object clip, final String bufId, final int ch) {
        if (appending) {
            toast("正在处理上一首音频，请稍候…");
            return;
        }
        if (ch >= 16) {
            toast("已达 16 声道上限，无法继续添加");
            return;
        }
        final Dialog choose = new Dialog(a);
        choose.requestWindowFeature(Window.FEATURE_NO_TITLE);
        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(a, 16), dp(a, 14), dp(a, 16), dp(a, 14));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor("#F2121B28"));
        bg.setCornerRadius(dp(a, 16));
        bg.setStroke(dp(a, 1), Color.parseColor("#33FFFFFF"));
        root.setBackground(bg);

        TextView title = new TextView(a);
        title.setText("添加歌曲 / 音频为第 " + (ch + 1) + " 声道");
        title.setTextSize(16);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(Color.parseColor("#E8F7FF"));
        root.addView(title);

        TextView note = new TextView(a);
        note.setText("当前片段：" + ch + " 声道（" + layoutName(ch) + "）。选择工程内已有的歌曲片段，或从手机文件导入；会自动下混为单声道、重采样并裁剪/补静音对齐到当前片段长度，叠加到最后一个声道。");
        note.setTextSize(11);
        note.setTextColor(Color.parseColor("#A9C0D4"));
        note.setLineSpacing(dp(a, 2), 1f);
        root.addView(note, matchingWrap(a, 6));

        final List<Object> clips = CyrFfmpeg.editableClips();
        int listed = 0;
        for (int i = 0; i < clips.size(); i++) {
            final Object c = clips.get(i);
            if (c == clip) continue;
            final String cname = CyrFfmpeg.clipNameOf(c);
            final int cch = CyrFfmpeg.clipChannelsOf(c);
            Button item = smallButton(a, "＋ " + shortLabel(cname) + "  ·  " + cch + " 声道", false, false);
            item.setTextSize(12);
            item.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    choose.dismiss();
                    beginAppendFromClip(a, clip, c, cname);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 42));
            lp.topMargin = dp(a, 7);
            root.addView(item, lp);
            listed++;
        }
        if (listed == 0) {
            TextView empty = new TextView(a);
            empty.setText("工程里没有其他音频片段，可点下方从手机文件导入。");
            empty.setTextSize(11);
            empty.setTextColor(Color.parseColor("#8FA6BB"));
            root.addView(empty, matchingWrap(a, 8));
        }

        Button imp = smallButton(a, "从手机 / 文件管理器选择音频…", true, false);
        imp.setTextSize(12.5f);
        imp.setTypeface(Typeface.DEFAULT_BOLD);
        imp.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                choose.dismiss();
                CyrStreamPickerActivity.open(a, new CyrStreamPickerActivity.Callback() {
                    @Override public void onPicked(Uri uri, String displayName) {
                        beginAppendFromUri(a, clip, uri, displayName);
                    }
                    @Override public void onCancel() {
                        toast("已取消选择音频");
                    }
                }, "audio/*");
            }
        });
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 44));
        ilp.topMargin = dp(a, 12);
        root.addView(imp, ilp);

        Button cancel = smallButton(a, "取消", false, false);
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { choose.dismiss(); }
        });
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 38));
        clp.topMargin = dp(a, 8);
        root.addView(cancel, clp);

        ScrollView sv = new ScrollView(a);
        sv.setFillViewport(true);
        sv.addView(root, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        choose.setContentView(sv);
        choose.setCanceledOnTouchOutside(true);
        Window w = choose.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(0));
            WindowManager.LayoutParams lp = w.getAttributes();
            int sw = a.getResources().getDisplayMetrics().widthPixels;
            int sh = a.getResources().getDisplayMetrics().heightPixels;
            lp.width = (int) (sw * 0.90f);
            lp.height = WindowManager.LayoutParams.WRAP_CONTENT;
            lp.gravity = Gravity.CENTER;
            w.setAttributes(lp);
        }
        choose.show();
    }

    private static void beginAppendFromClip(final Activity a, final Object clip, final Object sourceClip, final String label) {
        PcmBuffer add = CyrFfmpeg.clipPcmOf(sourceClip);
        if (add == null) {
            toast("所选片段没有可用的音频数据");
            return;
        }
        startAppend(a, clip, add, null, label);
    }

    private static void beginAppendFromUri(final Activity a, final Object clip, final Uri uri, final String displayName) {
        if (uri == null) return;
        startAppend(a, clip, null, uri, displayName);
    }

    private static void startAppend(final Activity a, final Object clip, final PcmBuffer directAdd,
                                    final Uri uri, final String displayName) {
        if (appending) {
            toast("正在处理上一首音频，请稍候…");
            return;
        }
        appending = true;
        final Context ctx = a.getApplicationContext();
        toast("正在解码并添加为声道…");
        new Thread(new Runnable() {
            @Override public void run() {
                CyrFfmpeg.MultiChannelResult res = null;
                Throwable err = null;
                String oldId = null;
                PcmBuffer oldPcm = null;
                try {
                    PcmBuffer add = directAdd;
                    if (add == null) {
                        add = CyrFfmpeg.decodePcm(ctx, uri, displayName);
                        if (add == null) throw new Exception("音频解码失败（请换一个音频文件）");
                    }
                    PcmBuffer src = CyrFfmpeg.clipPcmOf(clip);
                    if (src == null) throw new Exception("当前片段没有音频数据");
                    oldId = CyrFfmpeg.clipBufferIdOf(clip);
                    oldPcm = src;
                    File dir = new File(ctx.getFilesDir(), "cyr_mch");
                    res = CyrFfmpeg.appendAudioChannel(dir, src, add);
                } catch (Throwable t) {
                    err = t;
                }
                final CyrFfmpeg.MultiChannelResult fres = res;
                final Throwable ferr = err;
                final String foldId = oldId;
                final PcmBuffer foldPcm = oldPcm;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        finishAppend(a, clip, fres, foldId, foldPcm, displayName, ferr);
                    }
                });
            }
        }, "cyr-mch-add").start();
    }

    private static void finishAppend(Activity a, Object clip, CyrFfmpeg.MultiChannelResult res,
                                     String oldId, PcmBuffer oldPcm, String displayName, Throwable err) {
        appending = false;
        if (err != null) {
            String em = err.getMessage() == null ? err.getClass().getSimpleName() : err.getMessage();
            toast("添加声道失败：" + em);
            return;
        }
        if (res == null || res.pcm == null) {
            toast("添加声道失败：没有生成新的多声道数据");
            return;
        }
        try {
            if (!(clip instanceof Clip)) throw new Exception("片段不存在");
            Clip c = (Clip) clip;
            CyrUndo.beforeChange();
            String newId = "mch" + res.channels + "_" + System.nanoTime();
            if (oldPcm != null) {
                try { res.pcm.setPeaks(oldPcm.getPeaks()); } catch (Throwable ignored) { }
            }
            AudioBufferStore.INSTANCE.put(newId, res.pcm);
            AudioBufferStore.INSTANCE.retain(newId);
            c.setBufferId(newId);
            if (oldId != null && !oldId.isEmpty() && !oldId.equals(newId)) {
                CyrFfmpeg.copyChannelEdits(oldId, newId);
                try { AudioBufferStore.INSTANCE.release(oldId); } catch (Throwable ignored) { }
            }
            String shortName = shortLabel(displayName);
            CyrFfmpeg.setChannelLabel(newId, res.channels - 1, shortName);
            try { Project.INSTANCE.notifyChanged(); } catch (Throwable ignored) { }
            reopenClip(a, clip, false);
            toast("已将「" + shortName + "」添加为第 " + res.channels + " 声道（" + layoutName(res.channels) + "）");
        } catch (Throwable t) {
            String em = t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage();
            toast("应用声道失败：" + em);
        }
    }

    private static String shortLabel(String name) {
        if (name == null) return "附加";
        String n = name.trim();
        int slash = Math.max(n.lastIndexOf('/'), n.lastIndexOf('\\'));
        if (slash >= 0) n = n.substring(slash + 1);
        int dot = n.lastIndexOf('.');
        if (dot > 0) n = n.substring(0, dot);
        n = n.trim();
        if (n.isEmpty()) return "附加";
        if (n.length() > 8) n = n.substring(0, 8);
        return n;
    }

    // ------------------------------------------------------------ 多声道降噪（4.0.60）

    private static void beginDenoiseMulti(final Activity a, final Object clip, final String bufId,
                                          final int ch, final Button btn) {
        if (denoising) return;
        if (ch < 3) return;
        denoising = true;
        if (btn != null) { btn.setEnabled(false); btn.setAlpha(0.6f); btn.setText("正在降噪 " + ch + " 个声道…"); }
        new Thread(new Runnable() {
            @Override public void run() {
                CyrFfmpeg.MultiChannelResult res = null;
                Throwable err = null;
                try {
                    PcmBuffer src = CyrFfmpeg.clipPcmOf(clip);
                    if (src == null) throw new Exception("找不到当前片段的音频数据");
                    File dir = new File(a.getFilesDir(), "cyr_mch");
                    res = CyrFfmpeg.denoiseMultiChannelBuffer(dir, src);
                } catch (Throwable t) {
                    err = t;
                }
                final CyrFfmpeg.MultiChannelResult fres = res;
                final Throwable ferr = err;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        denoising = false;
                        if (btn != null) {
                            btn.setEnabled(true);
                            btn.setAlpha(1f);
                            btn.setText("多声道降噪（全部声道 · 80Hz / -50dB）");
                        }
                        if (ferr != null) {
                            String em = ferr.getMessage() == null ? ferr.getClass().getSimpleName() : ferr.getMessage();
                            toast("多声道降噪失败：" + em);
                            return;
                        }
                        if (fres == null || fres.pcm == null) {
                            toast("多声道降噪失败：没有生成新的音频数据");
                            return;
                        }
                        try {
                            if (!(clip instanceof Clip)) throw new Exception("片段不存在");
                            Clip c = (Clip) clip;
                            CyrUndo.beforeChange();
                            String oldId = c.getBufferId();
                            String newId = "mchd" + fres.channels + "_" + System.nanoTime();
                            PcmBuffer old = CyrFfmpeg.clipPcmOf(clip);
                            if (old != null) {
                                try { fres.pcm.setPeaks(old.getPeaks()); } catch (Throwable ignored) { }
                            }
                            AudioBufferStore.INSTANCE.put(newId, fres.pcm);
                            AudioBufferStore.INSTANCE.retain(newId);
                            c.setBufferId(newId);
                            if (oldId != null && !oldId.isEmpty() && !oldId.equals(newId)) {
                                try { CyrFfmpeg.copyChannelEdits(oldId, newId); } catch (Throwable ignored) { }
                                try { AudioBufferStore.INSTANCE.release(oldId); } catch (Throwable ignored) { }
                            }
                            try { Project.INSTANCE.notifyChanged(); } catch (Throwable ignored) { }
                            reopenClip(a, clip, false);
                            toast("已完成 " + fres.channels + " 声道降噪（80Hz 高通 / -50dB 门限），可回退撤销");
                        } catch (Throwable t) {
                            String em = t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage();
                            toast("应用多声道降噪失败：" + em);
                        }
                    }
                });
            }
        }, "cyr-denoise-mch").start();
    }

    // ------------------------------------------------------------ 创建 / 转换多声道

    private static void beginCreateMulti(final Activity a, final Object clip, final int targetCh,
                                         final Button createBtn, final TextView status) {
        if (creating) return;
        if (targetCh < MIN_CH || targetCh > MAX_CH) return;
        creating = true;
        createBtn.setEnabled(false);
        createBtn.setAlpha(0.6f);
        createBtn.setText("正在创建 " + targetCh + " 声道…");
        status.setText("正在生成 " + targetCh + " 声道 WAV（" + layoutName(targetCh) + "）…");
        new Thread(new Runnable() {
            @Override public void run() {
                CyrFfmpeg.MultiChannelResult res = null;
                Throwable err = null;
                try {
                    PcmBuffer src = CyrFfmpeg.clipPcmOf(clip);
                    if (src == null) throw new Exception("找不到当前片段的音频数据");
                    File dir = new File(a.getFilesDir(), "cyr_mch");
                    res = CyrFfmpeg.buildMultiChannelBuffer(dir, src, targetCh);
                } catch (Throwable t) {
                    err = t;
                }
                final CyrFfmpeg.MultiChannelResult fres = res;
                final Throwable ferr = err;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        creating = false;
                        if (ferr != null) {
                            createBtn.setEnabled(true);
                            createBtn.setAlpha(1f);
                            createBtn.setText("重试创建 " + targetCh + " 声道");
                            String em = ferr.getMessage() == null ? ferr.getClass().getSimpleName() : ferr.getMessage();
                            status.setText("创建失败：" + em);
                            toast("创建 " + targetCh + " 声道失败：" + em);
                            return;
                        }
                        try {
                            if (!(clip instanceof Clip)) throw new Exception("片段不存在");
                            Clip c = (Clip) clip;
                            CyrUndo.beforeChange();
                            String oldId = c.getBufferId();
                            String newId = "mch" + targetCh + "_" + System.nanoTime();
                            PcmBuffer old = CyrFfmpeg.clipPcmOf(clip);
                            if (old != null) {
                                try { fres.pcm.setPeaks(old.getPeaks()); } catch (Throwable ignored) { }
                            }
                            AudioBufferStore.INSTANCE.put(newId, fres.pcm);
                            AudioBufferStore.INSTANCE.retain(newId);
                            c.setBufferId(newId);
                            if (oldId != null && !oldId.isEmpty() && !oldId.equals(newId)) {
                                try { AudioBufferStore.INSTANCE.release(oldId); } catch (Throwable ignored) { }
                            }
                            try { Project.INSTANCE.notifyChanged(); } catch (Throwable ignored) { }
                            reopenClip(a, clip, false);
                            toast("已创建 " + targetCh + " 声道（" + layoutName(targetCh) + "），可逐声道调节");
                        } catch (Throwable t) {
                            createBtn.setEnabled(true);
                            createBtn.setAlpha(1f);
                            createBtn.setText("重试创建 " + targetCh + " 声道");
                            String em = t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage();
                            status.setText("应用失败：" + em);
                            toast("创建 " + targetCh + " 声道失败：" + em);
                        }
                    }
                });
            }
        }, "cyr-create-mch").start();
    }

    // ------------------------------------------------------------ 小工具

    private static String layoutName(int ch) {
        switch (ch) {
            case 1: return "单声道";
            case 2: return "立体声";
            case 3: return "L / R / C";
            case 4: return "L / R / Ls / Rs · 4.0";
            case 5: return "L / R / C / Ls / Rs · 5.0";
            case 6: return "L / R / C / LFE / Ls / Rs · 5.1";
            case 7: return "L / R / C / LFE / Ls / Rs / Cs · 6.1";
            case 8: return "L / R / C / LFE / Ls / Rs / Lb / Rb · 7.1";
            default: return "扩展多声道 · " + ch + "CH";
        }
    }

    private static void refreshMonitorButtons(List<Button> btns, String bufId, int ch) {
        int active = CyrFfmpeg.monitorChannelFor(bufId);
        for (int i = 0; i < btns.size() && i < ch; i++) {
            Button b = btns.get(i);
            boolean on = i == active;
            styleSmallButton(b, on, false);
            b.setText(on ? "监听中" : "监听");
        }
    }

    private static Button smallButton(Activity a, String text, boolean active, boolean danger) {
        Button b = new Button(a);
        b.setText(text);
        b.setTextSize(11);
        b.setAllCaps(false);
        b.setMinWidth(0);
        b.setMinHeight(0);
        b.setPadding(0, 0, 0, 0);
        b.setGravity(Gravity.CENTER);
        b.setElevation(0);
        b.setStateListAnimator(null);
        styleSmallButton(b, active, danger);
        return b;
    }

    private static void styleSmallButton(Button b, boolean active, boolean danger) {
        GradientDrawable bg = new GradientDrawable();
        if (danger && active) {
            bg.setColor(Color.parseColor("#55E05A5A"));
            bg.setStroke(dp(b.getContext(), 1), Color.parseColor("#B3FF8A80"));
            b.setTextColor(Color.parseColor("#FFD9D9"));
        } else if (active) {
            bg.setColor(Color.parseColor("#334FC3F7"));
            bg.setStroke(dp(b.getContext(), 1), Color.parseColor("#B34FC3F7"));
            b.setTextColor(Color.parseColor("#B3E5FC"));
        } else {
            bg.setColor(Color.parseColor("#22FFFFFF"));
            bg.setStroke(dp(b.getContext(), 1), Color.parseColor("#26FFFFFF"));
            b.setTextColor(Color.parseColor("#D9F4FF"));
        }
        bg.setCornerRadius(dp(b.getContext(), 15));
        b.setBackground(bg);
        b.setBackgroundTintList(null);
    }

    private static int dp(Context c, int v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static String signedDb(float db) {
        float v = Math.round(db * 2f) / 2f;
        if (Math.abs(v) < 0.05f) return "0 dB";
        String num = String.format(Locale.US, "%.1f", v).replace(".0", "");
        return (v > 0 ? "+" : "") + num + " dB";
    }

    private static void toast(String msg) {
        Object st = editorState;
        if (st != null) {
            try {
                Method m = st.getClass().getMethod("showToast", String.class);
                m.invoke(st, msg);
                return;
            } catch (Throwable ignored) {
            }
        }
        try {
            Context c = activity != null ? activity : AppCtxProvider.app();
            if (c != null) android.widget.Toast.makeText(c, msg, android.widget.Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
    }
}