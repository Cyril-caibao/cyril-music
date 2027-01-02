package com.cyril.app;

import android.app.Activity;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.OpenableColumns;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.ArrayAdapter;

import com.cyril.codec.AudioImport;
import com.cyril.codec.CylCodec;
import com.cyril.codec.NeuralCodec;
import com.cyril.codec.NeuralContainer;
import com.cyril.codec.Resampler;
import com.cyril.codec.WavIo;

import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * 轻量多轨编辑器：把几条音频当作 STEMS 编成 .cyl，再解码混音试听 / 分轨导出 / 校验。
 *
 * <p>内存模型：选中的音频在后台解成 16 bit WAV 落盘，轨对象只保留文件句柄与时长；
 * 编码时 native 按块从 WAV 流式读取，Java 堆里不驻留整首 PCM。
 * 每条轨可带自己的时间线起止（start / length），区间外为确定性静音。</p>
 */
public class StemEditorActivity extends Activity {

    private static final int REQ_PICK = 0xC11;
    private static final int REQ_PICK_CYL = 0xC12;
    private static final int REQ_PICK_PROJ = 0xC13;
    private static final int REQ_SAVE_AS = 0xC14;
    private static final int SAMPLE_RATE = 48000;
    private static final long STEP_SAMPLES = SAMPLE_RATE / 2;   // 0.5 s 步进

    private LinearLayout stemList;
    private TextView tvStatus, tvEstimate;
    private Spinner spProfile;
    private Button btnAddStem, btnOpenCyl, btnImportProj, btnImportStems, btnEncodeCyl, btnPlay, btnExportStems, btnVerifyCyl, btnSaveAs;
    private Button navPlay, navCyl, navCyr;
    private ProgressBar pbEncode;
    private Button btnCancelEncode;
    private volatile boolean encRunning;
    private long encT0;
    private final Handler progH = new Handler(Looper.getMainLooper());

    private final Runnable progTick = new Runnable() {
        @Override public void run() {
            if (!encRunning) return;
            long[] pp = CylCodec.nativeEncodeProgress();
            long done = pp != null && pp.length > 1 ? pp[0] : 0;
            long total = pp != null && pp.length > 1 ? pp[1] : 0;
            long el = System.currentTimeMillis() - encT0;
            if (total <= 0) {
                tvStatus.setText(String.format(Locale.US, "编码中… 准备中 · 已用 %s", fmtDur(el)));
            } else {
                int pct = (int) Math.min(1000, done * 1000 / total);
                pbEncode.setProgress(pct);
                long eta = done > 0 ? (long) (el * (double) (total - done) / done) : 0;
                tvStatus.setText(String.format(Locale.US,
                        "编码中… %d/%d 帧（%.1f%%）\n已用 %s · 预计剩余 %s",
                        done, total, done * 100.0 / total, fmtDur(el), fmtDur(eta)));
            }
            progH.postDelayed(this, 250);
        }
    };

    private final List<Stem> stems = new ArrayList<>();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ExecutorService pool = Executors.newSingleThreadExecutor();

    private File cylFile;
    private HiFiPlayer hifi;
    private int profile = 4;
    private boolean busy;
    /* 从已打开的 .cyl 里继承的元数据（再次编码时原样写回） */
    private String[] inheritTags;
    private String inheritLyrics;
    private String inheritSummary = "";
    private int stemSeq = 0;
    private NeuralCodec neural;   // 导入 .cyr 时才建，加载模型有成本

    static final class Stem {
        String name;
        File wav;
        long frames;
        int channels;
        long start = 0;
        float gain = 1f;
        boolean mute;
        boolean readOnly;   /* 来自已打开的 .cyl：只能试听/导出，不能再编码 */
        TextView nameView, meta, pct;
        SeekBar bar;
        CheckBox muteBox;
    }

    @Override
    protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        setContentView(R.layout.activity_stem);

        stemList = findViewById(R.id.stemList);
        tvStatus = findViewById(R.id.tvStemStatus);
        tvEstimate = findViewById(R.id.tvEstimate);
        spProfile = findViewById(R.id.spProfile);
        btnAddStem = findViewById(R.id.btnAddStem);
        btnOpenCyl = findViewById(R.id.btnOpenCyl);
        btnImportStems = findViewById(R.id.btnImportStems);
        btnEncodeCyl = findViewById(R.id.btnEncodeCyl);
        btnPlay = findViewById(R.id.btnPlay);
        btnExportStems = findViewById(R.id.btnExportStems);
        btnVerifyCyl = findViewById(R.id.btnVerifyCyl);
        btnImportProj = findViewById(R.id.btnImportProj);
        pbEncode = findViewById(R.id.pbEncode);
        btnCancelEncode = findViewById(R.id.btnCancelEncode);
        btnSaveAs = findViewById(R.id.btnSaveAs);
        navPlay = findViewById(R.id.btnNavPlay);
        navCyl = findViewById(R.id.btnNavCyl);
        navCyr = findViewById(R.id.btnNavCyr);

        ArrayAdapter<String> ad = new ArrayAdapter<>(this, android.R.layout.simple_spinner_dropdown_item,
                new String[]{"快速 · p4", "标准 · p6", "极限 · p8"});
        spProfile.setAdapter(ad);
        spProfile.setSelection(0);
        spProfile.setOnItemSelectedListener(new android.widget.AdapterView.OnItemSelectedListener() {
            @Override public void onItemSelected(android.widget.AdapterView<?> p, View v, int pos, long id) {
                profile = pos == 0 ? 4 : (pos == 1 ? 6 : 8);
                refreshEstimate();
            }
            @Override public void onNothingSelected(android.widget.AdapterView<?> p) { }
        });

