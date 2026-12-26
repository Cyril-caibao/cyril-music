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
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.InputFilter;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.cyril.codec.CylCodec;
import com.cyril.codec.Resampler;
import com.multitrack.app.audio.AudioBufferStore;
import com.multitrack.app.audio.PcmBuffer;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

/**
 * 4.0.61：CYL 剩余 FLAC 对等能力的界面入口。
 * - CUE 分轨播放（SEEKTABLE 直接寻址按区间解码，MediaPlayer 本地播放）
 * - CUE 分轨导入专业多轨工程（逐轨解码成 16bit 立体声 WAV 后加入 Project，一条分轨一个音轨）
 * - CUESHEET 写入 / 编辑 / 移除（FLAC CUESHEET 同构块，保留音频区）
 * - APPLICATION 写入 / 编辑 / 移除（FLAC APPLICATION 同构块，保留音频区）
 * 所有写入只动 CYL 元数据区，原 FLAC 播放路径与原有 CYL 整曲播放路径均不修改。
 */
public final class CyrCueTool {
    private static final String TAG = "CyrCueTool";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static Dialog dialog;
    private static MediaPlayer player;
    private static String playingKey;
    private static Button playingButton;
    private static int playToken;

    private CyrCueTool() {
    }

    // ------------------------------------------------------------ 入口

    public static void open(Activity a) {
        Activity act = a != null ? a : resolveActivity();
        if (act == null) {
            toast("请先进入 CyrilMusic 主界面再打开 CYL 工具");
            return;
        }
        showListDialog(act);
    }

