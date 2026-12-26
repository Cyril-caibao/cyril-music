package com.cyril.app;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.ContentValues;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;
import android.provider.OpenableColumns;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ArrayAdapter;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.Spinner;
import android.widget.TextView;
import android.widget.Toast;

import com.cyril.codec.AudioImport;
import com.cyril.codec.Codec;
import com.cyril.codec.CyrScanner;
import com.cyril.codec.HiFi;
import com.cyril.codec.NeuralCodec;
import com.cyril.codec.Gated;
import com.cyril.codec.NeuralContainer;
import com.cyril.codec.WavIo;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public class MainActivity extends Activity {

    private static final int REQ_AUDIO = 1001;
    private static final int REQ_CYR = 1002;
    private static final int REQ_SAVE_CYR = 1003;
    private static final int REQ_SAVE_WAV = 1004;
    private static final int REQ_TREE = 1005;
    private static final int REQ_ALL_FILES = 1006;
    private static final int REQ_READ = 1007;
    private static final int REQ_BG = 1008;

    private static final String PREFS = "cyr";
    private static final String KEY_TREE = "tree";
    private static final String KEY_BG = "bg";
    private static final String KEY_BLUR = "blur";

    private static final String[] Q_LABEL = {
            "感知门控 · 听得见的精确保留（唯一档）"};
    private static final String[] H_LABEL = {"AAC 320 kbps（推荐 · 接近原音）",
            "AAC 256 kbps（更小）",
            "AAC 192 kbps（更小）",
            "AAC 128 kbps（最小）",
            "直接封装（零损失 · 体积同源文件）"};
    private static final int[] H_BR = {320000, 256000, 192000, 128000, 0};

    private final ExecutorService pool = Executors.newSingleThreadExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());

    private ImageView bg;
    private RadioButton rbNeural, rbClassic;
    private Spinner spQuality;
    private Button btnPickAudio, btnPickCyr, btnNavPlay, btnNavCyl, btnNavCyr, btnScan, btnScanFolder, btnPlay, btnStop, btnSaveWav;
    private android.widget.TextView fabNote;
    private TextView tvStatus, tvScan, tvInfo, tvTitle, btnBg, btnStopScan, tvNow, tvTime;
    private ProgressBar progress, scanBar;
    private android.widget.SeekBar playBar;
    private RingView ring;
    private ListView list;

    private final StringBuilder log = new StringBuilder();
    private final List<CyrScanner.Item> items = new ArrayList<>();
    private final Set<String> keys = new HashSet<>();
    private CyrAdapter adapter;

    private NeuralCodec neural;
    private PcmCache cache;
    private CyPlayer player;
    private HiFiPlayer hifi;
    private boolean curHiFi;          // 当前打开的是高保真档

    private byte[] pendingBytes;
    private String pendingName;

    private Uri currentUri;
    private String currentName = "";

    private volatile boolean busy;      // 只锁编码
    private volatile boolean scanning;
    private volatile int scanGen;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        Window w = getWindow();
        w.setStatusBarColor(Color.TRANSPARENT);
        w.setNavigationBarColor(0x40000000);
        w.getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN);

        neural = new NeuralCodec(this);
        cache = new PcmCache(this);

        bg = findViewById(R.id.bg);
        rbNeural = findViewById(R.id.rbNeural);
        rbClassic = findViewById(R.id.rbClassic);
        spQuality = findViewById(R.id.spQuality);
        btnPickAudio = findViewById(R.id.btnPickAudio);
        btnPickCyr = findViewById(R.id.btnPickCyr);
        btnNavPlay = findViewById(R.id.btnNavPlay);
        btnNavCyl = findViewById(R.id.btnNavCyl);
        btnNavCyr = findViewById(R.id.btnNavCyr);
        fabNote = findViewById(R.id.fabNote);
        btnScan = findViewById(R.id.btnScan);
        btnScanFolder = findViewById(R.id.btnScanFolder);
        btnPlay = findViewById(R.id.btnPlay);
        btnStop = findViewById(R.id.btnStop);
        btnSaveWav = findViewById(R.id.btnSaveWav);
        btnBg = findViewById(R.id.btnBg);
        btnStopScan = findViewById(R.id.btnStopScan);
        progress = findViewById(R.id.progress);
        scanBar = findViewById(R.id.scanBar);
        playBar = findViewById(R.id.playBar);
        ring = findViewById(R.id.ring);
        tvStatus = findViewById(R.id.tvStatus);
        tvScan = findViewById(R.id.tvScan);
        tvInfo = findViewById(R.id.tvInfo);
        tvTitle = findViewById(R.id.tvTitle);
        tvNow = findViewById(R.id.tvNow);
        tvTime = findViewById(R.id.tvTime);
        list = findViewById(R.id.list);

        styleAll();
        applyInsets();

        setQualityAdapter(rbNeural.isChecked());
        spQuality.setBackground(Glass.pane(spQuality, 12, 12));

        adapter = new CyrAdapter();
        list.setAdapter(adapter);
        loadLocalCyr();      // 应用目录里已编码好的，启动就直接列出来
        list.setDivider(new ColorDrawable(Color.TRANSPARENT));
        list.setDividerHeight(dpi(5));
        list.setSelector(new ColorDrawable(Color.TRANSPARENT));
        list.setOnItemClickListener((parent, view, position, id) -> {
            CyrScanner.Item it = items.get(position);
            openCyr(it.uri, it.name);
        });

        rbNeural.setOnCheckedChangeListener((v, checked) -> {
            setQualityAdapter(checked);
            if (checked) {
                tvStatus.setText("神经档 24 kbps：语音清晰，音乐会有明显音染");
            } else {
                tvStatus.setText("高保真档：AAC 转码或原样封装，音质远好于神经档");
            }
        });

        player = new CyPlayer(this, neural, cache, new CyPlayer.Listener() {
            @Override
            public void onState(int st, String msg) {
                applyUiState(st, msg);
                if (st == CyPlayer.ENDED) autoNext();
            }

            @Override
            public void onProgress(long posMs, long totalMs) {
                if (totalMs <= 0) return;
                playBar.setProgress((int) Math.min(1000, posMs * 1000 / totalMs));
                tvTime.setText(fmt(posMs) + " / " + fmt(totalMs));
            }
        });

        player.setLevelSink(rms -> {
            RingView r = ring;
            if (r != null) r.post(() -> r.push(rms));
        });

        hifi = new HiFiPlayer(this, hifiDir(), new HiFiPlayer.Listener() {
            @Override
            public void onState(int st, String msg) {
                applyUiState(st, msg);
            }

            @Override
            public void onProgress(long posMs, long totalMs) {
                if (totalMs <= 0) return;
                playBar.setProgress((int) Math.min(1000, posMs * 1000 / totalMs));
                tvTime.setText(fmt(posMs) + " / " + fmt(totalMs));
            }
        });

        playBar.setOnSeekBarChangeListener(new android.widget.SeekBar.OnSeekBarChangeListener() {
            private boolean dragging;

            @Override
            public void onProgressChanged(android.widget.SeekBar sb, int p, boolean fromUser) {
                if (!fromUser) return;
                if (curHiFi) {
                    if (hifi.totalMs() > 0) {
                        tvTime.setText(fmt(p * hifi.totalMs() / 1000) + " / " + fmt(hifi.totalMs()));
                    }
                } else if (player.totalMs() > 0) {
                    tvTime.setText(fmt(p * player.totalMs() / 1000) + " / " + fmt(player.totalMs()));
                }
            }

            @Override
            public void onStartTrackingTouch(android.widget.SeekBar sb) {
                dragging = true;
            }

            @Override
            public void onStopTrackingTouch(android.widget.SeekBar sb) {
                dragging = false;
                long total = curHiFi ? hifi.totalMs() : player.totalMs();
                if (total <= 0) return;
                int ms = (int) (sb.getProgress() * total / 1000);
                if (curHiFi) hifi.seekToMs(ms);
                else player.seekToMs(ms);
            }
        });

        list.setOnItemLongClickListener((av, v, pos, id) -> {
            if (pos < 0 || pos >= items.size()) return false;
            final CyrScanner.Item it = items.get(pos);
            new AlertDialog.Builder(this)
                    .setTitle(it.name)
                    .setItems(new String[]{"导出 .cyr 到…", "导出 WAV…", "重命名", "删除", "取消"},
                            (dlg, which) -> {
                                if (which == 0) askSaveCyrOf(it);
                                else if (which == 1) askSaveWavOf(it);
                                else if (which == 2) renameItem(it);
                                else if (which == 3) deleteItem(it);
                            })
                    .show();
            return true;
        });

        btnPickAudio.setOnClickListener(v -> pickAudio());
        btnPickCyr.setOnClickListener(v -> pickCyr());
        btnNavCyl.setOnClickListener(v -> Nav.openDaw(this));
        btnNavCyl.setOnLongClickListener(v -> {
            startActivity(new Intent(this, StemEditorActivity.class));
            Toast.makeText(this, "轻量 CYL 编辑器", Toast.LENGTH_SHORT).show();
            return true;
        });
        btnNavCyr.setOnClickListener(v -> { /* 已在 CYR 界面 */ });
        btnNavPlay.setOnClickListener(v -> Nav.openPlayer(this));
        Nav.mark(Nav.CYR, btnNavPlay, btnNavCyl, btnNavCyr);

        // 三个界面同一个绿色音符按钮循环：播放 → 多轨 → CYR → 播放
        fabNote.setVisibility(android.view.View.VISIBLE);
        fabNote.bringToFront();
        fabNote.setOnClickListener(v -> Nav.choose(this, Nav.CYR));      // 一键在 播放/多轨/CYR 之间选
        fabNote.setOnLongClickListener(v -> { Nav.choose(this, Nav.CYR); return true; });
        btnScan.setOnClickListener(v -> requestStorageThenScan());
        btnScanFolder.setOnClickListener(v -> pickFolder());
        btnStopScan.setOnClickListener(v -> stopScan());
        btnBg.setOnClickListener(v -> showBgDialog());
        btnSaveWav.setOnClickListener(v -> askSaveWav());
        btnStop.setOnClickListener(v -> stopAll());
        btnPlay.setOnClickListener(v -> {
            if (curHiFi) {
                if (hifi.state() == HiFiPlayer.ENDED && hifi.current() != null) {
                    hifi.open(hifi.current(), currentName);
                } else {
                    hifi.toggle();
                }
                return;
            }
            if (player.state() == CyPlayer.ENDED && currentUri != null) {
                openCyr(currentUri, currentName);
            } else {
                player.toggle();
            }
        });

        appendLog("CyrilCodec v2.2.1 · CYR 感知门控 + CYL 无损多轨\n");
        tvStatus.setText("就绪");

        applyBackground();
        handleIntent(getIntent());
        ui.postDelayed(this::autoScan, 600);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        handleIntent(intent);
    }

    private void handleIntent(Intent it) {
        if (it == null || !Intent.ACTION_VIEW.equals(it.getAction()) || it.getData() == null) return;
        Uri u = it.getData();
        openCyr(u, displayName(u));
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        scanGen++;
        if (player != null) player.release();
        if (hifi != null) hifi.release();
        if (neural != null) neural.close();
        pool.shutdownNow();
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (player != null && player.state() == CyPlayer.PLAYING) player.pause();
        if (hifi != null && hifi.state() == HiFiPlayer.PLAYING) hifi.pause();
    }

    private File hifiDir() {
        File d = new File(getCacheDir(), "hifi");
        //noinspection ResultOfMethodCallIgnored
        d.mkdirs();
        return d;
    }

    /** 两个播放器共用同一套按钮状态。 */
    private void applyUiState(final int st, final String msg) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            ui.post(() -> applyUiState(st, msg));
            return;
        }
        if (ring != null) ring.setActive(st == CyPlayer.PLAYING || st == CyPlayer.BUFFERING);
        tvStatus.setText(msg);
        boolean has = st != CyPlayer.IDLE && st != CyPlayer.ERROR;
        btnPlay.setEnabled(has);
        btnStop.setEnabled(st == CyPlayer.BUFFERING || st == CyPlayer.PLAYING || st == CyPlayer.PAUSED);
        btnSaveWav.setEnabled(has);
        switch (st) {
            case CyPlayer.PLAYING:
                btnPlay.setText("⏸ 暂停");
                break;
            case CyPlayer.PAUSED:
                btnPlay.setText("▶ 继续");
                break;
            case CyPlayer.ENDED:
                btnPlay.setText("↻ 重放");
                playBar.setProgress(1000);
                if (curHiFi) {
                    appendLog("播放完毕 · 高保真\n");
                } else {
                    tvTime.setText(fmt(player.totalMs()) + " / " + fmt(player.totalMs()));
                    appendLog("播放完毕 · " + player.describe() + "\n");
                }
                break;
            case CyPlayer.BUFFERING:
                btnPlay.setText("… 载入");
                playBar.setProgress(0);
                break;
            case CyPlayer.ERROR:
                btnPlay.setText("▶ 播放");
                btnPlay.setEnabled(false);
                appendLog(msg + "\n");
                break;
            default:
                btnPlay.setText("▶ 播放");
                playBar.setProgress(0);
                break;
        }
    }

    private void stopAll() {
        if (player != null) player.stop();
        if (hifi != null) hifi.stop();
    }

    // ---------------- 玻璃样式 ----------------
    private void styleAll() {
        tvTitle.setShadowLayer(Glass.dp(this, 8), 0, Glass.dp(this, 2), 0x66000000);
        Glass.button(btnBg, 14, 12, 12, 7);

        // v2.0：tint 全部压到 6~11/255（约 2.4%~4.3% 白），边框层已删除
        Glass.card(findViewById(R.id.cardMode), 20, 9, 12);
        Glass.card(findViewById(R.id.cardActions), 20, 9, 7);
        Glass.card(findViewById(R.id.cardPlayer), 22, 11, 11);

        Glass.button(btnPickAudio, 14, 7, 13, 10);
        Glass.button(btnPickCyr, 14, 7, 13, 10);
        Glass.button(btnPlay, 15, 10, 12, 9);
        Glass.button(btnStop, 15, 7, 12, 9);
        Glass.button(btnSaveWav, 15, 7, 12, 9);
        Glass.button(btnScan, 12, 6, 10, 7);
        Glass.button(btnScanFolder, 12, 6, 10, 7);
        Glass.button(btnStopScan, 11, 14, 9, 3);

        tvInfo.setPadding(dpi(8), dpi(4), dpi(8), dpi(4));
        tvStatus.setPadding(dpi(8), dpi(3), dpi(8), dpi(3));
    }

    private void applyInsets() {
        final View content = findViewById(R.id.content);
        final int l = content.getPaddingLeft();
        final int r = content.getPaddingRight();
        final int t = content.getPaddingTop();
        final int b = content.getPaddingBottom();
        content.setOnApplyWindowInsetsListener((v, insets) -> {
            v.setPadding(l, t + insets.getSystemWindowInsetTop(),
                    r, b + insets.getSystemWindowInsetBottom());
            return insets;
        });
    }

    // ---------------- 背景 ----------------
    private void applyBackground() {
        SharedPreferences sp = getSharedPreferences(PREFS, MODE_PRIVATE);
        String s = sp.getString(KEY_BG, null);
        int blur = sp.getInt(KEY_BLUR, 1);

        int w = getResources().getDisplayMetrics().widthPixels;
        int h = getResources().getDisplayMetrics().heightPixels;
        int target = Math.min(1280, Math.max(w, h));

        Bitmap bmp = null;
        if (s != null) {
            try {
                bmp = Wallpaper.load(this, Uri.parse(s), target);
            } catch (Throwable ignored) {
                bmp = null;
            }
        }
        if (bmp == null) {
            bmp = Wallpaper.generated(Math.round(w * 0.6f), Math.round(h * 0.6f));
        }
        final Bitmap shown = Wallpaper.blur(bmp, blur);
        bg.setImageBitmap(shown);
        bg.setColorFilter(Wallpaper.vivid(1.70f, 1.06f));
        // 玻璃折射要按壁纸的屏幕映射采样，等布局完成再登记
        bg.post(() -> {
            Backdrop.set(bg, shown);
            View v = findViewById(R.id.content);
            if (v != null) v.invalidate();
        });
    }

    private int blurLevel() {
        return getSharedPreferences(PREFS, MODE_PRIVATE).getInt(KEY_BLUR, 1);
    }

    private void showBgDialog() {
        final Dialog d = new Dialog(this);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        int p = dpi(15);
        root.setPadding(p, p, p, dpi(11));
        root.setBackground(Glass.pane(root, 26, 34));

        TextView title = new TextView(this);
        title.setText("背景");
        title.setTextColor(0xFFFFFFFF);
        title.setTextSize(16);
        title.setTypeface(null, Typeface.BOLD);
        title.setPadding(dpi(4), 0, 0, dpi(4));
        root.addView(title);

        TextView tip = new TextView(this);
        tip.setText("玻璃会透出壁纸，模糊越强越像磨砂");
        tip.setTextColor(0x99FFFFFF);
        tip.setTextSize(10);
        tip.setPadding(dpi(4), 0, 0, dpi(4));
        root.addView(tip);

        root.addView(row("🖼  从相册选一张", v -> {
            d.dismiss();
            pickBackground();
        }));

        root.addView(row("✨  恢复默认渐变", v -> {
            d.dismiss();
            getSharedPreferences(PREFS, MODE_PRIVATE).edit().remove(KEY_BG).apply();
            applyBackground();
            toast("已恢复默认背景");
        }));

        root.addView(row("🧊  折射玻璃：" + (GlassShader.forceFallback ? "关（纯渐变兜底）"
                : (android.os.Build.VERSION.SDK_INT >= 33 ? "开（真折射）" : "系统不支持（<Android 13）")), v -> {
            if (GlassShader.forceFallback) {
                GlassShader.forceFallback = false;
            } else {
                GlassShader.forceFallback = true;
            }
            d.dismiss();
            toast(GlassShader.forceFallback ? "已切到兼容模式" : "折射已开启");
            recreate();
        }));

        final String[] names = {"不模糊", "轻微模糊", "中等模糊", "强模糊"};
        root.addView(row("🌀  模糊强度：" + names[Math.max(0, Math.min(3, blurLevel()))], v -> {
            int next = (blurLevel() + 1) % 4;
            getSharedPreferences(PREFS, MODE_PRIVATE).edit().putInt(KEY_BLUR, next).apply();
            applyBackground();
            d.dismiss();
            toast("模糊强度：" + names[next]);
        }));

        d.setContentView(root);
        d.show();
        Window dw = d.getWindow();
        if (dw != null) {
            dw.setBackgroundDrawable(new ColorDrawable(0));
            dw.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            WindowManager.LayoutParams lp = dw.getAttributes();
            lp.dimAmount = 0.42f;
            lp.width = (int) (getResources().getDisplayMetrics().widthPixels * 0.88f);
            lp.height = WindowManager.LayoutParams.WRAP_CONTENT;
            dw.setAttributes(lp);
        }
    }

    private View row(String text, View.OnClickListener click) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextColor(0xFFFFFFFF);
        t.setTextSize(14);
        t.setGravity(Gravity.CENTER_VERTICAL);
        Glass.button(t, 14, 28, 13, 11);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dpi(6);
        t.setLayoutParams(lp);
        t.setOnClickListener(click);
        return t;
    }

    private void pickBackground() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("image/*");
        i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        startActivityForResult(i, REQ_BG);
    }

    // ---------------- 扫描 ----------------
    private void autoScan() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            if (Environment.isExternalStorageManager()) {
                startFullScan();
                return;
            }
        } else if (checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED) {
            startFullScan();
            return;
        }
        String tree = getSharedPreferences(PREFS, MODE_PRIVATE).getString(KEY_TREE, null);
        if (tree != null) startTreeScan(Uri.parse(tree));
        else {
            startMediaStoreScan();
            tvScan.setText("只索引了系统媒体库 · 点「扫描 .cyr」扫全盘");
        }
    }

    private void requestStorageThenScan() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            if (Environment.isExternalStorageManager()) {
                startFullScan();
                return;
            }
            toast("给一次「所有文件访问」，以后全盘秒扫");
            try {
                startActivityForResult(new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                        Uri.parse("package:" + getPackageName())), REQ_ALL_FILES);
            } catch (Exception e) {
                startActivityForResult(new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION), REQ_ALL_FILES);
            }
        } else if (checkSelfPermission(Manifest.permission.READ_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED) {
            startFullScan();
        } else {
            requestPermissions(new String[]{Manifest.permission.READ_EXTERNAL_STORAGE}, REQ_READ);
        }
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == REQ_READ) {
            if (grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED) startFullScan();
            else toast("没给权限，改用「选文件夹」扫指定目录");
        }
    }

    private void startMediaStoreScan() {
        final int gen = ++scanGen;
        beginScanUi();
        worker(gen, false).start();
    }

    private void startFullScan() {
        final int gen = ++scanGen;
        beginScanUi();
        worker(gen, true).start();
    }

    private void startTreeScan(final Uri tree) {
        final int gen = ++scanGen;
        beginScanUi();
        Thread t = new Thread(() -> {
            try {
                tvScanPost("扫描所选文件夹…");
                CyrScanner.scanTree(this, tree, null,
                        it -> push(gen, it), () -> gen != scanGen);
            } catch (Throwable e) {
                tvScanPost("扫描出错：" + msg(e));
            } finally {
                endScan(gen);
            }
        }, "cyr-scan-tree");
        t.setPriority(Thread.MIN_PRIORITY);
        t.start();
    }

    private Thread worker(final int gen, final boolean disk) {
        Thread t = new Thread(() -> {
            long t0 = System.currentTimeMillis();
            try {
                for (CyrScanner.Item it : CyrScanner.scanMediaStore(this)) {
                    if (gen != scanGen) return;
                    push(gen, it);
                }
                tvScanPost(disk ? "继续遍历磁盘…" : "读系统媒体库…");
                if (disk) {
                    java.io.File root = CyrScanner.externalRoot();
                    if (root != null) {
                        CyrScanner.scanDirectory(root, 80000, null,
                                it -> push(gen, it), () -> gen != scanGen);
                    }
                }
            } catch (Throwable e) {
                tvScanPost("扫描出错：" + msg(e));
            } finally {
                endScan(gen);
            }
            tvScanPost("扫描完成 · " + ((System.currentTimeMillis() - t0) / 1000) + " s");
        }, "cyr-scan");
        t.setPriority(Thread.MIN_PRIORITY);
        return t;
    }

    private void beginScanUi() {
        scanning = true;
        ui.post(() -> {
            scanBar.setVisibility(View.VISIBLE);
            btnStopScan.setVisibility(View.VISIBLE);
            tvScan.setText("扫描中…不影响其他操作");
        });
    }

    private void endScan(int gen) {
        if (gen != scanGen) return;
        scanning = false;
        ui.post(() -> {
            scanBar.setVisibility(View.GONE);
            btnStopScan.setVisibility(View.GONE);
            sortAndRefresh();
            tvScan.setText(items.isEmpty()
                    ? "还没找到 .cyr · 点「扫描 .cyr」或「选文件夹」"
                    : items.size() + " 个 .cyr · 点一下就播");
        });
    }

    private void stopScan() {
        scanGen++;
        scanning = false;
        scanBar.setVisibility(View.GONE);
        btnStopScan.setVisibility(View.GONE);
        tvScan.setText("已停止 · 已找到 " + items.size() + " 个");
    }

    private void tvScanPost(String s) {
        ui.post(() -> tvScan.setText(s));
    }

    private void push(int gen, CyrScanner.Item it) {
        if (gen != scanGen) return;
        ui.post(() -> {
            if (gen != scanGen) return;
            String k = it.name + "|" + it.size;
            if (!keys.add(k)) return;
            items.add(it);
            scheduleRefresh();
        });
    }

    private boolean refreshScheduled;

    private void scheduleRefresh() {
        if (refreshScheduled) return;
        refreshScheduled = true;
        list.postDelayed(() -> {
            refreshScheduled = false;
            adapter.notifyDataSetChanged();
        }, 220);
    }

    private void sortAndRefresh() {
        Collections.sort(items, (a, b) -> Long.compare(b.modified, a.modified));
        adapter.notifyDataSetChanged();
    }

    private void pickFolder() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT_TREE);
        i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);
        startActivityForResult(i, REQ_TREE);
    }

    // ---------------- 选择文件 ----------------
    private void pickAudio() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        i.putExtra(Intent.EXTRA_MIME_TYPES, new String[]{"audio/*", "application/ogg", "application/octet-stream"});
        startActivityForResult(i, REQ_AUDIO);
    }

    private void pickCyr() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        startActivityForResult(i, REQ_CYR);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);

        if (requestCode == REQ_ALL_FILES) {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R && Environment.isExternalStorageManager()) startFullScan();
            else toast("没给权限，可以用「选文件夹」扫指定目录");
            return;
        }
        if (resultCode != RESULT_OK || data == null) return;

        if (requestCode == REQ_TREE && data.getData() != null) {
            Uri tree = data.getData();
            try {
                getContentResolver().takePersistableUriPermission(tree, Intent.FLAG_GRANT_READ_URI_PERMISSION);
            } catch (Exception ignored) {
            }
            getSharedPreferences(PREFS, MODE_PRIVATE).edit().putString(KEY_TREE, tree.toString()).apply();
            startTreeScan(tree);
            return;
        }
        if (requestCode == REQ_BG && data.getData() != null) {
            Uri u = data.getData();
            try {
                getContentResolver().takePersistableUriPermission(u, Intent.FLAG_GRANT_READ_URI_PERMISSION);
            } catch (Exception ignored) {
            }
            getSharedPreferences(PREFS, MODE_PRIVATE).edit().putString(KEY_BG, u.toString()).apply();
            applyBackground();
            toast("背景已换");
            return;
        }
        if (data.getData() == null) return;

        if (requestCode == REQ_AUDIO) {
            doEncode(data.getData());
        } else if (requestCode == REQ_CYR) {
            openCyr(data.getData(), displayName(data.getData()));
        } else if (requestCode == REQ_SAVE_CYR) {
            writeOut(data.getData(), pendingBytes, true);
        } else if (requestCode == REQ_SAVE_WAV) {
            exportWav(data.getData());
        }
    }

    // ---------------- 编码 ----------------
    /** 两个档位的下拉内容不一样：神经档挑 RVQ 级数，高保真档挑 AAC 码率。 */
    private void setQualityAdapter(boolean neuralMode) {
        ArrayAdapter<String> qa = new ArrayAdapter<>(this, android.R.layout.simple_spinner_item,
                neuralMode ? Q_LABEL : H_LABEL);
        qa.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        spQuality.setAdapter(qa);
        spQuality.setEnabled(!busy);
        spQuality.setAlpha(1f);
    }

    /** 从 "神经编码 3/18 窗" 这类文案里推算剩余时间。 */
    private void tvStatusEta(String m, long t0, String tailUnit) {
        String out = m;
        try {
            java.util.regex.Matcher mt =
                    java.util.regex.Pattern.compile("(\\d+)\\s*/\\s*(\\d+)").matcher(m);
            if (mt.find()) {
                int d = Integer.parseInt(mt.group(1)), n = Integer.parseInt(mt.group(2));
                if (d > 0 && n > d) {
                    double spent = (System.currentTimeMillis() - t0) / 1000.0;
                    out = m + String.format(Locale.US, "  剩余约 %.0f s", spent / d * (n - d));
                }
            }
        } catch (Throwable ignored) {
        }
        tvStatusPost(out);
    }

    private void doEncode(Uri uri) {
        if (busy) {
            toast("已有任务在跑，等它结束");
            return;
        }
        final String name = displayName(uri);
        final boolean useNeural = rbNeural.isChecked();
        final int rate = useNeural ? NeuralCodec.SR : 48000;

        setBusy(true, useNeural ? "读取音频…" : "高保真：读取音频…");
        pool.execute(() -> {
            try {
                long t0 = System.currentTimeMillis();
                if (!useNeural) {
                    final int br = H_BR[Math.max(0, Math.min(H_BR.length - 1, spQuality.getSelectedItemPosition()))];
                    HiFi.Result hr = HiFi.encode(this, uri, name, getCacheDir(), br, m -> tvStatusPost(m));
                    final String info = String.format(Locale.US,
                            "源 %s\n%s · 容器 .cyr（高保真）\n输出 %d 字节 · 用时 %.1f s\n",
                            hr.source, hr.mode, hr.cyr.length, (System.currentTimeMillis() - t0) / 1000.0);
                    finishEncode(hr.cyr, stripExt(name) + ".cyr", info);
                    return;
                }

                // 唯一档：感知门控。听得见的修正量逐采样精确保留，其余交给模型。
                final boolean wantStereo = false;          // 单档走单声道（立体声留给 .cyl）
                final boolean wantResidual = true;
                final int k = 32;

                AudioImport.Stereo st = AudioImport.decodeStereo(this, uri, NeuralCodec.SR, name);
                float[] L = st.left;
                int nSamples = L.length;

                neural.load(m -> tvStatusPost(m));
                float gain = NeuralCodec.gainFor(L);
                float[] scaledL = new float[nSamples];
                for (int i = 0; i < nSamples; i++) scaledL[i] = L[i] * gain;

                long tEnc = System.currentTimeMillis();
                int[][] codesL = neural.encode(scaledL, m -> tvStatusEta(m, tEnc, "窗"));
                int frames = codesL[0].length;
                int kk = Math.min(k, codesL.length);
                int[] flatL = new int[kk * frames];
                for (int c = 0; c < kk; c++) System.arraycopy(codesL[c], 0, flatL, c * frames, frames);

                tvStatusPost("计算可听修正量（神经解码一遍）…");
                long tDec = System.currentTimeMillis();
                float[] y = neural.decode(flatL, kk, frames, m -> tvStatusEta(m, tDec, "窗"));
                int m2 = Math.min(y.length, nSamples);
                float invG = 1f / Math.max(1e-6f, gain);

                int[] srcInt = new int[m2];
                int[] recInt = new int[m2];
                for (int i = 0; i < m2; i++) {
                    int xi = Math.round(L[i] * 32768f);
                    int yi = Math.round(y[i] * invG * 32768f);
                    if (xi > 32767) xi = 32767; else if (xi < -32768) xi = -32768;
                    if (yi > 32767) yi = 32767; else if (yi < -32768) yi = -32768;
                    srcInt[i] = xi;
                    recInt[i] = yi;
                }
                Gated.Encoded g = Gated.encode(srcInt, recInt);
                byte[] residual = g.data;
                float resGain = 1f;
                int resDelay = 0;
                int skipped = neural.lastSilentWindows();
                appendLog(String.format(Locale.US,
                        "感知门控：精确保留 %d/%d 采样（%.1f%%）· %.1f kbps\n",
                        g.kept, g.total, g.ratio() * 100,
                        g.data.length * 8.0 / Math.max(0.001, st.seconds()) / 1000)
                        + (skipped > 0
                        ? String.format(Locale.US, "静音探测：%d/%d 窗听不见，跳过模型\n", skipped, frames)
                        : ""));
                tvStatusPost("门控残差已生成");

                NeuralContainer.Header h = new NeuralContainer.Header();
                h.preset = 0;
                h.sampleRate = NeuralCodec.SR;
                h.channels = wantStereo ? 2 : 1;
                h.hop = NeuralCodec.HOP;
                h.codebooks = kk;
                h.codebookSize = NeuralCodec.BINS;
                h.frameCount = frames;
                h.pcmSamples = nSamples;
                h.modelId = NeuralContainer.MODEL_ENCODEC24K;
                h.gain = gain;
                h.resDelay = resDelay;
                h.gated = true;
                byte[] cyr = NeuralContainer.write(h, flatL, null, residual, resGain);

                double encSec = (System.currentTimeMillis() - tEnc) / 1000.0;
                String detail = String.format(Locale.US,
                        "源 %s · %.1f s · %d Hz\n"
                                + "EnCodec RVQ %d 级 · 感知门控（听得见的精确，听不清的交模型）· %.1f× 实时\n",
                        st.source, st.seconds(), st.sampleRate, kk,
                        st.seconds() / Math.max(0.01, encSec));

                double secs = st.seconds();
                final String info = detail + String.format(Locale.US,
                        "输出 %d 字节 · %.1f kbps · 压缩比 %.1f× · 用时 %.1f s\n",
                        cyr.length, cyr.length * 8.0 / Math.max(0.001, secs) / 1000,
                        (double) nSamples * 2 / cyr.length,
                        (System.currentTimeMillis() - t0) / 1000.0);

                finishEncode(cyr, stripExt(name) + ".cyr", info);
            } catch (Throwable e) {
                fail("编码失败：" + msg(e));
            }
        });
    }

    /** 编码收尾：两处落盘 + 进列表 + Toast，任何一步成功都不会“什么都没发生”。 */
    private void finishEncode(final byte[] cyr, final String fileName, final String info) {
        final String where = landFile(cyr, fileName);
        final File priv = new File(cyrDir(), fileName);
        pendingBytes = cyr;
        pendingName = fileName;
        if (priv.exists()) {
            currentUri = Uri.fromFile(priv);
            currentName = fileName;
        }
        ui.post(() -> {
            appendLog(info);
            appendLog("已落地：" + where + "\n");
            tvStatus.setText("编码完成 · " + where);
            setBusy(false, null);
            if (priv.exists()) refreshLocalList(priv, cyr.length);
            toast("已保存 → " + where);
        });
    }

    /**
     * 真正写文件：应用私有目录 + 系统 Download/CyrilCodec。
     * 私有目录保证列表里一定能播；Download 保证文件管理器里能看到。
     */
    private String landFile(byte[] bytes, String fileName) {
        StringBuilder where = new StringBuilder();

        try {
            File dir = cyrDir();
            if (!dir.exists()) dir.mkdirs();
            File f = new File(dir, fileName);
            try (FileOutputStream fo = new FileOutputStream(f)) {
                fo.write(bytes);
                fo.flush();
            }
            where.append(f.getAbsolutePath());
        } catch (Throwable e) {
            appendLog("写入应用目录失败：" + msg(e) + "\n");
        }

        try {
            if (Build.VERSION.SDK_INT >= 29) {
                ContentValues cv = new ContentValues();
                cv.put(MediaStore.MediaColumns.DISPLAY_NAME, fileName);
                cv.put(MediaStore.MediaColumns.MIME_TYPE, "application/octet-stream");
                cv.put(MediaStore.MediaColumns.RELATIVE_PATH,
                        Environment.DIRECTORY_DOWNLOADS + "/CyrilCodec");
                cv.put(MediaStore.MediaColumns.IS_PENDING, 1);
                Uri u = getContentResolver()
                        .insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cv);
                if (u != null) {
                    try (OutputStream os = getContentResolver().openOutputStream(u)) {
                        if (os != null) {
                            os.write(bytes);
                            os.flush();
                        }
                    }
                    cv.clear();
                    cv.put(MediaStore.MediaColumns.IS_PENDING, 0);
                    getContentResolver().update(u, cv, null, null);
                    if (where.length() > 0) where.append("\n");
                    where.append("Download/CyrilCodec/").append(fileName);
                }
            } else {
                File pub = new File(Environment.getExternalStoragePublicDirectory(
                        Environment.DIRECTORY_DOWNLOADS), "CyrilCodec");
                if (!pub.exists()) pub.mkdirs();
                File f = new File(pub, fileName);
                try (FileOutputStream fo = new FileOutputStream(f)) {
                    fo.write(bytes);
                    fo.flush();
                }
                if (where.length() > 0) where.append("\n");
                where.append(f.getAbsolutePath());
            }
        } catch (Throwable e) {
            appendLog("写入下载目录失败（不影响私有目录）：" + msg(e) + "\n");
        }

        return where.length() == 0 ? "（写入失败，请检查存储权限）" : where.toString();
    }

    /** 启动时把 files/cyr 里已落地的都列出来，不用等扫描。 */
    private void loadLocalCyr() {
        try {
            File dir = cyrDir();
            File[] fs = dir.listFiles();
            if (fs == null) return;
            java.util.Arrays.sort(fs, (a, b) -> Long.compare(b.lastModified(), a.lastModified()));
            for (File f : fs) {
                if (!f.isFile() || !f.getName().toLowerCase(java.util.Locale.US).endsWith(".cyr")) continue;
                boolean dup = false;
                for (int i = 0; i < items.size(); i++) {
                    if (f.getName().equals(items.get(i).name)) {
                        dup = true;
                        break;
                    }
                }
                if (!dup) items.add(new CyrScanner.Item(Uri.fromFile(f), f.getName(), f.length(), f.lastModified()));
            }
            if (adapter != null && !items.isEmpty()) adapter.notifyDataSetChanged();
        } catch (Throwable ignored) {
        }
    }

    /** 解一遍 AAC 残差，用互相关找出它相对原始残差的偏移。 */
    private int measureResidualDelay(short[] ref, byte[] aac) {
        File tmp = new File(getCacheDir(), "resprobe_" + System.nanoTime() + ".m4a");
        try {
            try (FileOutputStream fo = new FileOutputStream(tmp)) {
                fo.write(aac);
            }
            AudioImport.Result ar = AudioImport.decode(this, Uri.fromFile(tmp), NeuralCodec.SR, "resprobe.m4a");
            int lag = findLag(ref, ar.pcm, 4096, 4096);
            return lag;                            // -1 = 测不准，按 0 处理
        } catch (Throwable e) {
            return 0;
        } finally {
            //noinspection ResultOfMethodCallIgnored
            tmp.delete();
        }
    }

    /** 在 0..maxLag 里找使归一化相关最大的偏移。 */
    private static int findLag(short[] ref, float[] dec, int win, int maxLag) {
        if (ref == null || dec == null || dec.length < win + 8) return 0;
        int start = Math.max(0, ref.length / 3);
        if (start + win > ref.length) start = Math.max(0, ref.length - win);
        if (start + win > ref.length) return 0;
        double best = -1, second = 0;
        int bestLag = 0;
        for (int lag = 0; lag <= maxLag; lag++) {
            if (start + win + lag > dec.length) break;
            double dot = 0, e = 0;
            for (int i = 0; i < win; i += 2) {
                double a = ref[start + i];
                double b = dec[start + i + lag];
                dot += a * b;
                e += b * b;
            }
            if (e < 1e-9) continue;
            double sc = dot / Math.sqrt(e);
            if (sc > best) {
                second = best;
                best = sc;
                bestLag = lag;
            } else if (sc > second && Math.abs(lag - bestLag) > 64) {
                second = sc;
            }
        }
        if (best <= 0) return -1;
        // 峰值不够突出就当测不准，宁可不动（错移 512 采样会从 35 dB 掉到 7 dB）
        if (second > 0 && best < second * 1.10) return -1;
        return bestLag;
    }

    private File cyrDir() {
        return new File(getFilesDir(), "cyr");
    }

    /** 把刚生成的文件插到列表最前面，不用重新扫描。 */
    private void refreshLocalList(File f, long size) {
        if (f == null || !f.exists()) return;
        String name = f.getName();
        for (int i = 0; i < items.size(); i++) {
            if (name.equals(items.get(i).name)) {
                items.remove(i);
                break;
            }
        }
        items.add(0, new CyrScanner.Item(Uri.fromFile(f), name, size, f.lastModified()));
        if (adapter != null) adapter.notifyDataSetChanged();
        list.setSelection(0);
    }

    private final java.util.HashMap<String, String> metaCache = new java.util.HashMap<>();

    private void askSaveCyrOf(CyrScanner.Item it) {
        pool.execute(() -> {
            try (InputStream in = getContentResolver().openInputStream(it.uri)) {
                ByteArrayOutputStream bo = new ByteArrayOutputStream(1 << 20);
                byte[] buf = new byte[1 << 16];
                int n;
                while ((n = in.read(buf)) > 0) bo.write(buf, 0, n);
                pendingBytes = bo.toByteArray();
                pendingName = it.name.endsWith(".cyr") ? it.name : it.name + ".cyr";
                ui.post(this::askSaveCyr);
            } catch (Throwable e) {
                fail("导出失败：" + msg(e));
            }
        });
    }

    private void deleteItem(CyrScanner.Item it) {
        try {
            String sc = it.uri.getScheme();
            boolean ok;
            if ("file".equals(sc)) {
                File f = new File(it.uri.getPath());
                ok = f.delete();
            } else {
                ok = android.provider.DocumentsContract.deleteDocument(getContentResolver(), it.uri);
            }
            if (ok) {
                String k = it.uri + "|" + it.size;
                metaCache.remove(k);
                items.remove(it);
                if (adapter != null) adapter.notifyDataSetChanged();
                appendLog("已删除 " + it.name + "\n");
            } else {
                toast("删除失败（系统不允许）");
            }
        } catch (Throwable e) {
            toast("删除失败：" + msg(e));
        }
    }

    private void renameItem(CyrScanner.Item it) {
        if (!"file".equals(it.uri.getScheme())) {
            toast("只有应用目录里的文件能改名");
            return;
        }
        final File src = new File(it.uri.getPath());
        EditText ed = new EditText(this);
        ed.setText(src.getName());
        ed.setSelection(ed.getText().length());
        new AlertDialog.Builder(this)
                .setTitle("重命名")
                .setView(ed)
                .setPositiveButton("确定", (d, w) -> {
                    String nn = ed.getText().toString().trim();
                    if (nn.isEmpty()) return;
                    if (!nn.endsWith(".cyr")) nn = nn + ".cyr";
                    File dst = new File(src.getParentFile(), nn);
                    if (src.renameTo(dst)) {
                        items.remove(it);
                        metaCache.clear();
                        refreshLocalList(dst, dst.length());
                    } else {
                        toast("改名失败");
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void askSaveWavOf(CyrScanner.Item it) {
        openCyr(it.uri, it.name);
        ui.postDelayed(this::askSaveWav, 600);
    }

    /** 列表副标题：时长 · 码率 · 档位 · 体积。只读 48 字节头，不整文件解析。 */
    private String metaFor(CyrScanner.Item it) {
        String ck = it.uri + "|" + it.size;
        String got = metaCache.get(ck);
        if (got != null) return got;
        String res = CyrScanner.human(it.size) + "   解析中…";
        try (InputStream in = getContentResolver().openInputStream(it.uri)) {
            byte[] hd = new byte[48];
            int n = 0;
            while (n < 48) {
                int r = in.read(hd, n, 48 - n);
                if (r <= 0) break;
                n += r;
            }
            if (n == 48) {
                java.nio.ByteBuffer b = java.nio.ByteBuffer.wrap(hd).order(java.nio.ByteOrder.LITTLE_ENDIAN);
                b.position(4);
                b.getShort();                                  // version
                int flags = b.getShort() & 0xFFFF;
                int preset = b.getShort() & 0xFFFF;
                int sr = b.getInt();
                int ch = b.getShort() & 0xFFFF;
                b.getShort();                                  // hop
                int nq = b.getShort() & 0xFFFF;
                b.getShort();                                  // codebookSize
                int frames = b.getInt();
                int pcm = b.getInt();
                int payload = b.getInt();
                double sec = sr > 0 ? pcm / (double) sr : 0;
                double kbps = sec > 0 ? payload * 8 / sec / 1000.0 : 0;
                String tier = (flags & 2) != 0 ? "高保真"
                        : (flags & 4) != 0 ? "神经+" + (preset == 0 ? "细节" : "残差")
                        : "神经 " + nq + " 级";
                res = String.format(Locale.US, "%s · %.1f kbps · %s%s · %s",
                        fmt((long) (sec * 1000)), kbps, tier, ch == 2 ? " 立体声" : "",
                        CyrScanner.human(it.size));
            }
        } catch (Throwable ignored) {
        }
        metaCache.put(ck, res);
        return res;
    }

    // ---------------- 播放 ----------------
    private volatile int openGen;

    private void openCyr(Uri uri, String name) {
        final int myOpen = ++openGen;
        if (busy) {
            toast("正在编码，等它完成再播");
            return;
        }
        currentUri = uri;
        currentName = name;
        tvNow.setText(stripExt(name));
        tvTime.setText("00:00 / 00:00");
        playBar.setProgress(0);

        final boolean hifiFile = HiFi.isHiFi(this, uri);
        curHiFi = hifiFile;
        if (hifiFile) {
            player.stop();
            tvStatus.setText("高保真档：抽取音轨…");
            pool.execute(() -> {
                try {
                    File f = HiFi.extract(this, uri, hifiDir());
                    ui.post(() -> {
                        if (myOpen != openGen) return;      // 已经切到别的歌了
                        tvStatus.setText("高保真 · " + humanKb(f.length()));
                        hifi.open(f, name);
                    });
                } catch (Throwable e) {
                    fail("打开高保真 .cyr 失败：" + msg(e));
                }
            });
        } else {
            hifi.stop();
            if (neural.isLoaded()) {
                player.open(uri, name);
            } else {
                // 冷启动直接点神经档文件时，模型还没解压/加载，先加载再播
                tvStatus.setText("正在加载神经模型（首次约几秒）…");
                pool.execute(() -> {
                    try {
                        neural.load(m -> tvStatusPost(m));
                        ui.post(() -> {
                            if (myOpen != openGen) return;
                            player.open(uri, name);
                        });
                    } catch (Throwable e) {
                        fail("模型加载失败：" + msg(e));
                    }
                });
            }
        }
    }

    private String humanKb(long bytes) {
        if (bytes >= 1 << 20) return String.format(Locale.US, "%.1f MB", bytes / 1048576.0);
        return String.format(Locale.US, "%.0f KB", bytes / 1024.0);
    }

    // ---------------- 保存 ----------------
    /** 播完自动下一首（按列表顺序，到底就停）。 */
    private void autoNext() {
        if (items.isEmpty() || currentName == null) return;
        int idx = -1;
        for (int i = 0; i < items.size(); i++) {
            if (currentName.equals(items.get(i).name)) {
                idx = i;
                break;
            }
        }
        if (idx < 0 || idx + 1 >= items.size()) return;
        final CyrScanner.Item next = items.get(idx + 1);
        ui.postDelayed(() -> {
            appendLog("自动续播：" + next.name + "\n");
            openCyr(next.uri, next.name);
        }, 350);
    }

    private void askSaveCyr() {
        Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("application/octet-stream");
        i.putExtra(Intent.EXTRA_TITLE, pendingName);
        startActivityForResult(i, REQ_SAVE_CYR);
    }

    private void askSaveWav() {
        if (curHiFi) {
            if (hifi.current() == null) {
                toast("先播一首 .cyr");
                return;
            }
            Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType("audio/wav");
            i.putExtra(Intent.EXTRA_TITLE, stripExt(currentName) + "_hifi.wav");
            startActivityForResult(i, REQ_SAVE_WAV);
            return;
        }
        if (player.key() == null && player.codes() == null) {
            toast("先播一首 .cyr");
            return;
        }
        Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("audio/wav");
        String base = player.title().isEmpty() ? "cyrilcodec" : stripExt(player.title());
        i.putExtra(Intent.EXTRA_TITLE, base + "_decoded.wav");
        startActivityForResult(i, REQ_SAVE_WAV);
    }

    private void writeOut(final Uri uri, final byte[] bytes, final boolean isCyr) {
        if (bytes == null) return;
        final String nm = displayName(uri);
        pool.execute(() -> {
            try (OutputStream os = getContentResolver().openOutputStream(uri)) {
                if (os == null) throw new IllegalStateException("打不开输出流");
                os.write(bytes);
                os.flush();
                ui.post(() -> {
                    appendLog("已保存 " + (isCyr ? ".cyr" : ".wav") + " · " + CyrScanner.human(bytes.length) + "\n");
                    if (isCyr) {
                        String k = nm + "|" + bytes.length;
                        if (keys.add(k)) items.add(0, new CyrScanner.Item(uri, nm, bytes.length, System.currentTimeMillis()));
                        adapter.notifyDataSetChanged();
                        tvStatus.setText("已保存 · 点列表第一项就能播");
                    } else {
                        tvStatus.setText("WAV 已保存");
                    }
                });
            } catch (Exception e) {
                fail("保存失败：" + msg(e));
            }
        });
    }

    /** 导出 WAV：优先用磁盘缓存（瞬时），没有缓存才整首解码。 */
    private void exportWav(final Uri out) {
        if (curHiFi) {
            final File src = hifi.current();
            if (src == null) {
                toast("先播一首 .cyr");
                return;
            }
            tvStatus.setText("导出 WAV…");
            pool.execute(() -> {
                try {
                    AudioImport.Result au = AudioImport.decode(this, Uri.fromFile(src), 48000, src.getName());
                    short[] pcm = toShort(au.pcm);
                    byte[] wav = WavIo.write(pcm, au.sampleRate, 1);
                    try (OutputStream os = getContentResolver().openOutputStream(out)) {
                        if (os == null) throw new IllegalStateException("打不开输出流");
                        os.write(wav);
                    }
                    ui.post(() -> tvStatus.setText("WAV 已导出 · " + humanKb(wav.length)));
                } catch (Throwable e) {
                    fail("导出失败：" + msg(e));
                }
            });
            return;
        }
        final String key = player.key();
        final int[] codes = player.codes();
        final int k = player.codebooks();
        final int rate = player.sampleRate();
        if (key == null && codes == null) {
            toast("先播一首 .cyr");
            return;
        }
        tvStatus.setText("导出 WAV…");
        pool.execute(() -> {
            try {
                short[] pcm = key != null && cache.has(key) ? cache.readAll(key) : null;
                if (pcm == null) {
                    if (codes == null) throw new IllegalStateException("没有可导出的数据");
                    if (player.state() == CyPlayer.PLAYING || player.state() == CyPlayer.BUFFERING
                            || player.state() == CyPlayer.PAUSED) {
                        ui.post(() -> toast("先把这首播完一遍（会自动缓存），再导出"));
                        return;
                    }
                    neural.load(m -> tvStatusPost(m));
                    float[] f = neural.decode(codes, k, player.frames(), m -> tvStatusPost(m));
                    float inv = 1f / Math.max(1e-6f, player.gain());
                    // 细节层要一起加回去，否则导出的 WAV 会比播放时糊一大截
                    int[] gres = player.gatedResidual();
                    if (gres != null) {
                        int n = f.length;
                        if (gres.length < n) n = gres.length;
                        long ts0 = player.totalSamples();
                        if (ts0 > 0 && ts0 < n) n = (int) ts0;
                        pcm = new short[n];
                        for (int i = 0; i < n; i++) {
                            int yv = Math.round(f[i] * inv * 32768f);
                            int v = yv + gres[i];
                            if (v > 32767) v = 32767;
                            else if (v < -32768) v = -32768;
                            pcm[i] = (short) v;
                        }
                    }
                    if (pcm == null) {
                    float[] rp = player.residualPcm();
                    if (rp != null) {
                        float rg = player.residualGain() == 0 ? 1f : player.residualGain();
                        int lim = Math.min(f.length, rp.length);
                        for (int i = 0; i < lim; i++) f[i] += rp[i] / rg;
                    }
                    int rch = player.channels();
                    int[] right = player.codesRight();
                    if (rch == 2 && right != null) {
                        float[] fr = neural.decode(right, k, player.frames(), null);
                        int m2 = Math.min(f.length, fr.length);
                        pcm = new short[m2 * 2];
                        for (int i = 0; i < m2; i++) {
                            pcm[i * 2] = (short) Math.round(Math.max(-1f, Math.min(1f, f[i] * inv)) * 32767f);
                            pcm[i * 2 + 1] = (short) Math.round(Math.max(-1f, Math.min(1f, fr[i] * inv)) * 32767f);
                        }
                    } else {
                        int n = f.length;
                        long ts = player.totalSamples();
                        if (ts > 0 && ts < n) n = (int) ts;      // 截掉窗口尾巴
                        pcm = new short[n];
                        for (int i = 0; i < n; i++) {
                            float v = Math.max(-1f, Math.min(1f, f[i] * inv));
                            pcm[i] = (short) Math.round(v * 32767f);
                        }
                    }
                    }
                }
                byte[] wav = WavIo.write(pcm, rate, player.channels());
                final int n = pcm.length;
                try (OutputStream os = getContentResolver().openOutputStream(out)) {
                    if (os == null) throw new IllegalStateException("打不开输出流");
                    os.write(wav);
                    os.flush();
                }
                ui.post(() -> {
                    appendLog("WAV 已导出 · " + CyrScanner.human(wav.length) + " · " + n + " 采样\n");
                    tvStatus.setText("WAV 已导出");
                });
            } catch (Throwable e) {
                fail("导出失败：" + msg(e));
            }
        });
    }

    // ---------------- 状态 ----------------
    private void setBusy(boolean b, String msg) {
        busy = b;
        if (b && player != null) player.stop();   // 编码时停播，避免两路推理抢内存
        progress.setVisibility(b ? View.VISIBLE : View.INVISIBLE);
        if (b) progress.setProgress(0);
        btnPickAudio.setEnabled(!b);
        btnPickCyr.setEnabled(!b);
        rbNeural.setEnabled(!b);
        rbClassic.setEnabled(!b);
        spQuality.setEnabled(!b);
        if (msg != null) tvStatus.setText(msg);
    }

    private void fail(final String m) {
        ui.post(() -> {
            tvStatus.setText(m);
            appendLog(m + "\n");
            setBusy(false, null);
            Toast.makeText(this, m, Toast.LENGTH_LONG).show();   // 失败也必须有反馈
        });
    }

    private void tvStatusPost(String s) {
        ui.post(() -> tvStatus.setText(s));
    }

    private void progressPost(int v) {
        ui.post(() -> progress.setProgress(v));
    }

    private void toast(String s) {
        ui.post(() -> Toast.makeText(this, s, Toast.LENGTH_LONG).show());
    }

    private static String msg(Throwable e) {
        String m = e.getMessage();
        return m == null ? e.getClass().getSimpleName() : m;
    }

    private static String fmt(long ms) {
        long s = Math.max(0, ms) / 1000;
        return String.format(Locale.US, "%02d:%02d", s / 60, s % 60);
    }

    /** 日志可能从编码线程写，必须切回主线程，否则会抛
     *  "Only the original thread that created a view hierarchy can touch its views"。 */
    private void appendLog(final String s) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            appendLogOnUi(s);
        } else {
            ui.post(() -> appendLogOnUi(s));
        }
    }

    private void appendLogOnUi(String s) {
        log.append(s);
        if (log.length() > 2000) log.delete(0, log.length() - 2000);
        tvInfo.setText(log.toString());
    }

    private static short[] toShort(float[] f) {
        short[] s = new short[f.length];
        for (int i = 0; i < f.length; i++) {
            float v = Math.max(-1f, Math.min(1f, f[i]));
            s[i] = (short) Math.round(v * 32767f);
        }
        return s;
    }

    private int dpi(float dp) {
        return Math.round(Glass.dp(this, dp));
    }

    private String displayName(Uri uri) {
        try (Cursor c = getContentResolver().query(uri, null, null, null, null)) {
            if (c != null && c.moveToFirst()) {
                int idx = c.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                if (idx >= 0) {
                    String n = c.getString(idx);
                    if (n != null && !n.isEmpty()) return n;
                }
            }
        } catch (Exception ignored) {
        }
        String p = uri.getLastPathSegment();
        return p == null ? "audio" : p;
    }

    private static String stripExt(String n) {
        int i = n.lastIndexOf('.');
        return i > 0 ? n.substring(0, i) : n;
    }

    private final class CyrAdapter extends BaseAdapter {
        @Override
        public int getCount() {
            return items.size();
        }

        @Override
        public Object getItem(int position) {
            return items.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            View v = convertView;
            if (v == null) v = getLayoutInflater().inflate(R.layout.item_cyr, parent, false);
            CyrScanner.Item it = items.get(position);

            ((TextView) v.findViewById(R.id.itemTitle)).setText(it.name);
            ((TextView) v.findViewById(R.id.itemSub)).setText(metaFor(it));

            v.setBackground(Glass.pane(v, 13, 26));
            Glass.touch(v);
            return v;
        }
    }
}
