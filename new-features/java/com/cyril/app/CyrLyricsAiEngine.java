package com.cyril.app;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.MediaStore;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.Semaphore;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * 4.0.74：离线歌词识别后台引擎。
 * 模型下载完成后自动遍历全部歌曲，按「歌名+歌手」去重（重复文件共用同一份私有 LRC），
 * 用系统解码器转 16k 单声道 PCM → Whisper ONNX → 带时间戳歌词，仅写入私有目录。
 */
public final class CyrLyricsAiEngine {
    public static final String PREFS = "cyr_ai_lyrics_engine";
    private static final String K_DONE_STAMP = "done_stamp";
    private static final String K_SUMMARY = "last_summary";
    private static final int MAX_DECODE_SECONDS = 480;
    /** 4.0.83：曲库枚举结果持久化缓存（路径/歌名/歌手/时长），重扫时秒读，不再整盘遍历 */
    private static final String TRACK_CACHE = "tracks_v1.tsv";

    public static final String STATE_IDLE = "idle";
    public static final String STATE_SCANNING = "scanning";
    public static final String STATE_DONE = "done";
    public static final String STATE_ERROR = "error";
    public static final String STATE_NO_MODEL = "no_model";

    public static volatile String state = STATE_IDLE;
    public static volatile boolean running = false;
    public static volatile int total = 0;
    public static volatile int done = 0;
    public static volatile int okCount = 0;
    public static volatile int noneCount = 0;
    public static volatile int failCount = 0;
    /** 4.0.78：仅下载单一语言模型时，按歌名语言过滤后跳过的其他语言歌曲数 */
    public static volatile int skippedOtherLang = 0;
    public static volatile String currentTitle = "";
    public static volatile String lastError = "";
    public static volatile String lastSummary = "";
    /** 4.0.84：播放页请求优先解析的歌曲路径（单曲请求时仅解析这一首，不写全量完成标记） */
    public static volatile String priorityPath = "";
    private static volatile boolean singleSongMode = false;
    private static volatile String singleSongTitle = "";
    private static long lastPriorityAtMs = 0L;
    private static String lastPriorityPath = "";
    /** 4.0.81：按物理内存自适应多线程；同屏最多同时推理的 30 秒窗口数由 maxInferWindows 硬限制，防止 OOM */
    public static volatile int songsAtOnce = 2;
    public static volatile int perSongThreads = 3;
    public static volatile int workers = 3;
    public static volatile int maxInferWindows = 3;
    /** 4.0.82：模型并行加载阶段（1/3→3/3），设置页在 total=0 时也显示确定进度条和阶段文案 */
    public static volatile boolean loadingModel = false;
    public static volatile String loadStage = "";
    public static volatile int loadDone = 0;
    public static volatile int loadTotal = 3;
    /** 4.0.82：扫描/重扫之间复用已加载的 ONNX 引擎，避免点「重新解析」又从头加载模型 */
    private static CyrWhisperEngine cachedEngine = null;
    private static final long ENGINE_IDLE_CLOSE_MS = 180000L;
    /** 4.0.76：每首歌一条独立进度；按队列顺序排列，设置页逐曲渲染进度条 */
    public static volatile Job[] jobs = new Job[0];
    private static volatile long lastUiMs = 0L;
    private static final Object LOCK = new Object();
    private static Thread worker;
    /** 4.0.80：协作式取消当前扫描 + 结束后是否自动重新开始（重新解析全部歌曲按钮可在解析中响应）。 */
    private static volatile boolean cancelRequested = false;
    public static volatile boolean restartScanRequested = false;
    private static volatile int restartForceMode = 0;
    private static volatile boolean oomStopped = false;
    /** 4.0.85：当前正在执行的那一轮扫描是否为单曲优先模式（后台暂停后回到前台据此恢复同一首）。 */
    private static volatile String activeSinglePath = "";
    private static volatile String activeSingleTitle = "";
    private static volatile int activeForceMode = 0;
    /** 4.0.85：App 前后台生命周期监听——退到后台自动暂停解析并释放 ONNX 引擎内存，回到前台自动继续。 */
    private static volatile boolean lifecycleHooked = false;
    private static volatile int startedActivityCount = 0;
    private static volatile boolean appInBackground = false;
    private static volatile boolean pausedByBackground = false;
    private static volatile boolean resumeSingle = false;
    private static volatile String resumeSinglePath = "";
    private static volatile String resumeSingleTitle = "";
    private static volatile int resumeForceMode = 0;
    private static final long BG_PAUSE_DELAY_MS = 800L;
    private static final Runnable BG_PAUSE_RUNNABLE = new Runnable() {
        @Override public void run() {
            if (startedActivityCount > 0) return;
            onAppBackground();
        }
    };
    public static final int FORCE_NONE = 0;
    public static final int FORCE_UPGRADE = 1; // 只重做旧模型/旧索引恢复的条目，已完成当前版本的不重复
    public static final int FORCE_ALL = 2;     // 用户手动「重新解析全部歌曲」，所有无 sidecar 歌曲都重跑

    /** 单首歌的解析状态（waiting → decode → transcribe → save → done/empty/fail）。 */
    public static final class Job {
        public static final int WAIT = 0;
        public static final int DECODE = 1;
        public static final int TRANSCRIBE = 2;
        public static final int SAVE = 3;
        public static final int DONE = 4;
        public static final int EMPTY = 5;
        public static final int FAIL = 6;
        public final int index;
        public final String title;
        public final String path;
        public volatile int state = WAIT;
        public volatile int progress = 0;
        public volatile String error = "";

        public Job(int index, String title, String path) {
            this.index = index;
            this.title = title == null ? "" : title;
            this.path = path == null ? "" : path;
        }
    }

    private CyrLyricsAiEngine() { }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static String modelStamp(Context c) {
        boolean ready = CyrWhisperModel.hasAnyReady(c);
        if (!ready) return "";
        // 4.0.80：唯一共享 Whisper small 模型；4.0.79 升级会清空旧索引，这一版不再清空，改为保留旧歌词并逐曲覆盖
        return "zh/small;en/small;|engine4.0.81";
    }

    /** 4.0.82：取出已加载的引擎（复用），没有则返回 null。 */
    private static CyrWhisperEngine takeCachedEngine() {
        synchronized (LOCK) {
            CyrWhisperEngine e = cachedEngine;
            cachedEngine = null;
            return e;
        }
    }

    /** 4.0.82：把引擎放回缓存；scheduleClose=true 时 3 分钟后自动释放内存。 */
    private static void stashCachedEngine(final CyrWhisperEngine e, boolean scheduleClose) {
        if (e == null) return;
        synchronized (LOCK) {
            if (cachedEngine != null && cachedEngine != e) {
                try { cachedEngine.close(); } catch (Throwable ignored) { }
            }
            cachedEngine = e;
        }
        if (scheduleClose) {
            Thread t = new Thread(new Runnable() {
                @Override public void run() {
                    try { Thread.sleep(ENGINE_IDLE_CLOSE_MS); } catch (InterruptedException ignored) { return; }
                    synchronized (LOCK) {
                        if (cachedEngine == e && !running) {
                            cachedEngine = null;
                            try { e.close(); } catch (Throwable ignored) { }
                        }
                    }
                }
            }, "cyr-whisper-idle-close");
            t.setDaemon(true);
            t.start();
        }
    }

    /** 4.0.82：模型变更/清理时释放缓存的引擎。 */
    public static void closeCachedEngine() {
        synchronized (LOCK) {
            if (cachedEngine != null) {
                try { cachedEngine.close(); } catch (Throwable ignored) { }
                cachedEngine = null;
            }
        }
    }