        btnAddStem.setOnClickListener(v -> pickAudio());
        btnOpenCyl.setOnClickListener(v -> pickCyl());
        btnImportStems.setOnClickListener(v -> importStems());
        btnEncodeCyl.setOnClickListener(v -> doEncode());
        btnPlay.setOnClickListener(v -> onPlayToggle());
        btnExportStems.setOnClickListener(v -> doExport());
        btnVerifyCyl.setOnClickListener(v -> doVerify());
        btnImportProj.setOnClickListener(v -> pickProject());
        btnCancelEncode.setOnClickListener(v -> {
            btnCancelEncode.setEnabled(false);
            tvStatus.setText("正在取消…（当前帧编完即停）");
            CylCodec.nativeEncodeCancel();
        });
        btnSaveAs.setOnClickListener(v -> askSaveAs());
        navPlay.setOnClickListener(v -> Nav.openPlayer(this));
        navCyl.setOnClickListener(v -> Nav.openDaw(this));
        navCyr.setOnClickListener(v -> Nav.openCyr(this));
        Nav.mark(Nav.CYL, navPlay, navCyl, navCyr);

        hifi = new HiFiPlayer(this, new File(getCacheDir(), "cylpreview"), new HiFiPlayer.Listener() {
            @Override public void onState(int st, String msg) {
                if (st == HiFiPlayer.ENDED) toast("试听结束");
            }
            @Override public void onProgress(long pos, long total) {
                if (total > 0) tvStatus.setText(String.format(Locale.US,
                        "试听中 %d.%01d / %d.%01d s", pos / 1000, (pos / 100) % 10, total / 1000, (total / 100) % 10));
            }
        });

        refreshEstimate();

