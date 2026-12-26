package com.cyril.app;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

import com.multitrack.app.audio.PcmBuffer;
import com.multitrack.app.audio.PeakExtractor;
import com.multitrack.app.model.Clip;
import com.multitrack.app.model.Project;
import com.multitrack.app.model.Track;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import kotlin.Triple;

/**
 * 融合效果机：把拉取到的开源多轨项目里最有辨识度的离线效果，用独立实现接入 CyrilMusic。
 * 入口在专业多轨编辑器「效果 → 融合效果」：
 * - LMMS：Bitcrush 位粉碎、Bass Boost 低频激励、Stereo Matrix 立体声矩阵；
 * - Ardour：ACE Delay 磁带延迟、ACE Reverb 空间混响；
 * - Tenacity：WahWah 哇音、GVerb 大厅混响。
 * 处理当前选中片段的 L/R 主声道，离线应用后更新波形峰值并接入「回退 / 前进」。
 */
public final class CyrFusionFx {
    private static final String TAG = "cyr_fusion_fx";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Map<String, Def> DEFS = new LinkedHashMap<>();

    private static volatile Object editorState;
    private static Activity activity;
    private static Dialog dialog;
    private static boolean applying;

    static {
        add(new Def("bitcrush", "Bitcrush 位粉碎", "LMMS · Bitcrush",
                "降低位深并做采样保持，产生复古 8-bit / lo-fi 颗粒感；干湿比控制原声混合。",
                new Param("位深", 4f, 16f, 8f, 1f, 0, " bit"),
                new Param("降采样", 1f, 32f, 4f, 1f, 0, "×"),
                new Param("干湿比", 0f, 100f, 80f, 1f, 0, "%")));
        add(new Def("bassboost", "Bass Boost 低频激励", "LMMS · BassBooster",
                "低架滤波器快速提升低频厚度与冲击力；可调分频点、增益和干湿比。",
                new Param("低频分频", 40f, 180f, 70f, 1f, 0, " Hz"),
                new Param("低频增益", 0f, 18f, 9f, 0.5f, 1, " dB"),
                new Param("干湿比", 0f, 100f, 100f, 1f, 0, "%")));
        add(new Def("stereomatrix", "Stereo Matrix 立体声矩阵", "LMMS · StereoMatrix",
                "LL / LR / RL / RR 四路矩阵：可做声道互换、反相、宽度调整、单声道折叠；默认直通。",
                new Param("L → L", -1f, 1f, 1f, 0.01f, 2, ""),
                new Param("L → R", -1f, 1f, 0f, 0.01f, 2, ""),
                new Param("R → L", -1f, 1f, 0f, 0.01f, 2, ""),
                new Param("R → R", -1f, 1f, 1f, 0.01f, 2, ""),
                new Param("干湿比", 0f, 100f, 100f, 1f, 0, "%")));
        add(new Def("acedelay", "ACE Delay 磁带延迟", "Ardour · ACE Delay",
                "Ardour ACE Delay 风格：反馈回路带低通的立体声延迟，适合人声、吉他的空间回声。",
                new Param("延迟时间", 20f, 1500f, 320f, 1f, 0, " ms"),
                new Param("反馈", 0f, 95f, 35f, 1f, 0, "%"),
                new Param("反馈低通", 500f, 12000f, 6000f, 100f, 0, " Hz"),
                new Param("干湿比", 0f, 100f, 35f, 1f, 0, "%")));
        add(new Def("aceverb", "ACE Reverb 空间混响", "Ardour · ACE Reverb",
                "Ardour ACE Reverb 的 Schroeder 结构：房间大小、混响混合与高频阻尼三旋钮，短空间清晰不糊。",
                new Param("房间大小", 50f, 100f, 70f, 1f, 0, "%"),
                new Param("混响混合", 0f, 100f, 30f, 1f, 0, "%"),
                new Param("高频阻尼", 0f, 100f, 50f, 1f, 0, "%")));
        add(new Def("wahwah", "WahWah 哇音", "Tenacity · WahWah",
                "LFO 扫频带通滤波器，产生经典的 70 年代哇音；立体声左右使用 90° 相位差。",
                new Param("哇音速度", 0.1f, 4f, 1.5f, 0.05f, 2, " Hz"),
                new Param("哇音深度", 0f, 100f, 70f, 1f, 0, "%"),
                new Param("频率偏移", 0f, 100f, 30f, 1f, 0, "%"),
                new Param("共振", 0.5f, 10f, 2.5f, 0.1f, 1, ""),
                new Param("干湿比", 0f, 100f, 100f, 1f, 0, "%")));
        add(new Def("gverb", "GVerb 大厅混响", "Tenacity · GVerb",
                "大空间大厅混响：长尾音、预延迟与阻尼控制，适合人声铺底、氛围和鼓组房间。",
                new Param("大厅大小", 0f, 100f, 70f, 1f, 0, "%"),
                new Param("尾音衰减", 0f, 100f, 60f, 1f, 0, "%"),
                new Param("高频阻尼", 0f, 100f, 50f, 1f, 0, "%"),
                new Param("混响混合", 0f, 100f, 35f, 1f, 0, "%"),
                new Param("预延迟", 0f, 120f, 20f, 1f, 0, " ms")));
    }

    private CyrFusionFx() {
    }

    private static void add(Def d) {
        DEFS.put(d.id, d);
    }

    // ------------------------------------------------------------ 入口 / 窗口