    private static Activity resolveActivity() {
        try {
            Context c = AppCtxProvider.app();
            while (c instanceof Context) {
                if (c instanceof Activity) return (Activity) c;
                if (c instanceof ContextWrapper) {
                    Context base = ((ContextWrapper) c).getBaseContext();
                    if (base == c) break;
                    c = base;
                } else break;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static final class Range {
        long cs;
        long ce;
        int number;
    }

    private static final class Header {
        int rate;
        int ch;
        int bits;
        int stems;
        long total;
    }

    // ------------------------------------------------------------ CYL 列表

    private static void showListDialog(final Activity a) {
        LinearLayout root = rootBox(a);
        addHeader(a, root, "CYL 工具 · CUE 分轨 / 元数据", new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (dialog != null) dialog.dismiss();
            }
        });

        TextView sub = text(a, "CUE 分轨播放 / 导入 · SEEKTABLE 直接寻址 · CUESHEET / APPLICATION 写入", 12,
                Color.parseColor("#B8D6EE"));
        root.addView(sub, topLp(a, 6));

        Button pick = smallButton(a, "从文件选择 CYL…", true, true);
        pick.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                CyrStreamPickerActivity.open(a, new CyrStreamPickerActivity.Callback() {
                    @Override public void onPicked(Uri uri, String displayName) {
                        copyAndOpen(a, uri, displayName);
                    }
                    @Override public void onCancel() { }
                }, "*/*");
            }
        });
        root.addView(pick, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 42)));

        final TextView status = text(a, "正在查找 CYL 文件…", 12, Color.parseColor("#8FD8FF"));
        root.addView(status, topLp(a, 10));

        final LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        root.addView(box, topLp(a, 6));

        final Dialog d = showDialog(a, root, 0.92f, 0.88f);
        new Thread(new Runnable() {
            @Override public void run() {
                final List<File> files = CyrDisk.listCylFiles(a);
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (dialog != d) return;
                        box.removeAllViews();
                        if (files.isEmpty()) {
                            status.setText("没有扫描到 .cyl 文件；可点上方「从文件选择 CYL…」导入外部文件。");
                            return;
                        }
                        status.setText("本地 CYL 文件 " + files.size() + " 个（点击打开后分轨播放 / 写入元数据）");
                        int lim = Math.min(files.size(), 40);
                        for (int i = 0; i < lim; i++) {
                            final File f = files.get(i);
                            box.addView(fileRow(a, f), topLp(a, 6));
                        }
                        if (files.size() > lim) {
                            box.addView(text(a, "仅显示前 " + lim + " 个；可用上方文件选择打开其它文件。", 11,
                                    Color.parseColor("#9FB5C9")), topLp(a, 6));
                        }
                    }
                });
            }
        }, "cue-file-list").start();
    }

    private static View fileRow(final Activity a, final File f) {
        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor("#24101A26"));
        bg.setCornerRadius(dp(a, 8));
        bg.setStroke(dp(a, 1), Color.parseColor("#22FFFFFF"));
        row.setBackground(bg);
        row.setPadding(dp(a, 10), dp(a, 8), dp(a, 8), dp(a, 8));

        TextView info = text(a, f.getName() + "\n" + fileBrief(f), 12, Color.parseColor("#E8F7FF"));
        info.setLineSpacing(dp(a, 2), 1f);
        row.addView(info, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button open = smallButton(a, "打开", false, false);
        open.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                showFileDialog(a, f);
            }
        });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(a, 58), dp(a, 34));
        lp.leftMargin = dp(a, 6);
        row.addView(open, lp);
        return row;
    }

    private static String fileBrief(File f) {
        String cue;
        try {
            CyrCueSheet c = CyrCueSheet.parse(CyrCylMeta.cuesheet(f.getAbsolutePath()));
            cue = c != null && c.tracks != null && !c.tracks.isEmpty()
                    ? "CUE " + c.tracks.size() + " 轨" : "无 CUE";
        } catch (Throwable t) {
            cue = "CUE ?";
        }
        long len = f.length();
        String sz = len >= 1024 * 1024 ? String.format(Locale.US, "%.1f MB", len / (1024.0 * 1024.0))
                : String.format(Locale.US, "%.1f KB", len / 1024.0);
        return sz + " · " + cue;
    }

    private static void copyAndOpen(final Activity a, final Uri uri, final String name) {
        if (uri == null) return;
        try {
            if ("file".equals(uri.getScheme()) && uri.getPath() != null) {
                File direct = new File(uri.getPath());
                if (direct.isFile()) {
                    showFileDialog(a, direct);
                    return;
                }
            }
        } catch (Throwable ignored) {
        }
        final String title = name == null || name.trim().isEmpty() ? "picked.cyl" : name.trim();
        toast("正在复制 " + title + "…");
        new Thread(new Runnable() {
            @Override public void run() {
                File dst = null;
                String err = null;
                try {
                    File dir = new File(a.getFilesDir(), "cue_tools");
                    if (!dir.exists()) dir.mkdirs();
                    String safe = title.replaceAll("[\\\\/:*?\"<>|]", "_");
                    if (!safe.toLowerCase(Locale.US).endsWith(".cyl")) safe = safe + ".cyl";
                    dst = new File(dir, safe);
                    int n = 1;
                    while (dst.exists() && dst.length() > 0) dst = new File(dir, safe + "." + (n++) + ".cyl");
                    InputStream in = a.getContentResolver().openInputStream(uri);
                    if (in == null) throw new Exception("无法打开所选文件");
                    OutputStream out = new FileOutputStream(dst);
                    try {
                        byte[] b = new byte[1 << 16];
                        int r;
                        while ((r = in.read(b)) > 0) out.write(b, 0, r);
                        out.flush();
                    } finally {
                        try { out.close(); } catch (Throwable ignored) { }
                        try { in.close(); } catch (Throwable ignored) { }
                    }
                } catch (Throwable t) {
                    err = msg(t);
                }
                final File f = dst;
                final String e = err;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (e != null || f == null || !f.exists()) {
                            toast("复制失败：" + (e == null ? "未知错误" : e));
                            return;
                        }
                        showFileDialog(a, f);
                    }
                });
            }
        }, "cue-copy").start();
    }

    // ------------------------------------------------------------ 文件详情

    private static void showFileDialog(final Activity a, final File f) {
        stopPlayer();
        final Header h = readHeader(f);
        if (h == null) {
            toast("不是可读取的 CYL 文件");
            return;
        }
        final String path = f.getAbsolutePath();
        CyrCueSheet cueTmp = null;
        try { cueTmp = CyrCueSheet.parse(CyrCylMeta.cuesheet(path)); } catch (Throwable ignored) { }
        final CyrCueSheet cue = cueTmp;
        long[] spTmp = new long[0];
        try { spTmp = CyrCylMeta.seekPoints(path); } catch (Throwable ignored) { }
        final long[] sp = spTmp == null ? new long[0] : spTmp;
        byte[] appTmp = null;
        try { appTmp = CyrCylMeta.application(path); } catch (Throwable ignored) { }
        final byte[] app = appTmp;

        LinearLayout root = rootBox(a);
        addHeader(a, root, f.getName(), new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (dialog != null) dialog.dismiss();
            }
        });

        boolean copied = path.contains(File.separator + "cue_tools" + File.separator);
        StringBuilder info = new StringBuilder();
        info.append(h.rate).append(" Hz · ").append(h.ch).append(" 声道 · ").append(h.bits)
                .append(" bit · 全长 ").append(fmtTime(h.total * 1000L / Math.max(1, h.rate)));
        if (h.stems > 1) info.append(" · ").append(h.stems).append(" 轨");
        info.append("\nSEEKTABLE ").append(sp.length / 3).append(" 个定位点 · ");
        info.append(copied ? "SAF 应用内副本（写入只改副本）" : "本地文件（写入直接生效，保留音频区）");
        TextView inf = text(a, info.toString(), 12, Color.parseColor("#B8D6EE"));
        inf.setLineSpacing(dp(a, 2), 1f);
        root.addView(inf, topLp(a, 6));

        // ---------------- CUESHEET ----------------
        LinearLayout cueBox = section(a);
        TextView cueHead = text(a, "CUESHEET · CUE 分轨播放 / 导入", 14, Color.parseColor("#D9F4FF"));
        cueHead.setTypeface(Typeface.DEFAULT_BOLD);
        cueBox.addView(cueHead);

        final List<Range> ranges = buildRanges(cue, h.rate, h.total);
        if (ranges.isEmpty()) {
            cueBox.addView(text(a, "未嵌入可用 CUESHEET。可新建：写入 FLAC CUESHEET 同构块后，即可在此分轨播放/导入。",
                    12, Color.parseColor("#C7D8E8")), topLp(a, 6));
            Button mk = smallButton(a, "新建 CUESHEET…", true, false);
            mk.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { showCueEditDialog(a, f, null, h); }
            });
            cueBox.addView(mk, topLp(a, 8));
        } else {
            cueBox.addView(text(a, cue.summary(h.rate), 11, Color.parseColor("#9FB5C9")), topLp(a, 5));
            final TextView status = text(a, "", 12, Color.parseColor("#8FD8FF"));
            final List<Button> playButtons = new ArrayList<>();
            for (int i = 0; i < ranges.size(); i++) {
                final Range rg = ranges.get(i);
                final String label = "曲目 " + rg.number + " · " + fmtTime(rg.cs * 1000L / h.rate)
                        + "–" + fmtTime(rg.ce * 1000L / h.rate);
                LinearLayout row = new LinearLayout(a);
                row.setOrientation(LinearLayout.VERTICAL);
                GradientDrawable bg = new GradientDrawable();
                bg.setColor(Color.parseColor("#24101A26"));
                bg.setCornerRadius(dp(a, 8));
                bg.setStroke(dp(a, 1), Color.parseColor("#22FFFFFF"));
                row.setBackground(bg);
                row.setPadding(dp(a, 10), dp(a, 8), dp(a, 10), dp(a, 8));
                row.addView(text(a, label, 12, Color.parseColor("#E8F7FF")));
                LinearLayout br = new LinearLayout(a);
                br.setOrientation(LinearLayout.HORIZONTAL);
                final Button play = smallButton(a, "播放", false, false);
                playButtons.add(play);
                play.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        togglePlay(a, f, h, rg.cs, rg.ce, label, play);
                    }
                });
                LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(0, dp(a, 34), 1f);
                plp.topMargin = dp(a, 6);
                plp.rightMargin = dp(a, 4);
                br.addView(play, plp);
                Button imp = smallButton(a, "导入工程", false, false);
                imp.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        importAsync(a, f, h, status, new int[]{rg.number}, new long[]{rg.cs}, new long[]{rg.ce}, false);
                    }
                });
                LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(0, dp(a, 34), 1f);
                ilp.topMargin = dp(a, 6);
                ilp.leftMargin = dp(a, 4);
                br.addView(imp, ilp);
                row.addView(br);
                cueBox.addView(row, topLp(a, 6));
            }
            cueBox.addView(status, topLp(a, 6));
            LinearLayout ops = new LinearLayout(a);
            ops.setOrientation(LinearLayout.HORIZONTAL);
            Button all = smallButton(a, "导入全部分轨", true, false);
            all.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    int n = ranges.size();
                    int[] nums = new int[n];
                    long[] cs = new long[n], ce = new long[n];
                    for (int i = 0; i < n; i++) {
                        nums[i] = ranges.get(i).number;
                        cs[i] = ranges.get(i).cs;
                        ce[i] = ranges.get(i).ce;
                    }
                    importAsync(a, f, h, status, nums, cs, ce, true);
                }
            });
            LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(0, dp(a, 38), 1f);
            alp.topMargin = dp(a, 8);
            alp.rightMargin = dp(a, 4);
            ops.addView(all, alp);
            Button editCue = smallButton(a, "编辑 CUESHEET…", false, false);
            editCue.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { showCueEditDialog(a, f, cue, h); }
            });
            LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(0, dp(a, 38), 1f);
            elp.topMargin = dp(a, 8);
            elp.leftMargin = dp(a, 4);
            ops.addView(editCue, elp);
            cueBox.addView(ops);

            Button rmCue = smallButton(a, "移除 CUESHEET 块", false, false);
            rmCue.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    writeBlockAsync(a, f, CyrCylMeta.BLOCK_CUESHEET, null, "已移除 CUESHEET");
                }
            });
            cueBox.addView(rmCue, topLp(a, 6));
        }
        root.addView(cueBox, topLp(a, 12));

        // ---------------- SEEKTABLE ----------------
        LinearLayout seekBox = section(a);
        TextView seekHead = text(a, "SEEKTABLE · 直接寻址", 14, Color.parseColor("#D9F4FF"));
        seekHead.setTypeface(Typeface.DEFAULT_BOLD);
        seekBox.addView(seekHead);
        int spN = sp.length / 3;
        String seekText;
        if (spN > 0) {
            long first = sp[0];
            long last = sp[(spN - 1) * 3];
            seekText = "定位点 " + spN + " 个：首点 " + String.format(Locale.US, "%.2fs", first / (double) h.rate)
                    + " · 末点 " + String.format(Locale.US, "%.2fs", last / (double) h.rate)
                    + "\nCUE 分轨播放 / 导入直接从最近 SEEKTABLE 定位点 fseek，无需从 0 解码整曲。";
        } else {
            seekText = "文件没有 SEEKTABLE 块；CUE 分轨播放 / 导入会自动回退到帧索引/从头解码。";
        }
        TextView sk = text(a, seekText, 12, Color.parseColor("#C7D8E8"));
        sk.setLineSpacing(dp(a, 2), 1f);
        seekBox.addView(sk, topLp(a, 6));
        root.addView(seekBox, topLp(a, 10));

        // ---------------- APPLICATION ----------------
        LinearLayout appBox = section(a);
        TextView appHead = text(a, "APPLICATION · FLAC 同构应用块", 14, Color.parseColor("#D9F4FF"));
        appHead.setTypeface(Typeface.DEFAULT_BOLD);
        appBox.addView(appHead);
        String appText;
        if (app != null && app.length >= 4) {
            String id = CyrCylMeta.applicationId(app);
            int plen = Math.max(0, app.length - 4);
            String preview = plen > 0 ? new String(app, 4, Math.min(plen, 64), StandardCharsets.UTF_8) : "";
            preview = preview.replace('\n', ' ');
            appText = "app id：" + (id.isEmpty() ? "????" : id) + " · 负载 " + plen + " B"
                    + (plen > 0 ? "\n预览：" + preview : "");
        } else {
            appText = "未写入 APPLICATION 块。可写入 4 字节 app id + 自定义 UTF-8 负载；写入只改元数据区。";
        }
        TextView ap = text(a, appText, 12, Color.parseColor("#C7D8E8"));
        ap.setLineSpacing(dp(a, 2), 1f);
        appBox.addView(ap, topLp(a, 6));
        Button editApp = smallButton(a, app != null ? "编辑 / 写入 APPLICATION…" : "写入 APPLICATION…", true, false);
        editApp.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { showAppEditDialog(a, f, app, h); }
        });
        appBox.addView(editApp, topLp(a, 8));
        if (app != null && app.length > 0) {
            Button rmApp = smallButton(a, "移除 APPLICATION 块", false, false);
            rmApp.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    writeBlockAsync(a, f, CyrCylMeta.BLOCK_APPLICATION, null, "已移除 APPLICATION");
                }
            });
            appBox.addView(rmApp, topLp(a, 6));
        }
        root.addView(appBox, topLp(a, 10));

        Button back = smallButton(a, "返回 CYL 列表", false, false);
        back.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { showListDialog(a); }
        });
        root.addView(back, topLp(a, 12));

        showDialog(a, root, 0.92f, 0.90f);
    }

    // ------------------------------------------------------------ CUE 编辑 / 写入

    private static void showCueEditDialog(final Activity a, final File f, CyrCueSheet old, final Header h) {
        stopPlayer();
        LinearLayout root = rootBox(a);
        addHeader(a, root, "编辑 CUESHEET", new View.OnClickListener() {
            @Override public void onClick(View v) { showFileDialog(a, f); }
        });

        final EditText catalog = edit(a, "Catalog（ASCII，可留空）", old == null ? "" : old.catalog, false);
        root.addView(label(a, "Catalog"), topLp(a, 8));
        root.addView(catalog, topLp(a, 4));

        final EditText leadIn = edit(a, "lead-in 秒", old == null ? "0" :
                String.format(Locale.US, "%.3f", old.leadInSamples / (double) Math.max(1, h.rate)), false);
        leadIn.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        root.addView(label(a, "Lead-in（秒）"), topLp(a, 8));
        root.addView(leadIn, topLp(a, 4));

        final CheckBox cd = new CheckBox(a);
        cd.setText("CD 模式（is_cd）");
        cd.setTextColor(Color.parseColor("#E8F7FF"));
        cd.setChecked(old != null && old.isCd);
        root.addView(cd, topLp(a, 4));

        String tr = "";
        if (old != null && old.tracks != null && !old.tracks.isEmpty()) {
            List<CyrCueSheet.Track> ts = new ArrayList<>(old.tracks);
            Collections.sort(ts, new Comparator<CyrCueSheet.Track>() {
                @Override public int compare(CyrCueSheet.Track x, CyrCueSheet.Track y) {
                    return Long.compare(x.offsetSamples, y.offsetSamples);
                }
            });
            StringBuilder sb = new StringBuilder();
            for (CyrCueSheet.Track t : ts) {
                if (sb.length() > 0) sb.append('\n');
                sb.append(String.format(Locale.US, "%.3f", t.offsetSamples / (double) Math.max(1, h.rate)));
            }
            tr = sb.toString();
        } else {
            // 默认每 180 秒分一轨
            double dur = h.total / (double) Math.max(1, h.rate);
            StringBuilder sb = new StringBuilder();
            for (double s = 0; s < dur - 1e-6; s += 180.0) {
                if (sb.length() > 0) sb.append('\n');
                sb.append(String.format(Locale.US, "%.0f", s));
            }
            if (sb.length() == 0) sb.append("0");
            tr = sb.toString();
        }
        final EditText tracks = edit(a, "每行一个分轨起点：秒 或 MM:SS.mmm", tr, true);
        tracks.setMinLines(4);
        root.addView(label(a, "分轨起点（每行一个，自动编号 #01…#NN）"), topLp(a, 10));
        root.addView(tracks, topLp(a, 4));

        TextView note = text(a, "写入采用 FLAC CUESHEET 同构块（396 字节头 + 每轨索引）；只重写 CYL 元数据区，音频帧逐字节保留。", 11,
                Color.parseColor("#9FB5C9"));
        note.setLineSpacing(dp(a, 2), 1f);
        root.addView(note, topLp(a, 8));

        LinearLayout ops = new LinearLayout(a);
        ops.setOrientation(LinearLayout.HORIZONTAL);
        final Button cancel = smallButton(a, "取消", false, false);
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { showFileDialog(a, f); }
        });
        final Button save = smallButton(a, "写入 CUESHEET", true, false);
        LinearLayout.LayoutParams lp1 = new LinearLayout.LayoutParams(0, dp(a, 40), 1f);
        lp1.topMargin = dp(a, 12); lp1.rightMargin = dp(a, 4);
        ops.addView(cancel, lp1);
        LinearLayout.LayoutParams lp2 = new LinearLayout.LayoutParams(0, dp(a, 40), 1f);
        lp2.topMargin = dp(a, 12); lp2.leftMargin = dp(a, 4);
        ops.addView(save, lp2);
        root.addView(ops);

        final Dialog d = showDialog(a, root, 0.92f, 0.86f);
        save.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                final CyrCueSheet nc = new CyrCueSheet();
                nc.catalog = catalog.getText() == null ? "" : catalog.getText().toString().trim();
                double leadSec = parseDouble(leadIn.getText() == null ? "0" : leadIn.getText().toString(), 0);
                if (leadSec < 0) leadSec = 0;
                nc.leadInSamples = Math.round(leadSec * h.rate);
                nc.isCd = cd.isChecked();
                List<Double> starts = new ArrayList<>();
                String txt = tracks.getText() == null ? "" : tracks.getText().toString();
                String[] lines = txt.split("\\r?\\n");
                for (String line : lines) {
                    String s = line.trim();
                    if (s.isEmpty()) continue;
                    double sec = parseTime(s);
                    if (sec >= 0) starts.add(sec);
                }
                Collections.sort(starts);
                if (starts.isEmpty()) {
                    toast("至少填写一个分轨起点");
                    return;
                }
                double maxSec = h.total / (double) Math.max(1, h.rate);
                int num = 0;
                for (double sec : starts) {
                    if (sec < 0) sec = 0;
                    if (maxSec > 0 && sec > maxSec) sec = maxSec;
                    long off = Math.round(sec * h.rate);
                    CyrCueSheet.Track t = new CyrCueSheet.Track();
                    t.offsetSamples = off;
                    t.number = ++num;
                    t.isAudio = true;
                    CyrCueSheet.Index ix = new CyrCueSheet.Index();
                    ix.number = 1;
                    ix.offsetSamples = 0;
                    t.indices.add(ix);
                    nc.tracks.add(t);
                }
                final int count = nc.tracks.size();
                save.setEnabled(false);
                save.setText("写入中…");
                new Thread(new Runnable() {
                    @Override public void run() {
                        String err = null;
                        try {
                            CyrCylMeta.replaceBlock(f.getAbsolutePath(), CyrCylMeta.BLOCK_CUESHEET, nc.toBytes());
                        } catch (Throwable t) {
                            err = msg(t);
                        }
                        final String e = err;
                        MAIN.post(new Runnable() {
                            @Override public void run() {
                                if (e != null) {
                                    save.setEnabled(true);
                                    save.setText("写入 CUESHEET");
                                    toast("写入失败：" + e);
                                    return;
                                }
                                try { if (dialog == d) dialog.dismiss(); } catch (Throwable ignored) { }
                                toast("CUESHEET 已写入：" + count + " 轨");
                                showFileDialog(a, f);
                            }
                        });
                    }
                }, "cue-write").start();
            }
        });
    }

    // ------------------------------------------------------------ APPLICATION 编辑 / 写入

    private static void showAppEditDialog(final Activity a, final File f, byte[] old, final Header h) {
        stopPlayer();
        LinearLayout root = rootBox(a);
        addHeader(a, root, "编辑 APPLICATION", new View.OnClickListener() {
            @Override public void onClick(View v) { showFileDialog(a, f); }
        });
        String oldId = old != null && old.length >= 4 ? CyrCylMeta.applicationId(old) : "CYRM";
        String oldPayload = "";
        if (old != null && old.length > 4) {
            oldPayload = new String(old, 4, old.length - 4, StandardCharsets.UTF_8);
        }
        final EditText id = edit(a, "4 字节 ASCII app id，如 CYRM", oldId, false);
        id.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4)});
        root.addView(label(a, "APPLICATION app id（4 字符）"), topLp(a, 8));
        root.addView(id, topLp(a, 4));

        final EditText payload = edit(a, "UTF-8 负载文本（可留空）", oldPayload, true);
        payload.setMinLines(4);
        root.addView(label(a, "负载内容（UTF-8）"), topLp(a, 10));
        root.addView(payload, topLp(a, 4));

        TextView note = text(a, "写入 FLAC APPLICATION 同构块（type 14 = 4 字节 app id + 负载）；只重写元数据区，音频帧原样保留。", 11,
                Color.parseColor("#9FB5C9"));
        note.setLineSpacing(dp(a, 2), 1f);
        root.addView(note, topLp(a, 8));

        LinearLayout ops = new LinearLayout(a);
        ops.setOrientation(LinearLayout.HORIZONTAL);
        Button cancel = smallButton(a, "取消", false, false);
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { showFileDialog(a, f); }
        });
        final Button save = smallButton(a, "写入 APPLICATION", true, false);
        LinearLayout.LayoutParams lp1 = new LinearLayout.LayoutParams(0, dp(a, 40), 1f);
        lp1.topMargin = dp(a, 12); lp1.rightMargin = dp(a, 4);
        ops.addView(cancel, lp1);
        LinearLayout.LayoutParams lp2 = new LinearLayout.LayoutParams(0, dp(a, 40), 1f);
        lp2.topMargin = dp(a, 12); lp2.leftMargin = dp(a, 4);
        ops.addView(save, lp2);
        root.addView(ops);

        final Dialog d = showDialog(a, root, 0.92f, 0.80f);
        save.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                String sid = id.getText() == null ? "" : id.getText().toString().trim();
                if (sid.isEmpty()) {
                    toast("请填写 4 字符 app id");
                    return;
                }
                while (sid.length() < 4) sid = sid + " ";
                final byte[] appBlock = CyrCylMeta.buildApplication(sid.substring(0, 4),
                        payload.getText() == null ? new byte[0] : payload.getText().toString().getBytes(StandardCharsets.UTF_8));
                save.setEnabled(false);
                save.setText("写入中…");
                new Thread(new Runnable() {
                    @Override public void run() {
                        String err = null;
                        try {
                            CyrCylMeta.replaceBlock(f.getAbsolutePath(), CyrCylMeta.BLOCK_APPLICATION, appBlock);
                        } catch (Throwable t) {
                            err = msg(t);
                        }
                        final String e = err;
                        MAIN.post(new Runnable() {
                            @Override public void run() {
                                if (e != null) {
                                    save.setEnabled(true);
                                    save.setText("写入 APPLICATION");
                                    toast("写入失败：" + e);
                                    return;
                                }
                                try { if (dialog == d) dialog.dismiss(); } catch (Throwable ignored) { }
                                toast("APPLICATION 已写入：" + appBlock.length + " B");
                                showFileDialog(a, f);
                            }
                        });
                    }
                }, "cue-app-write").start();
            }
        });
    }

    private static void writeBlockAsync(final Activity a, final File f, final int type, final byte[] data,
                                        final String okMsg) {
        toast("正在写入元数据…");
        new Thread(new Runnable() {
            @Override public void run() {
                String err = null;
                try {
                    if (data == null) CyrCylMeta.removeBlock(f.getAbsolutePath(), type);
                    else CyrCylMeta.replaceBlock(f.getAbsolutePath(), type, data);
                } catch (Throwable t) {
                    err = msg(t);
                }
                final String e = err;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (e != null) {
                            toast("写入失败：" + e);
                            return;
                        }
                        toast(okMsg);
                        showFileDialog(a, f);
                    }
                });
            }
        }, "cue-meta-write").start();
    }

    // ------------------------------------------------------------ 分轨导入工程

    private static void importAsync(final Activity a, final File f, final Header h, final TextView status,
                                    final int[] nums, final long[] cs, final long[] ce, final boolean all) {
        if (status != null) status.setText(all ? "正在解码并导入全部分轨…" : "正在解码并导入曲目 " + nums[0] + "…");
        new Thread(new Runnable() {
            @Override public void run() {
                int ok = 0;
                String err = null;
                for (int i = 0; i < cs.length; i++) {
                    String label = "曲目 " + nums[i];
                    final String st = "正在导入 " + label + "（" + (i + 1) + "/" + cs.length + "）…";
                    MAIN.post(new Runnable() { @Override public void run() { if (status != null) status.setText(st); } });
                    try {
                        importOne(f, h, cs[i], ce[i], label);
                        ok++;
                    } catch (Throwable t) {
                        err = "曲目 " + nums[i] + "：" + msg(t);
                        break;
                    }
                }
                final int done = ok;
                final String e = err;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (e != null) {
                            toast("导入失败（成功 " + done + " 条）：" + e);
                            if (status != null) status.setText("导入失败（成功 " + done + " 条）：" + e);
                        } else {
                            toast("已导入 " + done + " 条 CUE 分轨到多轨工程");
                            if (status != null) status.setText("已导入 " + done + " 条分轨到多轨工程（打开多轨编辑器即可看到独立音轨）");
                        }
                    }
                });
            }
        }, "cue-import").start();
    }

    private static void importOne(File f, Header h, long cs, long ce, String label) throws Exception {
        File cache = CyrPlay.cueCacheFile(f.getAbsolutePath(), f.lastModified(), f.length(), cs, ce);
        if (cache == null) throw new Exception("缓存路径不可用");
        CyrPlay.decodeCylRangeToCache(f.getAbsolutePath(), cache, cs, ce, label);
        PcmBuffer pcm = CyrFfmpeg.loadStereoWav(cache);
        if (pcm == null) throw new Exception("分轨 WAV 解析失败");
        int projectRate = 44100;
        try {
            Class<?> pcls = Class.forName("com.multitrack.app.model.Project");
            Object project = pcls.getField("INSTANCE").get(null);
            Object sr = pcls.getMethod("getSampleRate").invoke(project);
            if (sr instanceof Integer && (Integer) sr > 0) projectRate = (Integer) sr;
        } catch (Throwable ignored) {
        }
        if (projectRate > 0 && pcm.getSampleRate() > 0 && pcm.getSampleRate() != projectRate) {
            float[] l = Resampler.resample(pcm.getLeft(), pcm.getSampleRate(), projectRate);
            float[] r = Resampler.resample(pcm.getRight(), pcm.getSampleRate(), projectRate);
            int n = l == null ? 0 : l.length;
            if (r == null || r.length < n) r = l;
            pcm = new PcmBuffer(projectRate, 2, l, r, n, null);
        }
        String bufId = "cue_" + System.nanoTime();
        AudioBufferStore.INSTANCE.put(bufId, pcm);
        addProjectTrack(bufId, "CUE " + label + " · " + f.getName(), pcm.getFrames());
    }

    private static void addProjectTrack(String bufId, String name, int frames) throws Exception {
        Class<?> pcls = Class.forName("com.multitrack.app.model.Project");
        Object project = pcls.getField("INSTANCE").get(null);
        Object track = pcls.getMethod("addTrack").invoke(project);
        Method setName = track.getClass().getMethod("setName", String.class);
        setName.invoke(track, name);
        String color = "#4FC3F7";
        try {
            Object c = track.getClass().getMethod("getColor").invoke(track);
            if (c instanceof String) color = (String) c;
        } catch (Throwable ignored) {
        }
        Class<?> tcls = Class.forName("com.multitrack.app.model.Track");
        Method addClip = pcls.getMethod("addClip", tcls, String.class, String.class, int.class, int.class, String.class);
        addClip.invoke(project, track, bufId, name, frames, 0, color);
        try { pcls.getMethod("notifyChanged").invoke(project); } catch (Throwable ignored) { }
    }

    // ------------------------------------------------------------ 播放

    private static void togglePlay(Activity a, File f, Header h, long cs, long ce, String label, Button btn) {
        String key = f.getAbsolutePath() + ":" + cs + ":" + ce;
        if (player != null && key.equals(playingKey)) {
            stopPlayer();
            return;
        }
        stopPlayer();
        final int token = ++playToken;
        final Button b = btn;
        b.setEnabled(false);
        b.setText("解码中…");
        new Thread(new Runnable() {
            @Override public void run() {
                String err = null;
                try {
                    File out = CyrPlay.cueCacheFile(f.getAbsolutePath(), f.lastModified(), f.length(), cs, ce);
                    if (out == null) throw new Exception("缓存路径不可用");
                    CyrPlay.decodeCylRangeToCache(f.getAbsolutePath(), out, cs, ce, label);
                    final File ready = out;
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            if (token != playToken) return;
                            try {
                                MediaPlayer mp = new MediaPlayer();
                                mp.setDataSource(ready.getAbsolutePath());
                                mp.prepare();
                                mp.start();
                                player = mp;
                                playingKey = f.getAbsolutePath() + ":" + cs + ":" + ce;
                                playingButton = b;
                                b.setText("停止");
                                b.setEnabled(true);
                                final MediaPlayer thisMp = mp;
                                mp.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
                                    @Override public void onCompletion(MediaPlayer m) {
                                        MAIN.post(new Runnable() {
                                            @Override public void run() {
                                                if (player == thisMp) stopPlayer();
                                            }
                                        });
                                    }
                                });
                            } catch (Throwable t) {
                                b.setText("播放");
                                b.setEnabled(true);
                                toast("播放失败：" + msg(t));
                            }
                        }
                    });
                } catch (Throwable t) {
                    err = msg(t);
                }
                if (err != null) {
                    final String e = err;
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            if (token != playToken) return;
                            b.setText("播放");
                            b.setEnabled(true);
                            toast("分轨解码失败：" + e);
                        }
                    });
                }
            }
        }, "cue-play").start();
    }

    private static void stopPlayer() {
        playToken++;
        playingKey = null;
        if (playingButton != null) {
            try {
                playingButton.setText("播放");
                playingButton.setEnabled(true);
            } catch (Throwable ignored) { }
        }
        playingButton = null;
        MediaPlayer mp = player;
        player = null;
        if (mp != null) {
            try { if (mp.isPlaying()) mp.stop(); } catch (Throwable ignored) { }
            try { mp.reset(); } catch (Throwable ignored) { }
            try { mp.release(); } catch (Throwable ignored) { }
        }
    }

    // ------------------------------------------------------------ CUE 区间 / 头

    private static Header readHeader(File f) {
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            byte[] h = new byte[64];
            if (r.read(h) < 64) return null;
            if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'L' || h[3] != '1') return null;
            Header x = new Header();
            x.bits = h[8] & 0xff;
            x.ch = h[9] & 0xff;
            x.rate = CyrFmt.le32(h, 12);
            x.total = CyrFmt.le64(h, 16);
            x.stems = CyrFmt.le16(h, 30);
            if (x.rate <= 0 || x.total <= 0) return null;
            return x;
        } catch (Throwable t) {
            return null;
        }
    }

    private static List<Range> buildRanges(CyrCueSheet cue, int rate, long total) {
        List<Range> out = new ArrayList<>();
        if (cue == null || cue.tracks == null || cue.tracks.isEmpty() || rate <= 0 || total <= 0) return out;
        List<CyrCueSheet.Track> ts = new ArrayList<>(cue.tracks);
        Collections.sort(ts, new Comparator<CyrCueSheet.Track>() {
            @Override public int compare(CyrCueSheet.Track a, CyrCueSheet.Track b) {
                return Long.compare(a.offsetSamples, b.offsetSamples);
            }
        });
        for (int i = 0; i < ts.size(); i++) {
            CyrCueSheet.Track t = ts.get(i);
            if (t == null) continue;
            long cs = Math.max(0L, Math.min(t.offsetSamples, total));
            long ce = i + 1 < ts.size() ? Math.max(0L, Math.min(ts.get(i + 1).offsetSamples, total)) : total;
            if (ce <= cs) continue;
            Range r = new Range();
            r.cs = cs;
            r.ce = ce;
            r.number = t.number > 0 ? t.number : (i + 1);
            out.add(r);
        }
        return out;
    }

    // ------------------------------------------------------------ 小工具 / 布局

    private static LinearLayout rootBox(Activity a) {
        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(a, 16), dp(a, 14), dp(a, 16), dp(a, 14));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor("#F2121B28"));
        bg.setCornerRadius(dp(a, 16));
        bg.setStroke(dp(a, 1), Color.parseColor("#33FFFFFF"));
        root.setBackground(bg);
        return root;
    }

    private static void addHeader(Activity a, LinearLayout root, String titleText, View.OnClickListener close) {
        LinearLayout header = new LinearLayout(a);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = text(a, titleText, 16, Color.parseColor("#E8F7FF"));
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setSingleLine(true);
        header.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        Button closeBtn = smallButton(a, "关闭", false, false);
        closeBtn.setOnClickListener(close);
        header.addView(closeBtn, new LinearLayout.LayoutParams(dp(a, 54), dp(a, 32)));
        root.addView(header);
    }

    private static LinearLayout section(Activity a) {
        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(dp(a, 12), dp(a, 11), dp(a, 12), dp(a, 11));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor("#24101A26"));
        bg.setCornerRadius(dp(a, 10));
        bg.setStroke(dp(a, 1), Color.parseColor("#22FFFFFF"));
        box.setBackground(bg);
        return box;
    }

    private static TextView text(Activity a, String s, int size, int color) {
        TextView t = new TextView(a);
        t.setText(s);
        t.setTextSize(size);
        t.setTextColor(color);
        return t;
    }

    private static EditText edit(Activity a, String hint, String value, boolean multi) {
        EditText e = new EditText(a);
        e.setHint(hint);
        e.setText(value == null ? "" : value);
        e.setTextSize(13);
        e.setTextColor(Color.parseColor("#E8F7FF"));
        e.setHintTextColor(Color.parseColor("#7F93A8"));
        e.setBackgroundColor(Color.parseColor("#33101A26"));
        e.setPadding(dp(a, 8), dp(a, 8), dp(a, 8), dp(a, 8));
        if (multi) {
            e.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        } else {
            e.setSingleLine(true);
        }
        return e;
    }

    private static TextView label(Activity a, String s) {
        TextView t = text(a, s, 12, Color.parseColor("#B8D6EE"));
        t.setTypeface(Typeface.DEFAULT_BOLD);
        return t;
    }

    private static Button smallButton(Activity a, String s, boolean primary, boolean bold) {
        Button b = new Button(a);
        b.setText(s);
        b.setAllCaps(false);
        b.setTextSize(12);
        b.setTextColor(primary ? Color.parseColor("#08131F") : Color.parseColor("#E8F7FF"));
        if (bold) b.setTypeface(Typeface.DEFAULT_BOLD);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(primary ? Color.parseColor("#7FD8FF") : Color.parseColor("#2A101A26"));
        bg.setCornerRadius(dp(a, 8));
        bg.setStroke(dp(a, 1), primary ? Color.parseColor("#AA7FD8FF") : Color.parseColor("#33FFFFFF"));
        b.setBackground(bg);
        b.setPadding(dp(a, 8), 0, dp(a, 8), 0);
        b.setMinHeight(0);
        b.setMinimumHeight(0);
        return b;
    }

    private static LinearLayout.LayoutParams topLp(Activity a, int topDp) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(a, topDp);
        return lp;
    }

    private static int dp(Activity a, int v) {
        return (int) (v * a.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static Dialog showDialog(Activity a, View content, float widthFrac, float heightFrac) {
        try { if (dialog != null) dialog.dismiss(); } catch (Throwable ignored) { }
        ScrollView sv = new ScrollView(a);
        sv.setFillViewport(true);
        sv.addView(content, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        final Dialog d = new Dialog(a);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);
        d.setContentView(sv);
        Window w = d.getWindow();
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(0));
            WindowManager.LayoutParams lp = w.getAttributes();
            int sw = a.getResources().getDisplayMetrics().widthPixels;
            int sh = a.getResources().getDisplayMetrics().heightPixels;
            lp.width = (int) (sw * widthFrac);
            lp.height = heightFrac >= 0.99f ? WindowManager.LayoutParams.WRAP_CONTENT : (int) (sh * heightFrac);
            lp.gravity = Gravity.CENTER;
            w.setAttributes(lp);
        }
        d.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface di) {
                if (dialog == d) {
                    stopPlayer();
                    dialog = null;
                }
            }
        });
        dialog = d;
        d.show();
        return d;
    }

    private static double parseDouble(String s, double def) {
        try { return Double.parseDouble(s.trim()); } catch (Throwable t) { return def; }
    }

    private static double parseTime(String s) {
        try {
            String x = s.trim();
            if (x.indexOf(':') >= 0) {
                String[] p = x.split(":");
                double total = 0;
                for (String q : p) total = total * 60.0 + Double.parseDouble(q.trim());
                return total;
            }
            return Double.parseDouble(x);
        } catch (Throwable t) {
            return -1;
        }
    }

    private static String fmtTime(long ms) {
        if (ms < 0) ms = 0;
        long s = ms / 1000L;
        long m = s / 60L;
        long sec = s % 60L;
        long cs = (ms % 1000L) / 10L;
        return String.format(Locale.US, "%02d:%02d.%02d", m, sec, cs);
    }

    private static String msg(Throwable t) {
        if (t == null) return "未知错误";
        String m = t.getMessage();
        return m == null || m.isEmpty() ? t.getClass().getSimpleName() : m;
    }

    private static void toast(final String s) {
        MAIN.post(new Runnable() {
            @Override public void run() {
                try {
                    Context c = AppCtxProvider.app();
                    if (c != null) Toast.makeText(c, s, Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) { }
            }
        });
    }
}