        /* 从文件管理器“打开方式”进来：直接载入这个 .cyl */
        Uri openUri = getIntent() != null ? getIntent().getData() : null;
        if (openUri != null) openExistingCyl(openUri);
        DspInline.attach(this);
        CyrLiquidGlass.install(this);
    }

    @Override
    protected void onDestroy() {
        if (hifi != null) hifi.release();
        pool.shutdownNow();
        super.onDestroy();
    }

    // ---------------------------------------------------------------- 选轨

    private void pickCyl() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        startActivityForResult(i, REQ_PICK_CYL);
    }

    private void pickAudio() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("audio/*");
        i.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
        startActivityForResult(i, REQ_PICK);
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (req == REQ_PICK_PROJ) {
            if (res == RESULT_OK && data != null && data.getData() != null) importProject(data.getData());
            return;
        }
        if (req == REQ_SAVE_AS) {
            if (res == RESULT_OK && data != null && data.getData() != null) saveAsCyl(data.getData());
            return;
        }
        if (req == REQ_PICK_CYL) {
            if (res == RESULT_OK && data != null && data.getData() != null) openExistingCyl(data.getData());
            return;
        }
        if (req != REQ_PICK || res != RESULT_OK || data == null) return;
        List<Uri> uris = new ArrayList<>();
        if (data.getClipData() != null) {
            for (int i = 0; i < data.getClipData().getItemCount(); i++)
                uris.add(data.getClipData().getItemAt(i).getUri());
        } else if (data.getData() != null) {
            uris.add(data.getData());
        }
        if (uris.isEmpty()) return;
        if (stems.size() + uris.size() > 6) {
            toast("最多 6 条轨（测试用）");
            return;
        }
        setBusy(true, "解码音频（落盘为临时 WAV）…");
        pool.execute(() -> {
            for (Uri u : uris) {
                String nm = queryName(u);
                File dst = new File(getCacheDir(), "stems/stem-" + (++stemSeq) + ".wav");
                try {
                    int[] rf = AudioImport.decodeStereoToWav(this, u, SAMPLE_RATE, dst, nm);
                    final Stem s = new Stem();
                    s.name = nm.length() > 22 ? nm.substring(0, 20) + "…" : nm;
                    s.wav = dst;
                    s.frames = rf[0];
                    s.channels = rf[1];
                    ui.post(() -> addStemRow(s));
                } catch (Throwable t) {
                    final String fnm = nm;
                    ui.post(() -> tvStatus.setText("解码失败：" + fnm + "\n" + t));
                }
            }
            ui.post(() -> { setBusy(false, null); refreshEstimate(); });
        });
    }

    private String queryName(Uri u) {
        String nm = null;
        try (Cursor c = getContentResolver().query(u, null, null, null, null)) {
            if (c != null && c.moveToFirst()) {
                int i = c.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                if (i >= 0) nm = c.getString(i);
            }
        } catch (Throwable ignored) { }
        if (nm == null || nm.isEmpty()) nm = nameOf(u);
        int dot = nm.lastIndexOf('.');
        if (dot > 0) nm = nm.substring(0, dot);
        return nm;
    }

    private String nameOf(Uri u) {
        String s = u.getLastPathSegment();
        if (s == null) return "track";
        int slash = s.lastIndexOf('/');
        if (slash >= 0) s = s.substring(slash + 1);
        if (s.contains(":")) s = s.substring(s.lastIndexOf(':') + 1);
        return s;
    }

    private void addStemRow(Stem s) {
        stems.add(s);
        buildStemRow(s);
    }

    private void buildStemRow(Stem s) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.VERTICAL);
        row.setPadding(0, dp(6), 0, dp(6));

        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);

        TextView name = new TextView(this);
        name.setText(s.name);
        name.setTextColor(0xFFDCEBFA);
        name.setTextSize(12);
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        head.addView(name, lp);
        s.nameView = name;

        Button solo = new Button(this);
        solo.setText("▶");
        solo.setTextSize(12);
        solo.setBackground(null);
        solo.setStateListAnimator(null);
        solo.setTextColor(0xFF9BE0C8);
        solo.setOnClickListener(v -> playStem(stems.indexOf(s)));
        head.addView(solo);

        s.pct = new TextView(this);
        s.pct.setTextColor(0xFF8FE3FF);
        s.pct.setTextSize(11);
        s.pct.setText("100%");
        head.addView(s.pct);

        s.muteBox = new CheckBox(this);
        s.muteBox.setText("静音");
        s.muteBox.setTextSize(10);
        s.muteBox.setTextColor(0xFF9FB4C8);
        s.muteBox.setOnCheckedChangeListener((b, c) -> { s.mute = c; s.bar.setEnabled(!c); });
        head.addView(s.muteBox);

        Button del = new Button(this);
        del.setText("×");
        del.setTextSize(12);
        del.setBackground(null);
        del.setStateListAnimator(null);
        del.setTextColor(0xFFFF8E8E);
        del.setOnClickListener(v -> {
            stems.remove(s);
            stemList.removeView(row);
            if (s.wav != null) //noinspection ResultOfMethodCallIgnored
                s.wav.delete();
            refreshEstimate();
        });
        head.addView(del);

        row.addView(head);

        /* 起止时间行：− / + 调整起始偏移（0.5 s 步进） */
        LinearLayout metaRow = new LinearLayout(this);
        metaRow.setOrientation(LinearLayout.HORIZONTAL);
        metaRow.setGravity(Gravity.CENTER_VERTICAL);

        Button back = new Button(this);
        back.setText("−");
        back.setTextSize(12);
        back.setBackground(null);
        back.setStateListAnimator(null);
        back.setTextColor(0xFF9FB4C8);
        back.setOnClickListener(v -> {
            if (s.start >= STEP_SAMPLES) s.start -= STEP_SAMPLES;
            refreshMeta(s);
        });
        metaRow.addView(back);

        s.meta = new TextView(this);
        s.meta.setTextColor(0xFF7E93A8);
        s.meta.setTextSize(10);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        metaRow.addView(s.meta, mlp);

        Button fwd = new Button(this);
        fwd.setText("+");
        fwd.setTextSize(12);
        fwd.setBackground(null);
        fwd.setStateListAnimator(null);
        fwd.setTextColor(0xFF9FB4C8);
        fwd.setOnClickListener(v -> {
            s.start += STEP_SAMPLES;
            refreshMeta(s);
        });
        metaRow.addView(fwd);

        row.addView(metaRow);

        s.bar = new SeekBar(this);
        s.bar.setMax(200);
        s.bar.setProgress(100);
        s.bar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar b, int p, boolean fromUser) {
                s.gain = p / 100f;
                s.pct.setText(p + "%");
            }
            @Override public void onStartTrackingTouch(SeekBar b) { }
            @Override public void onStopTrackingTouch(SeekBar b) { }
        });
        row.addView(s.bar);

        stemList.addView(row);
        refreshMeta(s);
        if (CyrGlasmioUi.useGlasmio(this)) CyrGlasmioUi.apply(this);
    }

    private void addReadOnlyRow(Stem s) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.VERTICAL);
        row.setPadding(0, dp(6), 0, dp(6));

        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);

        TextView name = new TextView(this);
        name.setText(s.name);
        name.setTextColor(0xFFDCEBFA);
        name.setTextSize(12);
        name.setSingleLine(true);
        name.setEllipsize(android.text.TextUtils.TruncateAt.END);
        head.addView(name, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        s.nameView = name;

        Button solo = new Button(this);
        solo.setText("▶");
        solo.setTextSize(12);
        solo.setBackground(null);
        solo.setStateListAnimator(null);
        solo.setTextColor(0xFF9BE0C8);
        solo.setOnClickListener(v -> playStem(stems.indexOf(s)));
        head.addView(solo);

        TextView tag = new TextView(this);
        tag.setText("已打开");
        tag.setTextSize(10);
        tag.setTextColor(0xFF7E93A8);
        head.addView(tag);

        row.addView(head);

        s.meta = new TextView(this);
        s.meta.setTextColor(0xFF7E93A8);
        s.meta.setTextSize(10);
        row.addView(s.meta);

        stemList.addView(row);
        refreshMeta(s);
        if (CyrGlasmioUi.useGlasmio(this)) CyrGlasmioUi.apply(this);
    }

    private void refreshMeta(Stem s) {
        double startSec = s.start / (double) SAMPLE_RATE;
        double dur = s.frames / (double) SAMPLE_RATE;
        String ch = s.channels > 2 ? (s.channels + " 声道") : (s.channels == 2 ? "立体声" : "单声道");
        s.meta.setText(String.format(Locale.US, "起 %.2f s · 长 %.2f s · 止 %.2f s · %s",
                startSec, dur, startSec + dur, ch));
        refreshEstimate();
    }

    // ---------------------------------------------------------------- 打开已有 CYL

    private void openExistingCyl(Uri uri) {
        setBusy(true, "拷贝 .cyl 到应用目录…");
        pool.execute(() -> {
            String err = null;
            File dst = null;
            try {
                dst = new File(getCacheDir(), "opened.cyl");
                try (java.io.InputStream in = getContentResolver().openInputStream(uri);
                     java.io.FileOutputStream out = new java.io.FileOutputStream(dst)) {
                    if (in == null) throw new java.io.IOException("无法读取");
                    byte[] buf = new byte[1 << 16];
                    int r;
                    while ((r = in.read(buf)) > 0) out.write(buf, 0, r);
                }
            } catch (Throwable t) {
                err = "拷贝失败：" + t.getMessage();
            }
            final String e = err;
            final File f = dst;
            if (e != null) { ui.post(() -> { setBusy(false, e); }); return; }

            long h = CylCodec.nativeOpen(f.getAbsolutePath());
            if (h == 0) {
                final String le = "打不开：" + CylCodec.lastError();
                ui.post(() -> setBusy(false, le));
                return;
            }
            int[] info = new int[6];
            CylCodec.nativeInfo(h, info);
            long frames = CylCodec.nativeFrames(h);
            int n = info[3];
            String[] namesA = new String[n];
            long[][] rgA = new long[n][2];
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < n; i++) {
                String nm = CylCodec.nativeStemName(h, i);
                long[] rg = new long[2];
                CylCodec.nativeStemRange(h, i, rg);
                namesA[i] = nm == null ? ("stem" + i) : nm;
                rgA[i] = rg;
                sb.append(i == 0 ? "" : "\n")
                  .append("  · ").append(namesA[i])
                  .append(String.format(Locale.US, "  起 %.2f s · 长 %.2f s",
                          rg[0] / 48000.0, rg[1] / 48000.0));
            }
            CylCodec.nativeClose(h);
            final String summary = CylCodec.nativeMetaSummary(f.getAbsolutePath());
            final String[] tags = CylCodec.nativeMetaTags(f.getAbsolutePath());
            final String lyrTxt = CylCodec.nativeMetaLyrics(f.getAbsolutePath());
            double sec = frames / (double) Math.max(1, info[0]);
            double kbps = f.length() * 8.0 / 1000.0 / Math.max(0.001, sec);
            final String text = String.format(Locale.US,
                    "✔ 已打开 %s\n%d 轨 · %.1f kHz · %d bit · %.2f s · %.2f MB（约 %.0f kbps）\n%s\n元数据：%s",
                    f.getName(), n, info[0] / 1000.0, info[2], sec, f.length() / 1048576.0, kbps, sb, summary);
            final String[] fn = namesA;
            final long[][] fr = rgA;
            final int fch = info[1];
            ui.post(() -> {
                cylFile = f;
                DspButton.setCylPath(f.getAbsolutePath());
                // 4.2.9：打开 CYL 不再用文件内旧 DSP 覆盖面板/本地保存的均衡器位置
                DspInline.reload(this);
                inheritTags = tags;
                inheritLyrics = lyrTxt;
                inheritSummary = summary;
                /* 已打开的文件替换掉可编辑轨：旧临时 WAV 一并清掉 */
                for (Stem s : stems) if (s.wav != null) //noinspection ResultOfMethodCallIgnored
                    s.wav.delete();
                stems.clear();
                stemList.removeAllViews();
                for (int i = 0; i < fn.length; i++) {
                    Stem s = new Stem();
                    s.name = fn[i];
                    s.readOnly = true;
                    s.start = fr[i][0];
                    s.frames = fr[i][1];
                    s.channels = fch;
                    s.gain = 1f;
                    stems.add(s);
                    addReadOnlyRow(s);
                }
                setBusy(false, text);
                btnImportStems.setVisibility(View.VISIBLE);
                btnPlay.setEnabled(true);
                btnExportStems.setEnabled(true);
                btnVerifyCyl.setEnabled(true);
                refreshEstimate();
            });
        });
    }

    // ------------------------------------------------ 导入已打开 .cyl 的分轨

    /** 把已打开 .cyl 的每条 stem 解码成 WAV，放回时间线继续编辑（保留起止与轨名）。 */
    private void importStems() {
        if (busy || cylFile == null) { toast("先打开一个 .cyl"); return; }
        setBusy(true, "解码分轨…");
        final File src = cylFile;
        pool.execute(() -> {
            long h = CylCodec.nativeOpen(src.getAbsolutePath());
            if (h == 0) { ui.post(() -> setBusy(false, "打开失败：" + CylCodec.lastError())); return; }
            int[] info = new int[6];
            CylCodec.nativeInfo(h, info);
            long total = CylCodec.nativeFrames(h);
            java.util.ArrayList<Stem> added = new java.util.ArrayList<>();
            for (int i = 0; i < info[3]; i++) {
                File wav = new File(getCacheDir(), "stems/imp-" + System.nanoTime() + "-" + i + ".wav");
                //noinspection ResultOfMethodCallIgnored
                wav.getParentFile().mkdirs();
                long[] rg = new long[2];
                CylCodec.nativeStemRange(h, i, rg);
                int rc = CylCodec.nativeDecodeRangeToWav(h, wav.getAbsolutePath(), null, i, rg[0], rg[1]);
                if (rc != 0) continue;
                Stem s = new Stem();
                String nm = CylCodec.nativeStemName(h, i);
                s.name = nm == null ? ("分轨 " + (i + 1)) : nm;
                s.wav = wav;
                s.frames = rg[1] > 0 ? rg[1] : Math.max(0, total - rg[0]);
                s.start = rg[0];
                s.channels = info[1];
                s.gain = 1f;
                added.add(s);
            }
            CylCodec.nativeClose(h);
            ui.post(() -> {
                /* 清掉只读预览行，换成可编辑轨 */
                stems.clear();
                stemList.removeAllViews();
                for (Stem s : added) addStemRow(s);
                setBusy(false, "已导入 " + added.size() + " 轨到时间线（元数据会随下次编码写回）");
                refreshEstimate();
            });
        });
    }

    // -------------------------------------------- 导入 .cyl 工程 / .cyr 音频

    private void pickProject() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        startActivityForResult(i, REQ_PICK_PROJ);
    }

    /** 按文件头识别：CYL1 = 工程（按存的 start/length 摆轨），CYR1 = 单条音轨。 */
    private void importProject(Uri uri) {
        if (busy) return;
        final String nm = queryName(uri);
        setBusy(true, "读入 " + nm + " …");
        pool.execute(() -> {
            String err = null;
            try {
                File copy = new File(getCacheDir(), "proj-" + System.nanoTime() + ".bin");
                copyUri(uri, copy);
                byte[] magic = new byte[4];
                try (java.io.FileInputStream in = new java.io.FileInputStream(copy)) {
                    if (in.read(magic) != 4) throw new java.io.IOException("文件过短");
                }
                String m = new String(magic, "ISO-8859-1");
                if ("CYL1".equals(m)) importCylProject(copy, nm);
                else if ("CYR1".equals(m)) importCyrFile(copy, nm);
                else err = "不是 .cyl / .cyr（头部=" + m + "）";
            } catch (Throwable t) {
                err = "导入失败：" + (t.getMessage() == null ? t.toString() : t.getMessage());
            }
            final String e = err;
            if (e != null) ui.post(() -> setBusy(false, e));
        });
    }

    /** .cyl → 逐轨解码成 WAV，按容器里的 start 摆放，元数据一并继承。 */
    private void importCylProject(File f, String nm) {
        long h = CylCodec.nativeOpen(f.getAbsolutePath());
        if (h == 0) { ui.post(() -> setBusy(false, "打不开：" + CylCodec.lastError())); return; }
        int[] info = new int[6];
        CylCodec.nativeInfo(h, info);
        ArrayList<Stem> added = new ArrayList<>();
        long timeline = 0;
        long total = CylCodec.nativeFrames(h);
        for (int i = 0; i < info[3]; i++) {
            File wav = new File(getCacheDir(), "stems/prj-" + System.nanoTime() + "-" + i + ".wav");
            //noinspection ResultOfMethodCallIgnored
            wav.getParentFile().mkdirs();
            long[] rg = new long[2];
            CylCodec.nativeStemRange(h, i, rg);
            if (CylCodec.nativeDecodeRangeToWav(h, wav.getAbsolutePath(), null, i,
                    rg[0], rg[1]) != 0) continue;
            Stem s = new Stem();
            String sn = CylCodec.nativeStemName(h, i);
            s.name = (sn == null || sn.isEmpty()) ? ("轨 " + (i + 1)) : sn;
            s.wav = wav;
            s.frames = rg[1] > 0 ? rg[1] : Math.max(0, total - rg[0]);
            s.start = rg[0];
            s.channels = info[1];
            s.gain = 1f;
            added.add(s);
            timeline = Math.max(timeline, s.start + s.frames);
        }
        CylCodec.nativeClose(h);

        final String summary = CylCodec.nativeMetaSummary(f.getAbsolutePath());
        final String[] tags = CylCodec.nativeMetaTags(f.getAbsolutePath());
        final String lyr = CylCodec.nativeMetaLyrics(f.getAbsolutePath());
        final long tl = timeline;
        final int cnt = added.size();
        ui.post(() -> {
            clearStems();
            cylFile = f;
            DspButton.setCylPath(f.getAbsolutePath());
            // 4.2.9：打开 CYL 不再用文件内旧 DSP 覆盖面板/本地保存的均衡器位置
            DspInline.reload(this);
            inheritTags = tags;
            inheritLyrics = lyr;
            inheritSummary = summary;
            for (Stem s : added) addStemRow(s);
            btnSaveAs.setVisibility(View.VISIBLE);
            btnSaveAs.setEnabled(true);
            btnPlay.setEnabled(true);
            btnExportStems.setEnabled(true);
            btnVerifyCyl.setEnabled(true);
            setBusy(false, String.format(Locale.US,
                    "✔ 已导入工程 %s\n%d 轨 · 时间线 %.2f s（按容器里的 start 摆放）\n元数据：%s",
                    nm, cnt, tl / 48000.0, summary));
            refreshEstimate();
        });
    }

    /** .cyr → 解成一条 48 kHz 立体声 WAV 轨（神经档靠 EnCodec 解码，高保真档抽原音轨）。 */
    private void importCyrFile(File f, String nm) {
        try {
            File wav = new File(getCacheDir(), "stems/cyr-" + System.nanoTime() + ".wav");
            long frames = decodeCyrToWav(f, wav, nm);
            Stem s = new Stem();
            s.name = nm;
            s.wav = wav;
            s.frames = frames;
            s.channels = 2;
            s.gain = 1f;
            ui.post(() -> {
                addStemRow(s);
                setBusy(false, String.format(Locale.US, "✔ 已导入 .cyr：%s · %.2f s（可直接混轨/再编 CYL）",
                        nm, frames / 48000.0));
                refreshEstimate();
            });
        } catch (Throwable t) {
            final String e = "解码 .cyr 失败：" + (t.getMessage() == null ? t.toString() : t.getMessage());
            ui.post(() -> setBusy(false, e));
        }
    }

    /** 解 .cyr 到 WAV（48 kHz/16 bit/立体声），返回帧数。 */
    private long decodeCyrToWav(File src, File dst, String nm) throws Exception {
        byte[] all = readAll(src);
        NeuralContainer.Parsed p = NeuralContainer.read(all);

        if (p.media != null && p.media.length > 0) {
            String ext = (p.header.mediaExt == null || p.header.mediaExt.isEmpty()) ? "m4a" : p.header.mediaExt;
            File tmp = new File(getCacheDir(), "cyrmedia-" + System.nanoTime() + "." + ext);
            writeFile(tmp, p.media);
            try {
                int[] rf = AudioImport.decodeStereoToWav(this, Uri.fromFile(tmp), SAMPLE_RATE, dst, nm);
                return rf[0];
            } finally {
                //noinspection ResultOfMethodCallIgnored
                tmp.delete();
            }
        }

        if (neural == null) neural = new NeuralCodec(this);
        if (!neural.isLoaded()) neural.load(null);
        int k = p.header.codebooks, nf = p.header.frameCount;
        float[] l = neural.decode(p.codes, k, nf, null);
        float[] r = p.codesR != null ? neural.decode(p.codesR, k, nf, null) : null;
        float g = p.header.gain > 0 ? p.header.gain : 1f;
        float[] lr = Resampler.resample(l, NeuralCodec.SR, SAMPLE_RATE);
        float[] rr = r != null ? Resampler.resample(r, NeuralCodec.SR, SAMPLE_RATE) : null;
        int n = lr.length;
        short[] out = new short[n * 2];
        for (int i = 0; i < n; i++) {
            short sv = clip(lr[i] * g);
            out[2 * i] = sv;
            out[2 * i + 1] = rr != null ? clip(rr[i] * g) : sv;
        }
        writeFile(dst, WavIo.write(out, SAMPLE_RATE, 2));
        return n;
    }

    private static short clip(float v) {
        if (v > 1f) v = 1f;
        if (v < -1f) v = -1f;
        return (short) Math.round(v * 32767f);
    }

    private void clearStems() {
        for (Stem s : stems) if (s.wav != null) //noinspection ResultOfMethodCallIgnored
            s.wav.delete();
        stems.clear();
        stemList.removeAllViews();
    }

    private void askSaveAs() {
        if (cylFile == null) { toast("先编码或导入工程"); return; }
        Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("application/octet-stream");
        i.putExtra(Intent.EXTRA_TITLE, "cyril-" + System.currentTimeMillis() + ".cyl");
        startActivityForResult(i, REQ_SAVE_AS);
    }

    private void saveAsCyl(Uri uri) {
        final File srcFile = cylFile;
        setBusy(true, "写入 .cyl …");
        pool.execute(() -> {
            String err = null;
            try (java.io.OutputStream out = getContentResolver().openOutputStream(uri)) {
                if (out == null) throw new java.io.IOException("无法写目标文件");
                java.io.FileInputStream in = new java.io.FileInputStream(srcFile);
                byte[] buf = new byte[1 << 16];
                int r;
                while ((r = in.read(buf)) > 0) out.write(buf, 0, r);
                in.close();
            } catch (Throwable t) {
                err = "导出失败：" + (t.getMessage() == null ? t.toString() : t.getMessage());
            }
            final String e = err;
            ui.post(() -> setBusy(false, e == null ? "✔ 已导出 .cyl 工程" : e));
        });
    }

    private void copyUri(Uri uri, File dst) throws Exception {
        try (java.io.InputStream in = getContentResolver().openInputStream(uri);
             java.io.FileOutputStream out = new java.io.FileOutputStream(dst)) {
            if (in == null) throw new java.io.IOException("无法读取");
            byte[] buf = new byte[1 << 16];
            int r;
            while ((r = in.read(buf)) > 0) out.write(buf, 0, r);
        }
    }

    private static byte[] readAll(File f) throws Exception {
        try (java.io.FileInputStream in = new java.io.FileInputStream(f)) {
            byte[] b = new byte[(int) f.length()];
            int off = 0;
            while (off < b.length) {
                int r = in.read(b, off, b.length - off);
                if (r <= 0) break;
                off += r;
            }
            return b;
        }
    }

    private void writeFile(File f, byte[] data) throws Exception {
        //noinspection ResultOfMethodCallIgnored
        f.getParentFile().mkdirs();
        try (java.io.FileOutputStream out = new java.io.FileOutputStream(f)) {
            out.write(data);
        }
    }

    // ---------------------------------------------------------------- 编码

    private void doEncode() {
        if (busy) return;
        if (stems.isEmpty()) { toast("先添加至少一条轨"); return; }
        for (Stem s : stems) if (s.readOnly) { toast("当前是已打开的 .cyl，不能再次编码；请先移除只读轨"); return; }

        final int n = stems.size();
        final String[] paths = new String[n];
        final String[] names = new String[n];
        final long[] starts = new long[n];
        final long[] lengths = new long[n];
        final float[] gains = new float[n];
        for (int i = 0; i < n; i++) {
            Stem s = stems.get(i);
            paths[i] = s.wav.getAbsolutePath();
            names[i] = s.name;
            starts[i] = s.start;
            lengths[i] = s.frames;
            gains[i] = s.mute ? 0f : s.gain;
        }

        File dir = new File(getExternalFilesDir(null), "cyl");
        //noinspection ResultOfMethodCallIgnored
        dir.mkdirs();
        final File out = new File(dir, "mix-" + System.currentTimeMillis() + ".cyl");

        long timeline = 0;
        for (Stem s : stems) timeline = Math.max(timeline, s.start + s.frames);
        setBusy(true, "编码中… " + n + " 轨 · " + (timeline / 48000.0) + " s");
        final long t0 = System.currentTimeMillis();
        encRunning = true;
        encT0 = t0;
        pbEncode.setProgress(0);
        pbEncode.setVisibility(View.VISIBLE);
        btnCancelEncode.setEnabled(true);
        btnCancelEncode.setVisibility(View.VISIBLE);
        progH.removeCallbacks(progTick);
        progH.postDelayed(progTick, 200);
        pool.execute(() -> {
            try {
                String[] tk = null, tv = null;
                if (inheritTags != null) {
                    java.util.ArrayList<String> ks = new java.util.ArrayList<>();
                    java.util.ArrayList<String> vs = new java.util.ArrayList<>();
                    for (String t : inheritTags) {
                        int eq = t.indexOf('=');
                        if (eq > 0) { ks.add(t.substring(0, eq)); vs.add(t.substring(eq + 1)); }
                    }
                    if (!ks.isEmpty()) { tk = ks.toArray(new String[0]); tv = vs.toArray(new String[0]); }
                }
                Object[] kv = CyrDspTag.mergeKV(tk, tv);
                tk = (String[]) kv[0];
                tv = (String[]) kv[1];
                CylCodec.encode(out.getAbsolutePath(), paths, names, starts, lengths,
                        SAMPLE_RATE, 16, 4096, profile, tk, tv, inheritLyrics, gains);
                long ms = System.currentTimeMillis() - t0;
                int[] info = new int[6];
                long h = CylCodec.nativeOpen(out.getAbsolutePath());
                CylCodec.nativeInfo(h, info);
                long frames = CylCodec.nativeFrames(h);
                CylCodec.nativeClose(h);

                double sec = frames / 48000.0;
                int cylCh = info[1] > 0 ? info[1] : 2;
                long srcBytes = frames * 2L * (long) cylCh * n;
                double kbps = out.length() * 8.0 / 1000.0 / Math.max(0.001, sec);
                double ratio = out.length() * 100.0 / Math.max(1, srcBytes);
                ui.post(() -> {
                    stopProg();
                    cylFile = out;
                    DspButton.setCylPath(out.getAbsolutePath());
                    tvStatus.setText(String.format(Locale.US,
                            "✔ 已编码 %s\n%d 轨 · %.2f s · %.2f MB → %.2f MB（压缩 %.1f%% ，约 %.0f kbps）\n耗时 %d ms（%.1f× 实时）\n路径：%s",
                            out.getName(), info[3], sec, srcBytes / 1048576.0, out.length() / 1048576.0,
                            ratio, kbps, ms, sec / Math.max(0.001, ms / 1000.0), out.getAbsolutePath()));
                    setBusy(false, null);
                    btnPlay.setEnabled(true);
                    btnExportStems.setEnabled(true);
                    btnVerifyCyl.setEnabled(true);
                    btnSaveAs.setVisibility(View.VISIBLE);
                    btnSaveAs.setEnabled(true);
                });
            } catch (Throwable t) {
                final String m = String.valueOf(t.getMessage());
                ui.post(() -> {
                    stopProg();
                    setBusy(false, m.contains("取消") ? "已取消编码（未生成文件）" : "编码失败：" + m);
                });
            }
        });
    }

    // ---------------------------------------------------------------- 播放

    private void onPlayToggle() {
        if (busy) return;
        if (hifi.state() == HiFiPlayer.PLAYING) { hifi.stop(); toast("已停止"); return; }
        playMix();
    }

    private void playMix() {
        if (cylFile == null) { toast("先编码或打开 .cyl"); return; }
        setBusy(true, "解码混音…");
        final File wav = new File(getCacheDir(), "cylpreview/mix.wav");
        //noinspection ResultOfMethodCallIgnored
        wav.getParentFile().mkdirs();
        final float[] gains = currentGains();
        final File curCyl = cylFile;
        pool.execute(() -> {
            long h = CylCodec.nativeOpen(curCyl.getAbsolutePath());
            String err = null;
            if (h == 0) err = "打开失败：" + CylCodec.lastError();
            else {
                int rc = CylCodec.nativeDecodeToWav(h, wav.getAbsolutePath(), gains, -1);
                if (rc != 0) err = "解码失败：" + CylCodec.lastError();
                CylCodec.nativeClose(h);
            }
            if (err == null) {
                CyrDspCfg dspCfg = CyrDspTag.loadForFile(curCyl);
                if (dspCfg == null) dspCfg = CyrDspTag.loadPrefs(StemEditorActivity.this);
                CyrDspTag.applyWav(wav, dspCfg);
            }
            final String e = err;
            ui.post(() -> {
                setBusy(false, null);
                if (e != null) { tvStatus.setText(e); return; }
                hifi.open(wav, "CYL 混音");
                tvStatus.setText("▶ 正在试听混音（" + gains.length + " 轨）");
            });
        });
    }

    /** 独奏试听某一条轨。 */
    private void playStem(int idx) {
        if (busy || idx < 0) return;
        if (cylFile == null) { toast("先编码后可试听单轨"); return; }
        setBusy(true, "解码第 " + (idx + 1) + " 轨…");
        final File wav = new File(getCacheDir(), "cylpreview/stem-" + idx + ".wav");
        pool.execute(() -> {
            long h = CylCodec.nativeOpen(cylFile.getAbsolutePath());
            String err = null;
            if (h == 0) err = "打开失败：" + CylCodec.lastError();
            else {
                int rc = CylCodec.nativeDecodeToWav(h, wav.getAbsolutePath(), null, idx);
                if (rc != 0) err = "解码失败：" + CylCodec.lastError();
                CylCodec.nativeClose(h);
            }
            final String e = err;
            ui.post(() -> {
                setBusy(false, null);
                if (e != null) { tvStatus.setText(e); return; }
                hifi.open(wav, stems.get(idx).name);
                tvStatus.setText("▶ 独奏：" + stems.get(idx).name);
            });
        });
    }

    private float[] currentGains() {
        float[] g = new float[stems.size()];
        for (int i = 0; i < stems.size(); i++) g[i] = stems.get(i).mute ? 0f : stems.get(i).gain;
        return g;
    }

    // ---------------------------------------------------------------- 导出

    private void doExport() {
        if (busy || cylFile == null) { toast("先编码或打开 .cyl"); return; }
        setBusy(true, "导出分轨…");
        File dir = new File(getExternalFilesDir(null), "cyl/stems");
        //noinspection ResultOfMethodCallIgnored
        dir.mkdirs();
        pool.execute(() -> {
            long h = CylCodec.nativeOpen(cylFile.getAbsolutePath());
            int[] info = new int[6];
            CylCodec.nativeInfo(h, info);
            StringBuilder sb = new StringBuilder("已导出：\n");
            int n = info[3];
            for (int i = 0; i < n; i++) {
                float[] one = new float[n];
                for (int k = 0; k < n; k++) one[k] = (k == i) ? 1f : 0f;
                File f = new File(dir, String.format(Locale.US, "stem%d.wav", i));
                int rc = CylCodec.nativeDecodeToWav(h, f.getAbsolutePath(), one, i);
                sb.append(rc == 0 ? "  ✔ " : "  ✘ ").append(f.getName())
                        .append("  ").append(f.length() / 1024).append(" KB\n");
            }
            File mix = new File(dir, "mix.wav");
            int rc = CylCodec.nativeDecodeToWav(h, mix.getAbsolutePath(), currentGains(), -1);
            sb.append(rc == 0 ? "  ✔ " : "  ✘ ").append(mix.getName()).append("\n");
            CylCodec.nativeClose(h);
            sb.append("目录：").append(dir.getAbsolutePath());
            final String text = sb.toString();
            ui.post(() -> { setBusy(false, null); tvStatus.setText(text); });
        });
    }

    // ---------------------------------------------------------------- 校验

    private void doVerify() {
        if (busy || cylFile == null) { toast("先编码或打开 .cyl"); return; }
        setBusy(true, "校验中…");
        final File f = cylFile;
        pool.execute(() -> {
            long t0 = System.currentTimeMillis();
            int rc = CylCodec.nativeVerify(f.getAbsolutePath());
            long ms = System.currentTimeMillis() - t0;
            final String msg = rc == 0
                    ? "✔ 校验通过（帧 CRC + PCM MD5），耗时 " + ms + " ms"
                    : "✘ 校验失败：" + CylCodec.lastError();
            ui.post(() -> { setBusy(false, null); tvStatus.setText(msg); });
        });
    }

    // ---------------------------------------------------------------- 杂项

    private void refreshEstimate() {
        if (stems.isEmpty()) {
            tvEstimate.setText("48 kHz · 16 bit · 4096 帧");
            return;
        }
        long timeline = 0;
        long raw = 0;
        for (Stem s : stems) {
            timeline = Math.max(timeline, s.start + s.frames);
            raw += s.frames * 2L * s.channels;
        }
        tvEstimate.setText(String.format(Locale.US,
                "%d 轨 · %.2f s · 原始 %.1f MB · 档位 p%d",
                stems.size(), timeline / 48000.0, raw / 1048576.0, profile));
    }

    private void stopProg() {
        encRunning = false;
        progH.removeCallbacks(progTick);
        pbEncode.setVisibility(View.GONE);
        pbEncode.setProgress(0);
        btnCancelEncode.setVisibility(View.GONE);
    }

    private static String fmtDur(long ms) {
        long s = Math.max(0, ms / 1000);
        return String.format(Locale.US, "%d:%02d", s / 60, s % 60);
    }

    private void setBusy(boolean b, String msg) {
        busy = b;
        btnAddStem.setEnabled(!b);
        btnEncodeCyl.setEnabled(!b);
        if (msg != null) tvStatus.setText(msg);
        btnPlay.setEnabled(!b && cylFile != null);
        btnExportStems.setEnabled(!b && cylFile != null);
        btnVerifyCyl.setEnabled(!b && cylFile != null);
    }

    private void toast(String s) {
        android.widget.Toast.makeText(this, s, android.widget.Toast.LENGTH_SHORT).show();
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density);
    }
}