    /** EditorScreen 注入当前 Activity / EditorState（与多声道编辑同一注入点）。 */
    public static void attach(Activity a, Object state) {
        if (a != null) activity = a;
        if (state != null) editorState = state;
    }

    public static void detach() {
        try { if (dialog != null) dialog.dismiss(); } catch (Throwable ignored) { }
        dialog = null;
        activity = null;
        editorState = null;
        applying = false;
    }

    /** 菜单入口：效果 → 融合效果 → 具体效果。 */
    public static void openById(Object state, String id) {
        try {
            CyrCrashGuard.install();
            openByIdInner(state, id);
        } catch (Throwable t) {
            CyrCrashGuard.report("融合效果", t);
        }
    }

    private static void openByIdInner(Object state, String id) {
        if (state != null) editorState = state;
        Object st = state != null ? state : editorState;
        Def def = DEFS.get(id);
        if (def == null) return;
        Activity a = resolveActivity(st);
        if (a == null) {
            toast(st, "请先进入多轨编辑器");
            return;
        }
        activity = a;
        Object clip = null;
        try { clip = CyrFfmpeg.selectedClip(st); } catch (Throwable ignored) { }
        if (clip == null) {
            try {
                List<Object> clips = CyrFfmpeg.editableClips();
                if (clips != null && !clips.isEmpty()) clip = clips.get(0);
            } catch (Throwable ignored) {
            }
        }
        if (clip == null) {
            toast(st, "当前工程还没有音频片段，请先导入音频");
            return;
        }
        showDialog(a, st, def, clip);
    }