    // ===== 4.0.85：前后台生命周期（后台暂停 AI 解析并释放模型内存，回前台自动继续） =====

    private static synchronized void ensureLifecycle(Context ctx) {
        if (lifecycleHooked || ctx == null) return;
        try {
            Context app = ctx.getApplicationContext();
            if (!(app instanceof Application)) return;
            ((Application) app).registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override public void onActivityCreated(Activity activity, Bundle savedInstanceState) { }
                @Override public void onActivityStarted(Activity activity) {
                    startedActivityCount = startedActivityCount + 1;
                    try { new Handler(Looper.getMainLooper()).removeCallbacks(BG_PAUSE_RUNNABLE); } catch (Throwable ignored) { }
                    appInBackground = false;
                    onAppForeground(activity);
                }
                @Override public void onActivityResumed(Activity activity) { }
                @Override public void onActivityPaused(Activity activity) { }
                @Override public void onActivityStopped(Activity activity) {
                    int n = startedActivityCount - 1;
                    if (n < 0) n = 0;
                    startedActivityCount = n;
                    if (n == 0) {
                        try {
                            Handler h = new Handler(Looper.getMainLooper());
                            h.removeCallbacks(BG_PAUSE_RUNNABLE);
                            h.postDelayed(BG_PAUSE_RUNNABLE, BG_PAUSE_DELAY_MS);
                        } catch (Throwable t) {
                            onAppBackground();
                        }
                    }
                }
                @Override public void onActivitySaveInstanceState(Activity activity, Bundle outState) { }
                @Override public void onActivityDestroyed(Activity activity) { }
            });
            lifecycleHooked = true;
        } catch (Throwable ignored) { }
    }

    /** 4.0.85：App 退到后台（所有 Activity 都 onStop）：协作取消当前扫描并释放缓存引擎，避免后台占内存/OOM。 */
    private static void onAppBackground() {
        if (appInBackground) return;
        appInBackground = true;
        boolean active = running || loadingModel;
        if (active) {
            boolean single = activeSinglePath != null && activeSinglePath.length() > 0;
            pausedByBackground = true;
            resumeSingle = single;
            resumeSinglePath = single ? activeSinglePath : "";
            resumeSingleTitle = single ? activeSingleTitle : "";
            int am = activeForceMode;
            resumeForceMode = single ? FORCE_NONE
                    : ((am == FORCE_ALL || am == FORCE_UPGRADE) ? FORCE_UPGRADE : FORCE_NONE);
            cancelRequested = true;
            restartScanRequested = false;
            lastSummary = "已切到后台：已暂停歌词解析并释放模型内存，回到 App 后自动继续";
        }
        // 缓存里的空闲引擎立刻关闭（正在探测的引擎由扫描线程退出时在 finally 中关闭，避免并发推理中强关）
        closeCachedEngine();
        try { System.gc(); } catch (Throwable ignored) { }
    }

    /** 4.0.85：App 回到前台：如果刚才是因为切后台被暂停的扫描，自动接着解析（已完成歌曲跳过，不重复识别）。 */
    private static void onAppForeground(Activity activity) {
        if (!appInBackground && !pausedByBackground) return;
        appInBackground = false;
        if (!pausedByBackground) return;
        pausedByBackground = false;
        Context ctx = null;
        try { ctx = activity == null ? null : activity.getApplicationContext(); } catch (Throwable ignored) { }
        if (ctx == null) {
            try { ctx = AppCtxProvider.app(); } catch (Throwable ignored) { }
        }
        if (ctx == null) {
            try { ctx = CyrActivityRef.context(); } catch (Throwable ignored) { }
        }
        if (ctx == null) {
            pausedByBackground = true;
            appInBackground = true;
            return;
        }
        resumePausedScan(ctx);
    }

    private static void resumePausedScan(Context ctx) {
        final Context c = ctx.getApplicationContext();
        synchronized (LOCK) {
            String stamp = modelStamp(c);
            if (stamp.length() == 0) {
                running = false;
                state = STATE_NO_MODEL;
                lastSummary = "尚未下载离线歌词识别模型";
                activeSinglePath = "";
                activeSingleTitle = "";
                return;
            }
            boolean single = resumeSingle && resumeSinglePath != null && resumeSinglePath.length() > 0;
            int mode = single ? FORCE_NONE : resumeForceMode;
            String sp = single ? resumeSinglePath : "";
            String st = single ? resumeSingleTitle : "";
            resumeSingle = false;
            resumeSinglePath = "";
            resumeSingleTitle = "";
            if (running) {
                // 后台取消还在收尾（等当前窗口/解码结束）：交给 scanThread 的取消分支复用已加载引擎重启
                singleSongMode = single;
                singleSongTitle = st == null ? "" : st;
                priorityPath = sp == null ? "" : sp;
                restartForceMode = mode;
                restartScanRequested = true;
                cancelRequested = true;
                lastSummary = single ? "回到前台，继续解析当前歌曲..." : "回到前台，继续解析歌曲歌词...";
                return;
            }
            singleSongMode = single;
            singleSongTitle = st == null ? "" : st;
            priorityPath = sp == null ? "" : sp;
            startScanLocked(c, stamp, mode);
            lastSummary = single ? "回到前台，继续解析当前歌曲..." : "回到前台，继续解析歌曲歌词...";
        }
    }

    public static void ensureStarted(Context ctx) {
        try {
            ensureStarted(ctx, false);
        } catch (Throwable ignored) { }
    }

    private static void ensureStarted(Context ctx, boolean force) {
        if (ctx == null) return;
        final Context c = ctx.getApplicationContext();
        // 4.0.86：AI 歌词识别总开关关闭时，App 启动/设置页/下载完成回调都不再加载模型或启动扫描
        if (!CyrLyricsAiStore.isAiEnabled(c)) {
            state = STATE_IDLE;
            lastSummary = "AI 歌词识别已关闭";
            return;
        }
        ensureLifecycle(c);
        synchronized (LOCK) {
            if (!CyrLyricsAiStore.isAiEnabled(c)) {
                state = STATE_IDLE;
                lastSummary = "AI 歌词识别已关闭";
                return;
            }
            if (running) return;
            String stamp = modelStamp(c);
            if (stamp.length() == 0) {
                state = STATE_NO_MODEL;
                lastSummary = "尚未下载离线歌词识别模型";
                return;
            }
            SharedPreferences sp = prefs(c);
            String oldStamp = sp.getString(K_DONE_STAMP, "");
            if (!force && stamp.equals(oldStamp)) {
                state = STATE_DONE;
                String sm = sp.getString(K_SUMMARY, "");
                if (sm.length() > 0) lastSummary = sm;
                return;
            }
            int forceMode = force ? FORCE_ALL : FORCE_NONE;
            if (!force) {
                if (!oldStamp.contains("|engine4.0.81")) {
                    // 4.0.81：修复了 4.0.80 的漏窗口/无时间轴/重复句问题，旧引擎结果保留可见，后台逐曲用新引擎覆盖
                    forceMode = FORCE_UPGRADE;
                }
            }
            priorityPath = "";
            singleSongMode = false;
            singleSongTitle = "";
            startScanLocked(c, stamp, forceMode);
        }
    }

    /** 必须在持有 LOCK 时调用：初始化进度字段并启动扫描线程。 */
    private static void startScanLocked(final Context c, final String stamp, final int forceMode) {
        try { ensureLifecycle(c); } catch (Throwable ignored) { }
        pausedByBackground = false;
        boolean startedSingle = singleSongMode;
        activeSinglePath = startedSingle ? (priorityPath == null ? "" : priorityPath) : "";
        activeSingleTitle = startedSingle ? (singleSongTitle == null ? "" : singleSongTitle) : "";
        activeForceMode = forceMode;
        running = true;
        state = STATE_SCANNING;
        cancelRequested = false;
        restartScanRequested = false;
        restartForceMode = FORCE_NONE;
        oomStopped = false;
        total = done = okCount = noneCount = failCount = 0;
        currentTitle = "";
        lastError = "";
        lastSummary = forceMode == FORCE_ALL ? "正在准备重新解析全部歌曲..." : "正在准备解析歌曲歌词...";
        jobs = new Job[0];
        worker = new Thread(new Runnable() {
            @Override public void run() { scanThread(c, stamp, forceMode); }
        }, "cyr-whisper-scan");
        worker.start();
    }

    /**
     * 设置页「重新解析全部歌曲」4.0.80：
     * 不再先删除旧歌词/索引（避免重扫中途崩溃导致所有歌都看不到歌词），也允许在后台解析中点按——
     * 先协作式停止当前任务，结束后自动用当前 small 模型重新覆盖全部歌曲。
     * @return 给 UI Toast 的结果说明
     */
    public static String rescan(Context ctx) {
        if (ctx == null) return "无法重新解析";
        Context c = ctx.getApplicationContext();
        if (!CyrLyricsAiStore.isAiEnabled(c)) return "请先打开「启用 AI 歌词识别」总开关";
        ensureLifecycle(c);
        synchronized (LOCK) {
            if (!CyrLyricsAiStore.isAiEnabled(c)) return "请先打开「启用 AI 歌词识别」总开关";
            if (CyrWhisperModel.downloading) return "请先等待模型下载完成";
            String stamp = modelStamp(c);
            if (stamp.length() == 0) return "请先下载最好歌词模型（Whisper small）";
            if (running) {
                cancelRequested = true;
                restartScanRequested = true;
                restartForceMode = FORCE_ALL;
                if (loadingModel) {
                    lastSummary = "模型正在加载（" + Math.max(0, loadDone) + "/" + Math.max(1, loadTotal)
                            + "），加载完成后立即开始重新解析全部歌曲（复用本次加载，不会重复加载模型）";
                    return lastSummary;
                }
                lastSummary = "正在停止当前解析，随后重新解析全部歌曲（已加载的模型会复用，不会重复加载）...";
                return "正在停止当前解析，随后重新解析全部歌曲（已加载的模型会复用，旧歌词保留到替换完成）";
            }
            priorityPath = "";
            singleSongMode = false;
            singleSongTitle = "";
            startScanLocked(c, stamp, FORCE_ALL);
            return "已开始重新解析全部歌曲（旧歌词保留到替换完成）";
        }
    }

    /**
     * 4.0.84：播放页发现当前歌曲没有可显示歌词时调用——若引擎空闲，则只优先解析这一首（用已下载的
     * small 模型，复用缓存引擎），解析完成后通过 notifyAiLyricsReady 触发播放页刷新；若后台正在解析，
     * 则把该路径记为优先项，让尚未建立队列的扫描把它排在最前。
     * @return true 表示已启动单曲解析
     */
    public static boolean requestSong(Context ctx, String path, String title, String artist, long durationMs) {
        if (ctx == null || path == null || path.length() == 0) return false;
        try {
            Context c = ctx.getApplicationContext();
            if (CyrWhisperModel.downloading) return false;
            if (!CyrLyricsAiStore.isAiEnabled(c)) return false;
            ensureLifecycle(c);
            // 4.0.85：App 在后台时不启动新的 AI 解析（后台只播放音乐，避免占用模型内存导致 OOM）
            if (appInBackground) return false;
            synchronized (LOCK) {
                if (running) {
                    priorityPath = path;
                    return false;
                }
                String stamp = modelStamp(c);
                if (stamp.length() == 0) return false;
                long now = System.currentTimeMillis();
                // 同一首歌 30 分钟内只自动触发一次，避免纯音乐/无歌词歌曲在播放页反复重组时循环解析；
                // 切到别的无歌词歌曲时 15 秒内最多触发一次，防止快速切歌连续开线程。
                if (path.equals(lastPriorityPath)) {
                    if (now - lastPriorityAtMs < 1800000L) return false;
                } else if (now - lastPriorityAtMs < 15000L) {
                    return false;
                }
                lastPriorityPath = path;
                lastPriorityAtMs = now;
                priorityPath = path;
                singleSongMode = true;
                singleSongTitle = title == null ? "" : title;
                startScanLocked(c, stamp, FORCE_NONE);
                return true;
            }
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * 4.0.86：AI 歌词识别总开关联动。关闭时立即协作停止当前解析/单曲解析，取消后台暂停恢复，
     * 释放缓存的 ONNX 引擎内存；重新开启时若已有可用模型则自动继续后台解析（已完成歌曲按索引跳过）。
     */
    public static void setEnabled(Context ctx, boolean on) {
        if (ctx == null) return;
        final Context c = ctx.getApplicationContext();
        ensureLifecycle(c);
        boolean restart = false;
        synchronized (LOCK) {
            if (!on) {
                pausedByBackground = false;
                resumeSingle = false;
                resumeSinglePath = "";
                resumeSingleTitle = "";
                cancelRequested = true;
                restartScanRequested = false;
                closeCachedEngine();
                lastSummary = "AI 歌词识别已关闭";
                if (!running) {
                    state = STATE_IDLE;
                    activeSinglePath = "";
                    activeSingleTitle = "";
                }
            } else if (running) {
                // 正从关闭状态收尾：让 scanThread 的取消分支复用/重载模型后重新开始
                pausedByBackground = false;
                singleSongMode = false;
                singleSongTitle = "";
                priorityPath = "";
                int am = activeForceMode;
                restartForceMode = (am == FORCE_ALL || am == FORCE_UPGRADE) ? FORCE_UPGRADE : FORCE_NONE;
                restartScanRequested = true;
                cancelRequested = true;
                lastSummary = "已重新开启 AI 歌词识别，正在恢复解析...";
            } else {
                restart = true;
            }
        }
        try { System.gc(); } catch (Throwable ignored) { }
        if (on) {
            try { ensureStarted(ctx); } catch (Throwable ignored) { }
        }
        if (restart) { /* ensureStarted 已在上面调用 */ }
    }

    /** 仅重新下载模型后清掉完成标记，保留已生成的私有歌词（按歌曲跳过）。 */
    public static void markDirty(Context ctx) {
        if (ctx == null) return;
        closeCachedEngine();
        prefs(ctx.getApplicationContext()).edit().remove(K_DONE_STAMP).apply();
    }

    private static final class Track {
        String path;
        String title;
        String artist;
        long durationMs;
        String dedupe;
    }

    private static final class Group {
        String dedupe;
        String title;
        String artist;
        Track rep;
        List<String> paths = new ArrayList<>();
    }

    private static boolean isAudioExt(String p) {
        String s = p.toLowerCase(Locale.ROOT);
        return s.endsWith(".mp3") || s.endsWith(".flac") || s.endsWith(".m4a")
                || s.endsWith(".aac") || s.endsWith(".ogg") || s.endsWith(".opus")
                || s.endsWith(".wav") || s.endsWith(".cyl") || s.endsWith(".cyr");
    }

    private static String baseName(String name) {
        int dot = name.lastIndexOf('.');
        return dot > 0 ? name.substring(0, dot) : name;
    }

    private static boolean hasSidecarLrc(String path) {
        try {
            File f = new File(path);
            File dir = f.getParentFile();
            if (dir == null) return false;
            String base = baseName(f.getName()).toLowerCase(Locale.ROOT);
            File[] list = dir.listFiles();
            if (list == null) return false;
            for (File x : list) {
                if (x == null || !x.isFile()) continue;
                String n = x.getName().toLowerCase(Locale.ROOT);
                if (!n.endsWith(".lrc")) continue;
                String b = n.substring(0, n.length() - 4);
                if (b.equals(base) || b.equals(baseName(f.getName()))) return true;
            }
        } catch (Throwable ignored) { }
        return false;
    }

    private static void addTrack(List<Track> out, Set<String> seen, String path, String title,
                                 String artist, long durationMs) {
        if (path == null || path.length() == 0) return;
        if (!isAudioExt(path)) return;
        File f = new File(path);
        if (!f.isFile() || f.length() < 120 * 1024L) return;
        String key;
        try { key = f.getCanonicalPath(); } catch (Throwable t) { key = f.getAbsolutePath(); }
        if (!seen.add(key)) return;
        Track t = new Track();
        t.path = path;
        String base = baseName(f.getName());
        String tt = title == null ? "" : title.trim();
        if (tt.length() == 0) tt = base;
        t.title = tt;
        t.artist = artist == null ? "" : artist.trim();
        t.durationMs = durationMs;
        t.dedupe = CyrLyricsAiStore.dedupeKey(tt, t.artist, durationMs, path);
        out.add(t);
    }

    private static File trackCacheFile(Context c) {
        try { return new File(CyrLyricsAiStore.dir(c), TRACK_CACHE); } catch (Throwable t) { return null; }
    }

    private static void loadTrackCache(Context c, List<Track> out, Set<String> seen) {
        File f = trackCacheFile(c);
        if (f == null || !f.isFile()) return;
        try {
            FileInputStream in = new FileInputStream(f);
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int r;
            while ((r = in.read(buf)) > 0) bo.write(buf, 0, r);
            in.close();
            String text = new String(bo.toByteArray(), StandardCharsets.UTF_8);
            String[] rows = text.split("\n");
            for (String row : rows) {
                if (row == null || row.length() == 0) continue;
                String[] p = row.split("\t", 4);
                if (p.length < 4) continue;
                long dur = 0L;
                try { dur = Long.parseLong(p[2]); } catch (Throwable ignored) { }
                addTrack(out, seen, p[3], p[0], p[1], dur);
            }
        } catch (Throwable ignored) { }
    }

    private static void saveTrackCache(Context c, List<Track> tracks) {
        if (tracks == null || tracks.isEmpty()) return;
        File f = trackCacheFile(c);
        if (f == null) return;
        try {
            File dir = f.getParentFile();
            if (dir != null && !dir.exists()) dir.mkdirs();
            StringBuilder sb = new StringBuilder();
            for (Track t : tracks) {
                if (t == null || t.path == null || t.path.length() == 0) continue;
                sb.append((t.title == null ? "" : t.title).replace('\t', ' ').replace('\n', ' ').replace('\r', ' '))
                        .append('\t')
                        .append((t.artist == null ? "" : t.artist).replace('\t', ' ').replace('\n', ' ').replace('\r', ' '))
                        .append('\t').append(t.durationMs).append('\t').append(t.path).append('\n');
            }
            File tmp = new File(f.getParentFile(), TRACK_CACHE + ".tmp");
            FileOutputStream os = new FileOutputStream(tmp);
            os.write(sb.toString().getBytes(StandardCharsets.UTF_8));
            os.close();
            if (f.exists()) f.delete();
            tmp.renameTo(f);
        } catch (Throwable ignored) { }
    }

    private static List<Track> enumerateTracks(Context c) {
        List<Track> out = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        // 1. MediaStore 查询（元数据更准确）
        Cursor cur = null;
        try {
            Uri uri = MediaStore.Audio.Media.EXTERNAL_CONTENT_URI;
            String[] cols = new String[]{
                    MediaStore.Audio.Media.TITLE,
                    MediaStore.Audio.Media.ARTIST,
                    MediaStore.Audio.Media.DURATION,
                    MediaStore.Audio.Media.DATA
            };
            cur = c.getContentResolver().query(uri, cols, null, null, null);
            if (cur != null) {
                int iTitle = cur.getColumnIndex(MediaStore.Audio.Media.TITLE);
                int iArtist = cur.getColumnIndex(MediaStore.Audio.Media.ARTIST);
                int iDur = cur.getColumnIndex(MediaStore.Audio.Media.DURATION);
                int iData = cur.getColumnIndex(MediaStore.Audio.Media.DATA);
                while (cur.moveToNext()) {
                    String path = iData >= 0 ? cur.getString(iData) : null;
                    if (path == null) continue;
                    String title = iTitle >= 0 ? cur.getString(iTitle) : "";
                    String artist = iArtist >= 0 ? cur.getString(iArtist) : "";
                    long dur = iDur >= 0 ? cur.getLong(iDur) : 0L;
                    if ("<unknown>".equalsIgnoreCase(artist)) artist = "";
                    addTrack(out, seen, path, title, artist, dur);
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (cur != null) try { cur.close(); } catch (Throwable ignored) { }
        }
        // 1b. 4.0.77：CYL / CYR 原生容器（MediaStore 不索引，单独用曲库扫描的查找路径补齐）
        try {
            // 4.0.83：只查 MediaStore / Downloads，不再调用会全盘遍历的 find()，避免扫描阶段卡十几秒
            List<File> nativeFiles = CyrDisk.listNativeAudioFilesFast(c);
            if (nativeFiles != null) {
                for (File f : nativeFiles) {
                    if (f == null || !f.isFile()) continue;
                    String low = f.getName().toLowerCase(Locale.ROOT);
                    if (low.endsWith(".cyl") || low.endsWith(".cyr")) {
                        addTrack(out, seen, f.getAbsolutePath(), baseName(f.getName()), "", 0L);
                    }
                }
            }
        } catch (Throwable ignored) { }
        // 4.0.83：先用上次持久化的曲库缓存补齐（秒读，不遍历整盘）；
        // MediaStore 已返回歌曲或缓存已补全时，不再做全盘 walk()。
        loadTrackCache(c, out, seen);
        if (out.isEmpty()) {
            // 仅首次、且 MediaStore 与缓存都没有歌曲时才做一次限时兜底遍历（最多 5 秒 / 2 万文件）
            Set<File> roots = new LinkedHashSet<>();
            try { roots.add(Environment.getExternalStorageDirectory()); } catch (Throwable ignored) { }
            long start = System.currentTimeMillis();
            int[] count = new int[]{0};
            for (File r : roots) {
                walk(c, r, 0, seen, out, start, count);
            }
        }
        if (!out.isEmpty()) saveTrackCache(c, out);
        return out;
    }

    private static void walk(Context c, File dir, int depth, Set<String> seen, List<Track> out,
                             long start, int[] count) {
        if (dir == null || depth > 6) return;
        if (count[0] > 20000 || System.currentTimeMillis() - start > 5000L) return;
        String name = dir.getName();
        if (name.startsWith(".") || "Android".equals(name) || "LOST.DIR".equals(name)
                || "cyr_whisper_model".equals(name) || "cyr_ai_lyrics".equals(name)) return;
        File[] list;
        try { list = dir.listFiles(); } catch (Throwable t) { return; }
        if (list == null) return;
        for (File f : list) {
            if (f == null) continue;
            if (count[0] > 20000 || System.currentTimeMillis() - start > 5000L) return;
            if (f.isDirectory()) {
                walk(c, f, depth + 1, seen, out, start, count);
            } else if (f.isFile()) {
                count[0]++;
                if (isAudioExt(f.getName())) {
                    addTrack(out, seen, f.getAbsolutePath(), baseName(f.getName()), "", 0L);
                }
            }
        }
    }

    /** 是否包含汉字（用于判断歌曲名是中文名还是英文/外文名）。 */
    public static boolean hasChineseName(String s) {
        if (s == null) return false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if ((c >= 0x4E00 && c <= 0x9FFF) || (c >= 0x3400 && c <= 0x4DBF)
                    || (c >= 0xF900 && c <= 0xFAFF)) return true;
        }
        return false;
    }

    private static String fileBase(String path) {
        try {
            String n = new File(path).getName();
            int dot = n.lastIndexOf('.');
            return dot > 0 ? n.substring(0, dot) : n;
        } catch (Throwable ignored) { return ""; }
    }

    private static boolean isChineseTrack(Track t) {
        if (t == null) return false;
        if (hasChineseName(t.title)) return true;
        String base = fileBase(t.path);
        return hasChineseName(base);
    }

    private static List<Group> buildQueue(Context c, List<Track> tracks, int forceMode) {
        // 去除有同目录 .lrc 的歌曲；按去重键合并重复文件。
        // 4.0.80：升级扫描不再先清空索引，FORCE_UPGRADE 只跳过当前引擎版本已完成的歌，
        // 旧 tiny/base 或从 .lrc 恢复的旧结果（ver 为空）逐曲用 small 重跑覆盖；旧歌词在覆盖前仍可见。
        final String prio = priorityPath == null ? "" : priorityPath;
        priorityPath = "";
        final boolean single = singleSongMode;
        Map<String, Group> groups = new LinkedHashMap<>();
        Group priorityGroup = null;
        for (Track t : tracks) {
            boolean isPriority = prio.length() > 0 && prio.equals(t.path);
            if (single && !isPriority) continue; // 4.0.84：单曲请求只解析当前这一首
            if (!isPriority && hasSidecarLrc(t.path)) continue;
            if (!isPriority && forceMode == FORCE_NONE) {
                if (CyrLyricsAiStore.isProcessed(c, t.path)) continue;
                // 之前解析过的重复副本（歌名+歌手相同）直接复用已有私有歌词，不再重复识别
                String old = CyrLyricsAiStore.lrcNameForDedupe(c, t.dedupe);
                if (old != null) {
                    CyrLyricsAiStore.linkExisting(c, t.dedupe, t.path, t.title, old);
                    continue;
                }
            } else if (!isPriority && forceMode == FORCE_UPGRADE) {
                if (CyrLyricsAiStore.isCurrentProcessed(c, t.path)) continue;
            }
            // FORCE_ALL：用户手动重跑，所有无 sidecar 歌曲都进队列；优先单曲即使旧索引是 NONE 也重试
            Group g = groups.get(t.dedupe);
            if (g == null) {
                g = new Group();
                g.dedupe = t.dedupe;
                g.title = t.title;
                g.artist = t.artist;
                g.rep = t;
                groups.put(t.dedupe, g);
            }
            g.paths.add(t.path);
            if (isPriority) priorityGroup = g;
        }
        // 普通模式：组的任意路径已处理过 → 跳过整组（去重）；优先单曲所在组不跳过
        List<Group> out = new ArrayList<>();
        for (Group g : groups.values()) {
            if (g != priorityGroup && forceMode == FORCE_NONE) {
                boolean processed = false;
                for (String p : g.paths) {
                    if (CyrLyricsAiStore.isProcessed(c, p)) { processed = true; break; }
                }
                if (processed) continue;
            }
            if (g == priorityGroup) continue;
            out.add(g);
        }
        if (priorityGroup != null) out.add(0, priorityGroup);
        return out;
    }

    /**
     * 4.0.85：继续保留多线程（多首并行准备 + 单窗口内部 3 线程 + 模型 3 线程并行加载），
     * 但把「真正同时进入 ONNX small 推理的 30 秒窗口数」压到 1。
     * 之前 2~4 个窗口同时推理会让 ONNX native 内存峰值叠加，真机偶发 OOM 闪退；
     * 窗口内多线程编码器速度基本不变，只是不再让多个窗口的 KV/注意力缓冲同时驻留。
     * 返回 {同时处理歌曲数, 每首歌分段线程数, 全局同时推理窗口上限}。
     */
    private static int[] chooseConcurrency(Context c) {
        long totalMem = 0L;
        try {
            ActivityManager am = (ActivityManager) c.getSystemService(Context.ACTIVITY_SERVICE);
            if (am != null) {
                ActivityManager.MemoryInfo mi = new ActivityManager.MemoryInfo();
                am.getMemoryInfo(mi);
                totalMem = mi.totalMem;
            }
        } catch (Throwable ignored) { }
        final long GB = 1024L * 1024L * 1024L;
        // 4.0.85：12GB+ 仍保留 2 首歌并行解码/排队，8GB 1 首；每首 2~3 个分段线程，但全局只允许 1 个窗口进 ONNX 推理。
        if (totalMem >= (long) (10.5 * GB)) return new int[]{2, 3, 1}; // 12GB+：2 首并行准备 × 3 线程，同时只推理 1 窗口
        if (totalMem >= (long) (6.5 * GB)) return new int[]{1, 2, 1};  // 8GB：1 首 × 2 线程，1 窗口
        if (totalMem >= (long) (4.5 * GB)) return new int[]{1, 2, 1};  // 6GB：1 首 × 2 线程，1 窗口
        return new int[]{1, 1, 1};                                     // 4GB 及以下：1 首 × 1 线程
    }

    private static final class CancelledException extends Exception {
        CancelledException() { super("cancelled"); }
    }

    private static void scanThread(Context c, String stamp, int forceMode) {
        CyrWhisperEngine engine = null;
        try {
            android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
            int[] prof = CyrWhisperModel.pickProfile(c);
            if (prof == null) {
                state = STATE_NO_MODEL;
                running = false;
                return;
            }
            File dir = CyrWhisperModel.modelDir(c, prof[0], prof[1]);
            // 4.0.82：优先复用上次扫描留在内存里的引擎（点「重新解析」不再重新加载模型）；没有才并行加载
            engine = takeCachedEngine();
            if (engine == null) {
                loadingModel = true;
                loadDone = 0;
                loadTotal = 3;
                loadStage = "正在并行加载 3 个模型会话…";
                lastSummary = "正在并行加载歌词模型（3 线程）…";
                float[] mel = CyrWhisperModel.loadMelFilters(c);
                int cores = Math.max(1, Runtime.getRuntime().availableProcessors());
                // 4.0.81：8 核以上设备单会话 3 线程（编码器更快），其余 2 线程；并发窗口数由 Semaphore 限制
                int intra = cores >= 8 ? 3 : Math.max(1, Math.min(2, cores));
                engine = CyrWhisperEngine.fromModelDir(dir, mel, prof[2], intra, new CyrWhisperEngine.LoadListener() {
                    @Override public void onStage(String stage, int done, int total) {
                        loadStage = stage == null ? "" : stage;
                        loadDone = done;
                        loadTotal = total;
                        lastSummary = "正在加载歌词模型（" + done + "/" + total + "）：" + loadStage;
                    }
                });
                loadingModel = false;
            } else {
                loadingModel = false;
                loadStage = "已复用已加载的模型";
                loadDone = loadTotal = 3;
            }
            // 4.0.82：模型加载期间用户点了「重新解析全部歌曲」——不要重新加载模型，直接复用刚加载好的引擎重启扫描
            if (cancelRequested) {
                if (restartScanRequested) {
                    synchronized (LOCK) {
                        stashCachedEngine(engine, false);
                        engine = null;
                        String ns2 = modelStamp(c);
                        if (ns2.length() == 0) {
                            closeCachedEngine();
                            state = STATE_NO_MODEL;
                            lastSummary = "尚未下载离线歌词识别模型";
                            running = false;
                            return;
                        }
                        startScanLocked(c, ns2, restartForceMode);
                    }
                    return;
                }
                if (pausedByBackground) {
                    running = false;
                    state = STATE_IDLE;
                    lastSummary = "已切到后台：已暂停歌词解析并释放模型内存，回到 App 后自动继续";
                    return;
                }
                running = false;
                state = STATE_IDLE;
                lastSummary = !CyrLyricsAiStore.isAiEnabled(c)
                        ? "AI 歌词识别已关闭（已生成的歌词保留）"
                        : "已停止解析（已生成的歌词保留）";
                activeSinglePath = "";
                activeSingleTitle = "";
                return;
            }
            // 4.0.78：中文模型只解析中文名歌曲；英文模型只解析非中文名歌曲；两者都下载时按歌名语言自动分流
            boolean zhReady = CyrWhisperModel.bestProfile(c, 0) != null;
            boolean enReady = CyrWhisperModel.bestProfile(c, 1) != null;
            final boolean bothReady = zhReady && enReady;

            lastSummary = "正在扫描歌曲...";
            total = done = okCount = noneCount = failCount = 0;
            skippedOtherLang = 0;
            long enumT0 = System.currentTimeMillis();
            List<Track> tracks = enumerateTracks(c);
            try { android.util.Log.i("CyrLyricsAiEngine", "enumerateTracks " + tracks.size() + " songs in " + (System.currentTimeMillis() - enumT0) + "ms"); } catch (Throwable ignored) { }
            // 4.0.80：恢复 4.0.79 清空索引但保留在私有目录的旧 LRC，先让以前解析过的歌曲重新可见；
            // 恢复条目版本标记为空，随后由升级扫描用 small 模型逐曲覆盖（覆盖前旧歌词仍可显示）。
            try {
                List<CyrLyricsAiStore.TrackInfo> infos = new ArrayList<CyrLyricsAiStore.TrackInfo>(tracks.size());
                for (Track t : tracks) {
                    if (t != null) infos.add(new CyrLyricsAiStore.TrackInfo(t.path, t.title, t.artist, t.durationMs));
                }
                int recovered = CyrLyricsAiStore.recoverFromTracks(c, infos);
                if (recovered > 0) {
                    try { CyrLrcBridge.notifyAiLyricsReady("", null); } catch (Throwable ignored) { }
                }
            } catch (Throwable ignored) { }
            if (!bothReady) {
                final boolean wantZh = zhReady;
                List<Track> filtered = new ArrayList<Track>();
                int skipped = 0;
                for (Track t : tracks) {
                    if (t == null) continue;
                    boolean zh = isChineseTrack(t);
                    if (zh == wantZh) filtered.add(t); else skipped++;
                }
                tracks = filtered;
                skippedOtherLang = skipped;
            }
            List<Group> queue = buildQueue(c, tracks, forceMode);
            final boolean singleRunner = singleSongMode;
            singleSongMode = false;
            final String singleTitle = singleSongTitle;
            singleSongTitle = "";
            total = queue.size();
            if (total == 0) {
                jobs = new Job[0];
                String extra = "";
                if (skippedOtherLang > 0) {
                    extra = zhReady && !enReady
                            ? "（中文模型只解析中文名歌曲，已跳过 " + skippedOtherLang + " 首非中文名；下载英文模型后可解析）"
                            : "（英文模型只解析非中文名歌曲，已跳过 " + skippedOtherLang + " 首中文名；下载中文模型后可解析）";
                }
                stashCachedEngine(engine, true);
                engine = null;
                if (singleRunner) finishSingle("当前歌曲没有可解析的音频内容（可能为纯音乐或无歌词）");
                else finish(c, stamp, "没有需要解析的新歌曲（已自动去重并跳过已有歌词）" + extra);
                return;
            }
            final int totalN = total;
            // 4.0.81：恢复「2 首并行 × 每首 3 线程」的多线程调度；真正同时跑 ONNX 的窗口数由 winGate 硬限制，
            // 既让 CPU 在解码/保存/等待时保持忙碌，又不会像 4.0.79 那样 6 个 small 窗口一起推理把内存打爆。
            final CyrWhisperEngine sharedEngine = engine;
            final List<Group> queueRef = queue;
            final Context appCtx = c;
            final Job[] arr = new Job[totalN];
            for (int i = 0; i < totalN; i++) {
                Group g = queueRef.get(i);
                arr[i] = new Job(i, g.title, g.rep == null ? "" : g.rep.path);
            }
            jobs = arr;

            int[] conc = chooseConcurrency(c);
            final int songSlots = Math.max(1, conc[0]);
            final int winThreads = Math.max(1, conc[1]);
            final int maxActiveWins = Math.max(1, conc[2]);
            songsAtOnce = songSlots;
            perSongThreads = winThreads;
            workers = winThreads;
            maxInferWindows = maxActiveWins;
            final Semaphore winGate = new Semaphore(maxActiveWins, true);
            final AtomicInteger next = new AtomicInteger(0);
            final AtomicInteger doneA = new AtomicInteger(0);
            final AtomicInteger okA = new AtomicInteger(0);
            final AtomicInteger noneA = new AtomicInteger(0);
            final AtomicInteger failA = new AtomicInteger(0);

            Thread[] slots = new Thread[songSlots];
            for (int si = 0; si < songSlots; si++) {
                final int slotNo = si;
                final int slotId = si + 1;
                final ExecutorService songPool = Executors.newFixedThreadPool(winThreads,
                        new ThreadFactory() {
                            final AtomicInteger tn = new AtomicInteger(0);
                            @Override public Thread newThread(Runnable r) {
                                Thread t = new Thread(r, "cyr-whisper-s" + slotId + "-w" + tn.incrementAndGet());
                                t.setDaemon(true);
                                return t;
                            }
                        });
                Thread th = new Thread(new Runnable() {
                    @Override public void run() {
                        try {
                            android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_BACKGROUND);
                        } catch (Throwable ignored) { }
                        try {
                            while (!cancelRequested) {
                                int idx = next.getAndIncrement();
                                if (idx >= totalN || cancelRequested) break;
                                Group g = queueRef.get(idx);
                                Job job = arr[idx];
                                int langForJob;
                                if (bothReady) langForJob = isChineseTrack(g.rep) ? CyrWhisperModel.LANG_IDS[0] : CyrWhisperModel.LANG_IDS[1];
                                else langForJob = zhReady ? CyrWhisperModel.LANG_IDS[0] : CyrWhisperModel.LANG_IDS[1];
                                processJob(appCtx, sharedEngine, g, job, slotNo, langForJob,
                                        doneA, okA, noneA, failA, songPool, winGate);
                            }
                        } finally {
                            try { songPool.shutdown(); } catch (Throwable ignored) { }
                        }
                    }
                }, "cyr-whisper-song-" + (si + 1));
                slots[si] = th;
                th.start();
            }
            for (Thread th : slots) {
                try { th.join(); } catch (InterruptedException ignored) { }
            }
            // 4.0.80：被用户点「重新解析全部歌曲」取消，或发生 Java 内存不足时停止当前扫描。
            if (cancelRequested) {
                synchronized (LOCK) {
                    if (!restartScanRequested) {
                        running = false;
                        state = oomStopped ? STATE_ERROR : STATE_IDLE;
                        if (pausedByBackground && !oomStopped) {
                            // 4.0.85：切后台被动暂停——保留 activeSingle/恢复信息，等回前台自动继续
                            lastSummary = "已切到后台：已暂停歌词解析并释放模型内存，回到 App 后自动继续";
                            return;
                        }
                        lastSummary = oomStopped
                                ? ((lastError == null || lastError.length() == 0 ? "内存不足，已停止本次解析" : lastError) + "（已生成的歌词保留）")
                                : (!CyrLyricsAiStore.isAiEnabled(c)
                                        ? "AI 歌词识别已关闭（已生成的歌词保留）"
                                        : "已停止解析（已生成的歌词保留）");
                        activeSinglePath = "";
                        activeSingleTitle = "";
                        return;
                    }
                    // 保持 running=true 直到新扫描接管，避免 UI 并发触发重复扫描；
                    // 4.0.82：把已加载的引擎放进缓存交给新扫描线程直接复用，不再关闭后重新加载模型。
                    stashCachedEngine(engine, false);
                    engine = null;
                    String ns = modelStamp(c);
                    if (ns.length() == 0) {
                        closeCachedEngine();
                        state = STATE_NO_MODEL;
                        lastSummary = "尚未下载离线歌词识别模型";
                        running = false;
                        return;
                    }
                    startScanLocked(c, ns, restartForceMode);
                }
                return;
            }
            // 统计以计数器为准，防止 volatile 更新竞争
            done = doneA.get();
            okCount = okA.get();
            noneCount = noneA.get();
            failCount = failA.get();
            String summary = "解析完成：共 " + total + " 首（已去重，" + songSlots + " 首并行 × 每首 "
                    + winThreads + " 线程，最多同时推理 " + maxActiveWins + " 个窗口），生成歌词 " + okCount
                    + " 首，纯音乐/无歌词 " + noneCount + " 首"
                    + (failCount > 0 ? "，失败 " + failCount + " 首（可重新解析）" : "")
                    + (skippedOtherLang > 0 ? "，按歌名语言跳过 " + skippedOtherLang + " 首其他语言歌曲" : "");
            // 4.0.82：正常完成后把引擎留在内存缓存 3 分钟，用户马上再点「重新解析」可秒开，不再等模型加载
            stashCachedEngine(engine, true);
            engine = null;
            if (singleRunner) {
                String st = singleTitle == null || singleTitle.length() == 0 ? "当前歌曲" : singleTitle;
                finishSingle("已优先解析当前歌曲：" + st + (okCount > 0 ? "（已生成歌词）" : noneCount > 0 ? "（未识别到人声歌词）" : failCount > 0 ? "（解析失败，可稍后重试）" : ""));
            } else {
                finish(c, stamp, summary);
            }
        } catch (Throwable t) {
            boolean oom = isOom(t);
            state = STATE_ERROR;
            if (oom) {
                oomStopped = true;
                lastError = "内存不足，已停止本次解析";
                try { closeCachedEngine(); } catch (Throwable ignored) { }
                try { System.gc(); } catch (Throwable ignored) { }
            } else {
                lastError = "解析出错：" + shortErr(t);
            }
            lastSummary = lastError;
            running = false;
            activeSinglePath = "";
            activeSingleTitle = "";
        } finally {
            loadingModel = false;
            if (engine != null) try { engine.close(); } catch (Throwable ignored) { }
        }
    }

    /** 4.0.85：判断异常链里是否包含 OutOfMemoryError（包括被 Future/ExecutionException 包装的）。 */
    private static boolean isOom(Throwable t) {
        Throwable cur = t;
        int depth = 0;
        while (cur != null && depth++ < 8) {
            if (cur instanceof OutOfMemoryError) return true;
            Throwable next;
            try { next = cur.getCause(); } catch (Throwable e) { next = null; }
            if (next == cur) break;
            cur = next;
        }
        return false;
    }

    /** 4.0.85：任意线程/窗口发生 OOM 都立即停止整轮解析、释放缓存引擎并保留旧歌词，不再继续撞第二次 OOM。 */
    private static void handleFatalOom(Job job, AtomicInteger failA) {
        job.state = Job.FAIL;
        job.progress = 100;
        job.error = "内存不足";
        int f = failA.incrementAndGet();
        failCount = f;
        if (!oomStopped) {
            oomStopped = true;
            lastError = "内存不足，已停止本次解析";
            lastSummary = lastError;
        }
        cancelRequested = true;
        restartScanRequested = false;
        try { System.gc(); } catch (Throwable ignored) { }
    }

    /** 处理一首歌：独立进度 0-100；直接传 16-bit PCM 给引擎（不再复制整首 float[]），并支持取消。 */
    private static void processJob(final Context c, final CyrWhisperEngine engine, final Group g,
                                   final Job job, final int slotNo, final int forced,
                                   final AtomicInteger doneA, final AtomicInteger okA,
                                   final AtomicInteger noneA, final AtomicInteger failA,
                                   final ExecutorService songPool, final Semaphore winGate) {
        if (cancelRequested) {
            job.state = Job.WAIT;
            job.progress = 0;
            return;
        }
        job.state = Job.DECODE;
        job.progress = 2;
        try {
            short[] pcm16 = CyrAudioDecoder.decodeTo16kMono(g.rep.path, MAX_DECODE_SECONDS);
            if (cancelRequested) throw new CancelledException();
            job.progress = 18;
            List<CyrLyricFxLyrics.Line> lines = new ArrayList<>();
            if (pcm16 != null && pcm16.length >= 16000) {
                final short[] pcm = pcm16;
                final int nSamples = CyrWhisperMel.N_SAMPLES;
                final int totalWindows = (pcm.length + nSamples - 1) / nSamples;
                if (totalWindows > 0) {
                    job.state = Job.TRANSCRIBE;
                    job.progress = 20;
                    @SuppressWarnings("unchecked")
                    final List<CyrLyricFxLyrics.Line>[] results =
                            (List<CyrLyricFxLyrics.Line>[]) new List[totalWindows];
                    final AtomicInteger winDone = new AtomicInteger(0);
                    List<Future<List<CyrLyricFxLyrics.Line>>> futures =
                            new ArrayList<Future<List<CyrLyricFxLyrics.Line>>>(totalWindows);
                    for (int wi = 0; wi < totalWindows; wi++) {
                        final int wIdx = wi;
                        final int off = wIdx * nSamples;
                        final int len = Math.min(nSamples, pcm.length - off);
                        final long startMs = wIdx * CyrWhisperEngine.WINDOW_MS;
                        futures.add(songPool.submit(new Callable<List<CyrLyricFxLyrics.Line>>() {
                            @Override public List<CyrLyricFxLyrics.Line> call() throws Exception {
                                if (cancelRequested) return null;
                                // 4.0.81：全局并发窗口闸门。线程池可以排 2×3=6 个 30 秒分段，但真正进入
                                // small 模型 ONNX 推理的最多只有 maxInferWindows 个（按物理内存 1~4），其余在闸门外等，
                                // 从而恢复多线程吞吐同时把 native 峰值内存限制在安全范围，避免 OOM 闪退。
                                boolean acquired = false;
                                try {
                                    while (!cancelRequested) {
                                        if (winGate.tryAcquire(200L, TimeUnit.MILLISECONDS)) {
                                            acquired = true;
                                            break;
                                        }
                                    }
                                    if (!acquired || cancelRequested) return null;
                                    // 4.0.80：直接传 short[] 分段，引擎只分配一个 30 秒 float chunk（1.9MB）
                                    List<CyrLyricFxLyrics.Line> part =
                                            engine.transcribeSegment(pcm, off, len, startMs, forced);
                                    if (cancelRequested) return null;
                                    synchronized (results) {
                                        results[wIdx] = part;
                                    }
                                    int dn = winDone.incrementAndGet();
                                    int p = 20 + (int) (74.0 * dn / totalWindows);
                                    if (p > job.progress) job.progress = Math.min(94, p);
                                    return part;
                                } catch (InterruptedException ie) {
                                    Thread.currentThread().interrupt();
                                    return null;
                                } finally {
                                    if (acquired) winGate.release();
                                }
                            }
                        }));
                    }
                    Throwable firstErr = null;
                    for (Future<List<CyrLyricFxLyrics.Line>> f : futures) {
                        try {
                            f.get();
                        } catch (InterruptedException ie) {
                            Thread.currentThread().interrupt();
                            if (firstErr == null) firstErr = ie;
                        } catch (ExecutionException ee) {
                            if (firstErr == null) firstErr = ee.getCause() != null ? ee.getCause() : ee;
                        }
                    }
                    if (cancelRequested) throw new CancelledException();
                    if (firstErr != null) {
                        throw (firstErr instanceof Exception) ? (Exception) firstErr : new Exception(firstErr);
                    }
                    List<CyrLyricFxLyrics.Line> merged = new ArrayList<>();
                    synchronized (results) {
                        for (int wi = 0; wi < totalWindows; wi++) {
                            List<CyrLyricFxLyrics.Line> part = results[wi];
                            if (part != null) merged.addAll(part);
                        }
                    }
                    lines = CyrWhisperEngine.normalizeAll(merged);
                }
            }
            if (cancelRequested) throw new CancelledException();
            job.state = Job.SAVE;
            job.progress = 96;
            if (lines == null || lines.isEmpty()) {
                CyrLyricsAiStore.saveGenerated(c, g.dedupe, g.paths, g.title, new ArrayList<CyrLyricFxLyrics.Line>());
                job.state = Job.EMPTY;
                int n = noneA.incrementAndGet();
                noneCount = n;
            } else {
                CyrLyricsAiStore.saveGenerated(c, g.dedupe, g.paths, g.title, lines);
                job.state = Job.DONE;
                int o = okA.incrementAndGet();
                okCount = o;
                CyrLrcBridge.notifyAiLyricsReady(g.title, g.paths);
            }
            job.progress = 100;
        } catch (CancelledException ce) {
            // 用户要求停止/重新解析：当前歌曲保留等待状态，不计入完成/失败
            job.state = Job.WAIT;
            job.progress = 0;
            job.error = "";
        } catch (OutOfMemoryError oom) {
            // 4.0.80/4.0.85：Java 堆或 native OOM 时不再继续处理下一首，立即停止整轮扫描并给出可见提示（旧歌词保留）
            handleFatalOom(job, failA);
        } catch (Throwable perSong) {
            if (isOom(perSong)) {
                // 4.0.85：窗口线程里的 OOM 会被 Future 包成 ExecutionException，这里识别后同样按致命错误停止整轮扫描
                handleFatalOom(job, failA);
            } else {
                job.state = Job.FAIL;
                job.progress = 100;
                job.error = shortErr(perSong);
                int f = failA.incrementAndGet();
                failCount = f;
                lastError = g.title + "：" + job.error;
            }
        } finally {
            // 取消的歌曲不计入 done，避免进度条误显示已处理
            if (job.state != Job.WAIT) {
                done = doneA.incrementAndGet();
                if (job.state == Job.DECODE || job.state == Job.TRANSCRIBE || job.state == Job.SAVE) {
                    // 理论上不会到这里，保险起见标记失败，避免进度条卡住
                    job.state = Job.FAIL;
                    job.progress = 100;
                    job.error = "异常中止";
                }
            }
        }
    }

    /** 4.0.84：单曲优先解析结束——只更新内存状态，不覆盖全量扫描的 done_stamp / 摘要。 */
    private static void finishSingle(String summary) {
        currentTitle = "";
        running = false;
        state = STATE_DONE;
        lastSummary = summary;
        activeSinglePath = "";
        activeSingleTitle = "";
        pausedByBackground = false;
        resumeSingle = false;
        resumeSinglePath = "";
        resumeSingleTitle = "";
    }

    private static void finish(Context c, String stamp, String summary) {
        currentTitle = "";
        running = false;
        state = STATE_DONE;
        lastSummary = summary;
        activeSinglePath = "";
        activeSingleTitle = "";
        pausedByBackground = false;
        resumeSingle = false;
        resumeSinglePath = "";
        resumeSingleTitle = "";
        android.content.SharedPreferences.Editor ed = prefs(c).edit()
                .putString(K_SUMMARY, summary).putLong("time", System.currentTimeMillis());
        if (failCount == 0) ed.putString(K_DONE_STAMP, stamp);
        else ed.remove(K_DONE_STAMP); // 有失败歌曲时下次启动自动重试（失败不写成“无歌词”，不会丢歌）
        ed.apply();
    }

    private static String shortErr(Throwable t) {
        String m = t.getMessage();
        if (m == null || m.length() == 0) m = t.getClass().getSimpleName();
        return m.length() > 70 ? m.substring(0, 70) : m;
    }

    public static String statusText(Context c) {
        if (running) {
            // 4.0.82：模型加载/加载中点击重扫/扫描曲库阶段给出明确进度与说明，不再显示“0/0”
            if (loadingModel) {
                return "正在加载歌词模型 " + Math.max(0, loadDone) + "/" + Math.max(1, loadTotal)
                        + (loadStage == null || loadStage.length() == 0 ? "" : " · " + loadStage)
                        + "（编码器/主解码器/缓存解码器 3 线程并行加载）"
                        + (restartScanRequested ? " · 已收到重新解析请求，加载完成后立即重扫（不会重复加载模型）" : "");
            }
            if (restartScanRequested) {
                return lastSummary == null || lastSummary.length() == 0
                        ? "正在停止当前解析，随后重新解析全部歌曲…" : lastSummary;
            }
            if (total <= 0) {
                return "模型已就绪，正在扫描曲库并整理待解析歌曲…";
            }
            StringBuilder sb = new StringBuilder();
            sb.append("正在解析歌词 ").append(done).append("/").append(Math.max(total, 0));
            sb.append(" · ").append(Math.max(1, songsAtOnce)).append(" 首并行 · 每首 ")
                    .append(Math.max(1, perSongThreads)).append(" 线程 · 同时推理 ≤")
                    .append(Math.max(1, maxInferWindows)).append(" 窗口");
            if (okCount > 0 || noneCount > 0 || failCount > 0) {
                sb.append("（已生成 ").append(okCount).append("，无歌词 ").append(noneCount);
                if (failCount > 0) sb.append("，失败 ").append(failCount);
                sb.append("）");
            }
            return sb.toString();
        }
        if (STATE_NO_MODEL.equals(state) || (c != null && !CyrWhisperModel.hasAnyReady(c))) {
            return "尚未下载离线歌词识别模型";
        }
        if (STATE_ERROR.equals(state) && lastError != null && lastError.length() > 0) return lastError;
        if (lastSummary != null && lastSummary.length() > 0) return lastSummary;
        if (c != null) {
            String sm = prefs(c).getString(K_SUMMARY, "");
            if (sm.length() > 0) return sm;
        }
        return "模型已就绪，等待后台解析";
    }
}