    private static Activity resolveActivity(Object state) {
        Activity a = activity;
        if (a != null && !a.isFinishing() && !a.isDestroyed()) return a;
        if (state != null) {
            try {
                Field f = state.getClass().getDeclaredField("appContext");
                f.setAccessible(true);
                Activity u = unwrapActivity(f.get(state));
                if (u != null) return u;
            } catch (Throwable ignored) {
            }
        }
        try {
            return unwrapActivity(AppCtxProvider.app());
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
            } else break;
        }
        return null;
    }

    private static void showDialog(final Activity a, final Object state, final Def def, final Object clip) {
        try { if (dialog != null) dialog.dismiss(); } catch (Throwable ignored) { }
        dialog = null;
        applying = false;

        final float[] values = new float[def.params.length];
        for (int i = 0; i < values.length; i++) values[i] = def.params[i].def;

        final android.util.DisplayMetrics dm = a.getResources().getDisplayMetrics();
        final int sw = dm.widthPixels;
        final int sh = dm.heightPixels;

        FrameLayout frame = new FrameLayout(a);
        GradientDrawable frameBg = new GradientDrawable();
        frameBg.setColor(Color.parseColor("#F21B222D"));
        frameBg.setCornerRadius(dp(a, 16));
        frameBg.setStroke(dp(a, 1), Color.parseColor("#40FFFFFF"));
        frame.setBackground(frameBg);

        LinearLayout content = new LinearLayout(a);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(a, 18), dp(a, 14), dp(a, 18), dp(a, 14));
        frame.addView(content, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // ---------- 标题行（顶部拖动区 + 关闭 X）
        LinearLayout header = new LinearLayout(a);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.TOP);

        LinearLayout titleBox = new LinearLayout(a);
        titleBox.setOrientation(LinearLayout.VERTICAL);
        TextView title = new TextView(a);
        title.setText(def.title);
        title.setTextSize(17);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(Color.parseColor("#F2F7FF"));
        titleBox.addView(title);
        TextView source = new TextView(a);
        source.setText(def.source + " · 顶部拖动 · 右下角缩放");
        source.setTextSize(10);
        source.setTextColor(Color.parseColor("#8FA6BB"));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = dp(a, 2);
        titleBox.addView(source, slp);
        header.addView(titleBox, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView close = new TextView(a);
        close.setText("✕");
        close.setTextSize(17);
        close.setTextColor(Color.parseColor("#D9E6F2"));
        close.setGravity(Gravity.CENTER);
        close.setPadding(dp(a, 8), dp(a, 2), dp(a, 4), dp(a, 8));
        header.addView(close, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        content.addView(header);

        // ---------- 描述
        TextView desc = new TextView(a);
        desc.setText(def.desc);
        desc.setTextSize(11);
        desc.setTextColor(Color.parseColor("#B8C7D6"));
        desc.setLineSpacing(dp(a, 2), 1f);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dlp.topMargin = dp(a, 8);
        content.addView(desc, dlp);

        // ---------- 片段信息卡片（参考其他效果面板的内嵌卡片样式）
        int ch = 0;
        try { ch = CyrFfmpeg.clipChannelsOf(clip); } catch (Throwable ignored) { }
        LinearLayout infoCard = new LinearLayout(a);
        infoCard.setOrientation(LinearLayout.VERTICAL);
        infoCard.setPadding(dp(a, 10), dp(a, 8), dp(a, 10), dp(a, 8));
        GradientDrawable cardBg = new GradientDrawable();
        cardBg.setColor(Color.parseColor("#33000000"));
        cardBg.setCornerRadius(dp(a, 8));
        cardBg.setStroke(dp(a, 1), Color.parseColor("#33FFFFFF"));
        infoCard.setBackground(cardBg);

        LinearLayout infoTop = new LinearLayout(a);
        infoTop.setOrientation(LinearLayout.HORIZONTAL);
        infoTop.setGravity(Gravity.CENTER_VERTICAL);
        TextView infoLabel = new TextView(a);
        infoLabel.setText("选中片段");
        infoLabel.setTextSize(11);
        infoLabel.setTextColor(Color.parseColor("#9FB0C2"));
        infoTop.addView(infoLabel, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView infoValue = new TextView(a);
        infoValue.setText(CyrFfmpeg.clipNameOf(clip) + (ch > 0 ? " · " + ch + " 声道" : ""));
        infoValue.setTextSize(11);
        infoValue.setTextColor(Color.parseColor("#E6F3FF"));
        infoTop.addView(infoValue, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        infoCard.addView(infoTop);

        TextView note = new TextView(a);
        note.setText(ch > 2
                ? "离线处理选中片段的 L/R 主声道（其余声道保持不变）；应用后可点「回退」撤销。"
                : "离线处理选中片段；应用后可点「回退」撤销，可调整参数反复应用。");
        note.setTextSize(10);
        note.setTextColor(Color.parseColor("#8FA6BB"));
        LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        nlp.topMargin = dp(a, 3);
        infoCard.addView(note, nlp);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ilp.topMargin = dp(a, 8);
        content.addView(infoCard, ilp);

        // ---------- 参数区（可随窗口缩小而滚动）
        ScrollView sv = new ScrollView(a);
        sv.setFillViewport(true);
        sv.setVerticalScrollBarEnabled(true);
        sv.setOverScrollMode(View.OVER_SCROLL_IF_CONTENT_SCROLLS);
        LinearLayout paramBox = new LinearLayout(a);
        paramBox.setOrientation(LinearLayout.VERTICAL);
        paramBox.setPadding(0, dp(a, 2), 0, dp(a, 2));
        sv.addView(paramBox, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final List<TextView> valueViews = new ArrayList<>();
        final List<SeekBar> seekBars = new ArrayList<>();
        for (int i = 0; i < def.params.length; i++) {
            final int idx = i;
            final Param p = def.params[i];
            LinearLayout box = new LinearLayout(a);
            box.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.topMargin = dp(a, i == 0 ? 8 : 6);
            box.setLayoutParams(blp);

            LinearLayout labelRow = new LinearLayout(a);
            labelRow.setOrientation(LinearLayout.HORIZONTAL);
            labelRow.setGravity(Gravity.CENTER_VERTICAL);
            TextView label = new TextView(a);
            label.setText(p.label);
            label.setTextSize(12);
            label.setTextColor(Color.parseColor("#D5E2EF"));
            labelRow.addView(label, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            final TextView val = new TextView(a);
            val.setText(p.format(values[idx]));
            val.setTextSize(12);
            val.setTextColor(Color.parseColor("#F2F7FF"));
            val.setGravity(Gravity.END);
            labelRow.addView(val, new LinearLayout.LayoutParams(dp(a, 110), ViewGroup.LayoutParams.WRAP_CONTENT));
            valueViews.add(val);
            box.addView(labelRow);

            SeekBar sb = new SeekBar(a);
            sb.setMax(1000);
            sb.setProgress(progressOf(p, values[idx]));
            try {
                sb.setProgressTintList(android.content.res.ColorStateList.valueOf(Color.parseColor("#3EA6FF")));
                sb.setThumbTintList(android.content.res.ColorStateList.valueOf(Color.parseColor("#3EA6FF")));
                sb.setProgressBackgroundTintList(android.content.res.ColorStateList.valueOf(Color.parseColor("#3A4654")));
            } catch (Throwable ignored) {
            }
            sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                    float v = valueAt(p, progress);
                    values[idx] = v;
                    val.setText(p.format(v));
                }

                @Override public void onStartTrackingTouch(SeekBar seekBar) {
                }

                @Override public void onStopTrackingTouch(SeekBar seekBar) {
                    values[idx] = valueAt(p, seekBar.getProgress());
                }
            });
            seekBars.add(sb);
            box.addView(sb, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 30)));
            paramBox.addView(box);
        }
        LinearLayout.LayoutParams svlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        svlp.topMargin = dp(a, 4);
        content.addView(sv, svlp);

        // ---------- 状态提示（应用时出现）
        final TextView status = new TextView(a);
        status.setTextSize(10);
        status.setTextColor(Color.parseColor("#8FA6BB"));
        status.setVisibility(View.GONE);
        LinearLayout.LayoutParams stlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        stlp.topMargin = dp(a, 4);
        content.addView(status, stlp);

        // ---------- 底部按钮行：重置 ... 取消 / 应用
        LinearLayout bottomRow = new LinearLayout(a);
        bottomRow.setOrientation(LinearLayout.HORIZONTAL);
        bottomRow.setGravity(Gravity.CENTER_VERTICAL);
        final Button reset = smallButton(a, "重置", false, false);
        reset.setTextSize(12);
        bottomRow.addView(reset, new LinearLayout.LayoutParams(dp(a, 66), dp(a, 36)));
        View spacer = new View(a);
        bottomRow.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
        final Button cancel = smallButton(a, "取消", false, false);
        cancel.setTextSize(12);
        bottomRow.addView(cancel, new LinearLayout.LayoutParams(dp(a, 66), dp(a, 36)));
        final Button apply = smallButton(a, "应用", true, false);
        apply.setTextSize(12);
        apply.setTypeface(Typeface.DEFAULT_BOLD);
        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(dp(a, 72), dp(a, 36));
        alp.leftMargin = dp(a, 8);
        alp.rightMargin = dp(a, 12);
        bottomRow.addView(apply, alp);
        LinearLayout.LayoutParams blpBottom = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blpBottom.topMargin = dp(a, 8);
        content.addView(bottomRow, blpBottom);

        // ---------- 右下角尺寸调整手柄
        View grip = new View(a) {
            @Override protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
                p.setColor(Color.parseColor("#73FFFFFF"));
                p.setStrokeWidth(Math.max(1f, dpg(getContext(), 1.2f)));
                float w = getWidth();
                float h = getHeight();
                float inset = dpg(getContext(), 3f);
                float a1 = dpg(getContext(), 6f);
                float a2 = dpg(getContext(), 12f);
                float a3 = dpg(getContext(), 18f);
                canvas.drawLine(w - inset, h - inset - a2, w - inset - a2, h - inset, p);
                canvas.drawLine(w - inset, h - inset - a1, w - inset - a1, h - inset, p);
                canvas.drawLine(w - inset, h - inset - a3, w - inset - a3, h - inset, p);
            }
        };
        FrameLayout.LayoutParams glp = new FrameLayout.LayoutParams(dp(a, 28), dp(a, 28));
        glp.gravity = Gravity.BOTTOM | Gravity.END;
        frame.addView(grip, glp);

        // ---------- 弹窗与窗口参数：TOP|START + 显式坐标，顶部拖动、右下角缩放
        Dialog d = new Dialog(a);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);
        d.setContentView(frame);
        final Window w = d.getWindow();
        final WindowManager.LayoutParams lp;
        final int initW = Math.min(sw - dp(a, 16),
                Math.max(dp(a, 300), Math.min((int) (sw * 0.86f), dp(a, 420))));
        final int initH = Math.min((int) (sh * 0.86f),
                Math.max(dp(a, 280), dp(a, 238) + def.params.length * dp(a, 68)));
        final int minW = Math.min(dp(a, 280), sw - dp(a, 16));
        final int minH = Math.min(dp(a, 240), sh - dp(a, 64));
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(0));
            w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            lp = w.getAttributes();
            lp.width = initW;
            lp.height = initH;
            lp.gravity = Gravity.TOP | Gravity.START;
            lp.x = Math.max(0, (sw - initW) / 2);
            lp.y = Math.max(0, (sh - initH) / 2);
            lp.dimAmount = 0.55f;
            w.setAttributes(lp);
        } else {
            lp = null;
        }
        final int[] curW = {initW};
        final int[] curH = {initH};
        final int[] curX = {lp != null ? lp.x : 0};
        final int[] curY = {lp != null ? lp.y : 0};

        // 顶部拖动
        titleBox.setClickable(true);
        titleBox.setOnTouchListener(new View.OnTouchListener() {
            float downRawX, downRawY;
            int startX, startY;

            @Override public boolean onTouch(View v, MotionEvent e) {
                if (lp == null || w == null) return false;
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downRawX = e.getRawX();
                        downRawY = e.getRawY();
                        startX = curX[0];
                        startY = curY[0];
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        int nx = startX + Math.round(e.getRawX() - downRawX);
                        int ny = startY + Math.round(e.getRawY() - downRawY);
                        int maxX = Math.max(0, sw - dp(a, 80));
                        int maxY = Math.max(0, sh - dp(a, 80));
                        int minX = -Math.max(0, curW[0] - dp(a, 80));
                        nx = Math.max(minX, Math.min(maxX, nx));
                        ny = Math.max(0, Math.min(maxY, ny));
                        curX[0] = nx;
                        curY[0] = ny;
                        lp.x = nx;
                        lp.y = ny;
                        w.setAttributes(lp);
                        return true;
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        return true;
                }
                return false;
            }
        });

        // 右下角拖动改尺寸
        grip.setOnTouchListener(new View.OnTouchListener() {
            float downRawX, downRawY;
            int startW, startH;

            @Override public boolean onTouch(View v, MotionEvent e) {
                if (lp == null || w == null) return false;
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downRawX = e.getRawX();
                        downRawY = e.getRawY();
                        startW = curW[0];
                        startH = curH[0];
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        int maxW = Math.max(minW, sw - curX[0] - dp(a, 8));
                        int maxH = Math.max(minH, sh - curY[0] - dp(a, 24));
                        int nw = startW + Math.round(e.getRawX() - downRawX);
                        int nh = startH + Math.round(e.getRawY() - downRawY);
                        nw = Math.max(minW, Math.min(maxW, nw));
                        nh = Math.max(minH, Math.min(maxH, nh));
                        curW[0] = nw;
                        curH[0] = nh;
                        lp.width = nw;
                        lp.height = nh;
                        w.setAttributes(lp);
                        return true;
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        return true;
                }
                return false;
            }
        });

        close.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (dialog != null) dialog.dismiss();
            }
        });
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (dialog != null) dialog.dismiss();
            }
        });
        reset.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                for (int i = 0; i < def.params.length; i++) {
                    Param p = def.params[i];
                    values[i] = p.def;
                    if (i < seekBars.size()) seekBars.get(i).setProgress(progressOf(p, p.def));
                    if (i < valueViews.size()) valueViews.get(i).setText(p.format(p.def));
                }
                status.setVisibility(View.VISIBLE);
                status.setText("已恢复默认参数");
            }
        });
        apply.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                beginApply(a, state, def, clip, values, apply, status);
            }
        });

        d.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface di) {
                if (dialog == d) dialog = null;
            }
        });
        dialog = d;
        d.show();
    }

    // ------------------------------------------------------------ 应用流程

    private static void beginApply(final Activity a, final Object state, final Def def,
                                   final Object clip, final float[] values,
                                   final Button apply, final TextView status) {
        if (applying) return;
        final PcmBuffer pcm = CyrFfmpeg.clipPcmOf(clip);
        if (pcm == null) {
            status.setVisibility(View.VISIBLE);
            status.setText("片段音频数据丢失，无法应用");
            return;
        }
        final float[] srcL = pcm.getLeft();
        final float[] srcR = pcm.getRight() != null ? pcm.getRight() : srcL;
        if (srcL == null || srcR == null || srcL.length == 0) {
            status.setVisibility(View.VISIBLE);
            status.setText("片段音频为空");
            return;
        }
        int frames = pcm.getFrames();
        int n = Math.min(srcL.length, srcR.length);
        if (frames > 0 && frames < n) n = frames;
        if (n <= 0) {
            status.setVisibility(View.VISIBLE);
            status.setText("片段音频为空");
            return;
        }
        final int len = n;
        final int rate = pcm.getSampleRate() > 0 ? pcm.getSampleRate() : 44100;
        final float[] vals = values.clone();
        final float[] outL = new float[srcL.length];
        final float[] outR = new float[srcR.length];
        System.arraycopy(srcL, 0, outL, 0, srcL.length);
        System.arraycopy(srcR, 0, outR, 0, srcR.length);

        applying = true;
        apply.setEnabled(false);
        apply.setAlpha(0.6f);
        apply.setText("处理中…");
        status.setVisibility(View.VISIBLE);
        status.setText("正在应用 " + def.title + "（" + len + " 帧 · " + rate + " Hz）…");

        try {
            if (state != null) CyrUndo.beforeEffect(state, "fusion_" + def.id);
        } catch (Throwable ignored) {
        }

        new Thread(new Runnable() {
            @Override public void run() {
                Throwable err = null;
                try {
                    applyEffect(def.id, outL, outR, len, rate, vals);
                } catch (Throwable t) {
                    err = t;
                }
                final Throwable ferr = err;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        applying = false;
                        if (ferr != null) {
                            apply.setEnabled(true);
                            apply.setAlpha(1f);
                            apply.setText("应用");
                            String em = ferr.getMessage() == null ? ferr.getClass().getSimpleName() : ferr.getMessage();
                            status.setVisibility(View.VISIBLE);
                            status.setText("应用失败：" + em);
                            toast(state, def.title + " 失败：" + em);
                            return;
                        }
                        try {
                            PcmBuffer now = CyrFfmpeg.clipPcmOf(clip);
                            if (now == null) throw new Exception("片段已不存在");
                            float[] nl = now.getLeft();
                            float[] nr = now.getRight();
                            if (nl != null && nl.length >= len) {
                                System.arraycopy(outL, 0, nl, 0, len);
                            } else {
                                now.setLeft(outL);
                            }
                            if (nr != null && nr.length >= len) {
                                System.arraycopy(outR, 0, nr, 0, len);
                            } else {
                                now.setRight(outR);
                            }
                            Triple triple = PeakExtractor.INSTANCE.computeAll(now);
                            if (triple != null) {
                                try { now.setPeaks(triple); } catch (Throwable ignored) { }
                                float[] pl = (float[]) triple.getFirst();
                                float[] pr = (float[]) triple.getThird();
                                String bid = CyrFfmpeg.clipBufferIdOf(clip);
                                refreshClipPeaks(bid, pl, pr);
                            }
                            try { Project.INSTANCE.notifyChanged(); } catch (Throwable ignored) { }
                            apply.setEnabled(true);
                            apply.setAlpha(1f);
                            apply.setText("再次应用");
                            status.setVisibility(View.VISIBLE);
                            status.setText("已应用 " + def.title + " · 可点「回退」撤销，或调整参数再次应用");
                            toast(state, "已应用 " + def.title);
                        } catch (Throwable t) {
                            apply.setEnabled(true);
                            apply.setAlpha(1f);
                            apply.setText("应用");
                            String em = t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage();
                            status.setVisibility(View.VISIBLE);
                            status.setText("应用失败：" + em);
                            toast(state, def.title + " 失败：" + em);
                        }
                    }
                });
            }
        }, "cyr-fusion-fx").start();
    }

    private static void refreshClipPeaks(String bufferId, float[] pl, float[] pr) {
        if (bufferId == null) return;
        try {
            List<Track> tracks = Project.INSTANCE.getTracks();
            if (tracks == null) return;
            for (int ti = 0; ti < tracks.size(); ti++) {
                Track tr = tracks.get(ti);
                if (tr == null) continue;
                List<Clip> clips = (List<Clip>) (Object) tr.getClips();
                if (clips == null) continue;
                for (int ci = 0; ci < clips.size(); ci++) {
                    Clip cl = clips.get(ci);
                    if (cl != null && bufferId.equals(cl.getBufferId())) {
                        if (pl != null) cl.setPeaks(pl);
                        if (pr != null) cl.setPeaksR(pr);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }

    // ------------------------------------------------------------ DSP 实现（独立编写）

    private static void applyEffect(String id, float[] l, float[] r, int n, int rate, float[] v) {
        if ("bitcrush".equals(id)) bitcrush(l, r, n, v);
        else if ("bassboost".equals(id)) bassBoost(l, r, n, rate, v);
        else if ("stereomatrix".equals(id)) stereoMatrix(l, r, n, v);
        else if ("acedelay".equals(id)) aceDelay(l, r, n, rate, v);
        else if ("aceverb".equals(id)) aceReverb(l, r, n, rate, v);
        else if ("wahwah".equals(id)) wahWah(l, r, n, rate, v);
        else if ("gverb".equals(id)) gVerb(l, r, n, rate, v);
        else throw new IllegalArgumentException("未知效果 " + id);
    }

    private static void bitcrush(float[] l, float[] r, int n, float[] v) {
        int bits = Math.max(2, Math.min(16, Math.round(v[0])));
        int down = Math.max(1, Math.min(64, Math.round(v[1])));
        float mix = clamp(v[2] / 100f, 0f, 1f);
        float levels = (float) Math.pow(2.0, bits - 1);
        float holdL = 0f, holdR = 0f;
        for (int i = 0; i < n; i++) {
            if (i % down == 0) {
                holdL = Math.round(l[i] * levels) / levels;
                holdR = Math.round(r[i] * levels) / levels;
            }
            float dryL = l[i], dryR = r[i];
            l[i] = clamp(dryL * (1f - mix) + holdL * mix, -1f, 1f);
            r[i] = clamp(dryR * (1f - mix) + holdR * mix, -1f, 1f);
        }
    }

    private static void bassBoost(float[] l, float[] r, int n, int rate, float[] v) {
        float freq = clamp(v[0], 20f, 200f);
        float gainDb = clamp(v[1], 0f, 24f);
        float mix = clamp(v[2] / 100f, 0f, 1f);
        if (gainDb <= 0.001f || mix <= 0f) return;
        double A = Math.pow(10.0, gainDb / 40.0);
        double w0 = 2.0 * Math.PI * freq / Math.max(1000, rate);
        double cs = Math.cos(w0), sn = Math.sin(w0);
        double alpha = sn / Math.sqrt(2.0);
        double beta1 = A * ((A + 1.0) - (A - 1.0) * cs + 2.0 * Math.sqrt(A) * alpha);
        double beta2 = 2.0 * A * ((A - 1.0) - (A + 1.0) * cs);
        double beta3 = A * ((A + 1.0) - (A - 1.0) * cs - 2.0 * Math.sqrt(A) * alpha);
        double a0 = (A + 1.0) + (A - 1.0) * cs + 2.0 * Math.sqrt(A) * alpha;
        double a1 = -2.0 * ((A - 1.0) + (A + 1.0) * cs);
        double a2 = (A + 1.0) + (A - 1.0) * cs - 2.0 * Math.sqrt(A) * alpha;
        double b0 = beta1 / a0, b1 = beta2 / a0, b2 = beta3 / a0;
        double c1 = a1 / a0, c2 = a2 / a0;
        double z1L = 0, z2L = 0, z1R = 0, z2R = 0;
        for (int i = 0; i < n; i++) {
            double xL = l[i], xR = r[i];
            double yL = b0 * xL + z1L;
            z1L = b1 * xL - c1 * yL + z2L;
            z2L = b2 * xL - c2 * yL;
            double yR = b0 * xR + z1R;
            z1R = b1 * xR - c1 * yR + z2R;
            z2R = b2 * xR - c2 * yR;
            l[i] = clamp((float) (xL * (1.0 - mix) + yL * mix), -1f, 1f);
            r[i] = clamp((float) (xR * (1.0 - mix) + yR * mix), -1f, 1f);
        }
    }

    private static void stereoMatrix(float[] l, float[] r, int n, float[] v) {
        float ll = clamp(v[0], -1f, 1f);
        float lr = clamp(v[1], -1f, 1f);
        float rl = clamp(v[2], -1f, 1f);
        float rr = clamp(v[3], -1f, 1f);
        float wet = clamp(v[4] / 100f, 0f, 1f);
        for (int i = 0; i < n; i++) {
            float inL = l[i], inR = r[i];
            float outL = ll * inL + rl * inR;
            float outR = lr * inL + rr * inR;
            l[i] = clamp(inL * (1f - wet) + outL * wet, -1f, 1f);
            r[i] = clamp(inR * (1f - wet) + outR * wet, -1f, 1f);
        }
    }

    private static void aceDelay(float[] l, float[] r, int n, int rate, float[] v) {
        int delay = Math.max(1, Math.round(rate * clamp(v[0], 5f, 4000f) / 1000f));
        float fb = clamp(v[1] / 100f, 0f, 0.96f);
        float lpf = clamp(v[2], 100f, Math.min(20000f, rate * 0.45f));
        float mix = clamp(v[3] / 100f, 0f, 1f);
        float[] dl = new float[delay];
        float[] dr = new float[delay];
        int idx = 0;
        double lpCoef = 1.0 - Math.exp(-2.0 * Math.PI * lpf / Math.max(1000, rate));
        double lpL = 0, lpR = 0;
        for (int i = 0; i < n; i++) {
            float inL = l[i], inR = r[i];
            float wetL = dl[idx], wetR = dr[idx];
            lpL += lpCoef * (wetL - lpL);
            lpR += lpCoef * (wetR - lpR);
            dl[idx] = clamp(inL + (float) lpL * fb, -1.5f, 1.5f);
            dr[idx] = clamp(inR + (float) lpR * fb, -1.5f, 1.5f);
            idx++;
            if (idx >= delay) idx = 0;
            l[i] = clamp(inL * (1f - mix) + wetL * mix, -1f, 1f);
            r[i] = clamp(inR * (1f - mix) + wetR * mix, -1f, 1f);
        }
    }

    private static void aceReverb(float[] l, float[] r, int n, int rate, float[] v) {
        float room = clamp(v[0], 50f, 100f);
        float blend = clamp(v[1] / 100f, 0f, 1f);
        float damp = clamp(v[2] / 100f, 0f, 1f);
        if (blend <= 0f) return;
        double scale = rate / 44100.0 * (0.65 + 0.95 * ((room - 50.0) / 50.0));
        double fb = 0.70 + 0.24 * ((room - 50.0) / 50.0);
        float dampK = damp * 0.72f;
        int[] combBaseL = {1116, 1188, 1277, 1356};
        int[] combBaseR = {1139, 1211, 1300, 1379};
        Comb[] cl = new Comb[combBaseL.length];
        Comb[] cr = new Comb[combBaseR.length];
        for (int i = 0; i < cl.length; i++) {
            cl[i] = new Comb(Math.max(8, (int) Math.round(combBaseL[i] * scale)));
            cr[i] = new Comb(Math.max(8, (int) Math.round(combBaseR[i] * scale)));
        }
        Allpass[] al = {new Allpass(Math.max(4, (int) Math.round(556 * scale))),
                new Allpass(Math.max(4, (int) Math.round(225 * scale)))};
        Allpass[] ar = {new Allpass(Math.max(4, (int) Math.round(579 * scale))),
                new Allpass(Math.max(4, (int) Math.round(241 * scale)))};
        float outL = 0f, outR = 0f;
        for (int i = 0; i < n; i++) {
            float inL = l[i], inR = r[i];
            float sumL = 0f, sumR = 0f;
            for (int k = 0; k < cl.length; k++) {
                sumL += cl[k].process(inL, (float) fb, dampK);
                sumR += cr[k].process(inR, (float) fb, dampK);
            }
            float wetL = al[0].process(al[1].process(sumL * 0.25f, 0.5f), 0.5f);
            float wetR = ar[0].process(ar[1].process(sumR * 0.25f, 0.5f), 0.5f);
            // 少量左右交叉，让空间更宽但不改变单声道兼容性
            float crossL = wetL * 0.85f + wetR * 0.15f;
            float crossR = wetR * 0.85f + wetL * 0.15f;
            l[i] = clamp(inL * (1f - blend) + crossL * blend, -1f, 1f);
            r[i] = clamp(inR * (1f - blend) + crossR * blend, -1f, 1f);
        }
    }

    private static void gVerb(float[] l, float[] r, int n, int rate, float[] v) {
        float room = clamp(v[0] / 100f, 0f, 1f);
        float tail = clamp(v[1] / 100f, 0f, 1f);
        float damp = clamp(v[2] / 100f, 0f, 1f);
        float wet = clamp(v[3] / 100f, 0f, 1f);
        int preMs = Math.max(0, Math.round(clamp(v[4], 0f, 120f)));
        if (wet <= 0f) return;
        double scale = rate / 44100.0 * (1.0 + 1.6 * room);
        double fb = 0.78 + 0.18 * tail;
        float dampK = damp * 0.78f;
        int[] combBaseL = {1557, 1617, 1491, 1422};
        int[] combBaseR = {1580, 1640, 1514, 1445};
        Comb[] cl = new Comb[combBaseL.length];
        Comb[] cr = new Comb[combBaseR.length];
        for (int i = 0; i < cl.length; i++) {
            cl[i] = new Comb(Math.max(8, (int) Math.round(combBaseL[i] * scale)));
            cr[i] = new Comb(Math.max(8, (int) Math.round(combBaseR[i] * scale)));
        }
        Allpass[] al = {new Allpass(Math.max(4, (int) Math.round(225 * scale))),
                new Allpass(Math.max(4, (int) Math.round(556 * scale)))};
        Allpass[] ar = {new Allpass(Math.max(4, (int) Math.round(241 * scale))),
                new Allpass(Math.max(4, (int) Math.round(579 * scale)))};
        int preLen = Math.max(1, Math.round(rate * preMs / 1000f));
        float[] preL = new float[preLen];
        float[] preR = new float[preLen];
        int preIdx = 0;
        for (int i = 0; i < n; i++) {
            float inL = l[i], inR = r[i];
            float pL = preL[preIdx], pR = preR[preIdx];
            preL[preIdx] = inL;
            preR[preIdx] = inR;
            preIdx++;
            if (preIdx >= preLen) preIdx = 0;
            float sumL = 0f, sumR = 0f;
            for (int k = 0; k < cl.length; k++) {
                sumL += cl[k].process(pL, (float) fb, dampK);
                sumR += cr[k].process(pR, (float) fb, dampK);
            }
            float wetL = al[0].process(al[1].process(sumL * 0.25f, 0.6f), 0.6f);
            float wetR = ar[0].process(ar[1].process(sumR * 0.25f, 0.6f), 0.6f);
            // 大厅混响混合一点对侧，扩展声场
            float outWetL = wetL * 0.78f + wetR * 0.22f;
            float outWetR = wetR * 0.78f + wetL * 0.22f;
            l[i] = clamp(inL * (1f - wet) + outWetL * wet * 1.35f, -1f, 1f);
            r[i] = clamp(inR * (1f - wet) + outWetR * wet * 1.35f, -1f, 1f);
        }
    }

    private static void wahWah(float[] l, float[] r, int n, int rate, float[] v) {
        double freq = clamp(v[0], 0.05f, 20f);
        double depth = clamp(v[1] / 100f, 0f, 1f);
        double offset = clamp(v[2] / 100f, 0f, 1f);
        double res = Math.max(0.5, v[3]);
        double mix = clamp(v[4] / 100f, 0f, 1f);
        double base = 260.0 + offset * 1900.0;
        double k = 1.0 / res;
        double phase = 0.0;
        double phaseInc = 2.0 * Math.PI * freq / Math.max(1000, rate);
        double maxCut = Math.min(6500.0, rate * 0.32);
        // TPT / 梯形积分状态变量滤波器：高 Q 与高截止频率下仍然稳定
        double ic1L = 0, ic2L = 0, ic1R = 0, ic2R = 0;
        double gL = 0.1, gR = 0.1;
        double a1L = 0, a2L = 0, a3L = 0, a1R = 0, a2R = 0, a3R = 0;
        for (int i = 0; i < n; i++) {
            if ((i & 15) == 0) {
                double sL = Math.sin(phase);
                double sR = Math.sin(phase + Math.PI * 0.5);
                double cutL = clamp((float) (base * Math.pow(2.0, depth * sL)), 80f, (float) maxCut);
                double cutR = clamp((float) (base * Math.pow(2.0, depth * sR)), 80f, (float) maxCut);
                gL = Math.tan(Math.PI * cutL / rate);
                gR = Math.tan(Math.PI * cutR / rate);
                a1L = 1.0 / (1.0 + gL * (gL + k));
                a2L = gL * a1L;
                a3L = gL * a2L;
                a1R = 1.0 / (1.0 + gR * (gR + k));
                a2R = gR * a1R;
                a3R = gR * a2R;
                phase += phaseInc * 16.0;
                if (phase > 2.0 * Math.PI) phase -= 2.0 * Math.PI * Math.floor(phase / (2.0 * Math.PI));
            }
            double inL = l[i], inR = r[i];
            double v3L = inL - ic2L;
            double v1L = a1L * ic1L + a2L * v3L;
            double v2L = ic2L + a2L * ic1L + a3L * v3L;
            ic1L = 2.0 * v1L - ic1L;
            ic2L = 2.0 * v2L - ic2L;
            double v3R = inR - ic2R;
            double v1R = a1R * ic1R + a2R * v3R;
            double v2R = ic2R + a2R * ic1R + a3R * v3R;
            ic1R = 2.0 * v1R - ic1R;
            ic2R = 2.0 * v2R - ic2R;
            double bandL = v1L;
            double bandR = v1R;
            l[i] = clamp((float) (inL * (1.0 - mix) + bandL * mix * 0.6), -1f, 1f);
            r[i] = clamp((float) (inR * (1.0 - mix) + bandR * mix * 0.6), -1f, 1f);
        }
    }

    private static final class Comb {
        final float[] buf;
        int idx;
        float store;

        Comb(int len) {
            buf = new float[Math.max(1, len)];
        }

        float process(float in, float fb, float damp) {
            float out = buf[idx];
            store = out * (1f - damp) + store * damp;
            buf[idx] = in + store * fb;
            idx++;
            if (idx >= buf.length) idx = 0;
            return out;
        }
    }

    private static final class Allpass {
        final float[] buf;
        int idx;

        Allpass(int len) {
            buf = new float[Math.max(1, len)];
        }

        float process(float in, float g) {
            float bufOut = buf[idx];
            float out = -in + bufOut;
            buf[idx] = in + bufOut * g;
            idx++;
            if (idx >= buf.length) idx = 0;
            return out;
        }
    }

    // ------------------------------------------------------------ 小工具

    private static float clamp(float v, float lo, float hi) {
        if (v < lo) return lo;
        if (v > hi) return hi;
        return v;
    }

    private static float valueAt(Param p, int progress) {
        float raw = p.min + (p.max - p.min) * (progress / 1000f);
        if (p.step > 0f) raw = Math.round(raw / p.step) * p.step;
        return clamp(raw, p.min, p.max);
    }

    private static int progressOf(Param p, float value) {
        if (p.max <= p.min) return 0;
        float f = (clamp(value, p.min, p.max) - p.min) / (p.max - p.min);
        int v = Math.round(f * 1000f);
        if (v < 0) v = 0;
        if (v > 1000) v = 1000;
        return v;
    }

    private static LinearLayout.LayoutParams topWrap(Context c, int topDp) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(c, topDp);
        return lp;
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
        styleButton(b, active, danger);
        return b;
    }

    private static void styleButton(Button b, boolean active, boolean danger) {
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

    private static float dpg(Context c, float v) {
        return v * c.getResources().getDisplayMetrics().density;
    }

    private static void toast(Object state, String msg) {
        if (state != null) {
            try {
                Method m = state.getClass().getMethod("showToast", String.class);
                m.invoke(state, msg);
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

    private static final class Param {
        final String label;
        final float min, max, def, step;
        final int decimals;
        final String unit;

        Param(String label, float min, float max, float def, float step, int decimals, String unit) {
            this.label = label;
            this.min = min;
            this.max = max;
            this.def = def;
            this.step = step;
            this.decimals = decimals;
            this.unit = unit == null ? "" : unit;
        }

        String format(float v) {
            if (decimals <= 0) return Math.round(v) + unit;
            return String.format(Locale.US, "%." + decimals + "f", v) + unit;
        }
    }

    private static final class Def {
        final String id, title, source, desc;
        final Param[] params;

        Def(String id, String title, String source, String desc, Param... params) {
            this.id = id;
            this.title = title;
            this.source = source;
            this.desc = desc;
            this.params = params == null ? new Param[0] : params;
        }
    }
}