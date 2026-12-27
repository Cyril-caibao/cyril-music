package com.cyril.app;

import android.os.Handler;
import android.os.Looper;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotStateKt;

import com.multitrack.app.player.data.LyricsRepository;

import java.io.File;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

/**
 * 4.0.72：App 原生 LyricsRepository 的全盘扫描桥接。
 * 由 LyricsRepository$lines$2 在「同目录 sidecar 返回 null」之后、内嵌歌词之前调用。
 * 只有设置中开启全盘扫描才生效；用反射调用 LyricsRepository.parseOf(File)，返回同类型 Line 列表，
 * 让歌词页拿到的结果是 App 自己的解析对象，不改变歌词页后续逻辑。
 */
public final class CyrLrcBridge {
    private CyrLrcBridge() { }

    public static List<Object> fullScanLyrics(Object repo, Object song) {
        try {
            if (repo == null || song == null) return null;
            if (!CyrLyricsScanPrefs.isFullScanEnabled()) return null;
            String title = null, path = null, artist = null;
            try { title = (String) song.getClass().getMethod("getTitle").invoke(song); } catch (Throwable ignored) { }
            try { path = (String) song.getClass().getMethod("getPath").invoke(song); } catch (Throwable ignored) { }
            try { artist = (String) song.getClass().getMethod("getArtist").invoke(song); } catch (Throwable ignored) { }
            List<File> candidates = CyrLrcScanner.findCandidates(title, path, artist);
            if (candidates.isEmpty()) return null;
            Method parse = repo.getClass().getDeclaredMethod("parseOf", File.class);
            parse.setAccessible(true);
            for (File f : candidates) {
                try {
                    Object out = parse.invoke(repo, f);
                    if (out instanceof List && !((List<?>) out).isEmpty()) {
                        @SuppressWarnings("unchecked")
                        List<Object> cast = (List<Object>) out;
                        return cast;
                    }
                } catch (Throwable ignored) { }
            }
        } catch (Throwable ignored) { }
        return null;
    }

    /**
     * 4.0.76：离线模型生成的私有歌词回退。当同目录 .lrc / 全盘 .lrc / 内嵌歌词都没有时，
     * 把私有目录里的 AI 歌词转成 App 原生 LyricsRepository$Line 列表，让播放页歌词正常显示。
     */
    @SuppressWarnings({"unchecked", "rawtypes"})
    public static List<Object> aiLyrics(Object repo, Object song) {
        try {
            if (song == null) return null;
            android.content.Context appCtx = AppCtxProvider.app();
            if (appCtx == null) appCtx = CyrActivityRef.context();
            if (appCtx == null || !CyrLyricsAiStore.isPlayerShowEnabled(appCtx)
                    || !CyrLyricsAiStore.isAiEnabled(appCtx)) return null;
            String title = null, path = null, artist = null;
            try { title = (String) song.getClass().getMethod("getTitle").invoke(song); } catch (Throwable ignored) { }
            try { path = (String) song.getClass().getMethod("getPath").invoke(song); } catch (Throwable ignored) { }
            try { artist = (String) song.getClass().getMethod("getArtist").invoke(song); } catch (Throwable ignored) { }
            long durationMs = 0L;
            try {
                Object dm = song.getClass().getMethod("getDurationMs").invoke(song);
                if (dm instanceof Number) durationMs = ((Number) dm).longValue();
            } catch (Throwable ignored) { }
            List<Object> out = buildAiLyrics(appCtx, path, title, artist, durationMs);
            if (out == null) {
                // 4.0.84：播放页没有可显示歌词时，若后台空闲则自动优先解析当前这一首（不覆盖全量扫描进度）
                try {
                    if (path != null && path.length() > 0) {
                        CyrLyricsAiEngine.requestSong(appCtx, path, title, artist, durationMs);
                    }
                } catch (Throwable ignored) { }
            }
            return out;
        } catch (Throwable ignored) { }
        return null;
    }

    /**
     * 4.0.84：播放页歌词面板专用兜底。lyrics 列表为空时，直接用特效总线里已经验证可用的当前歌曲
     * path/title 读取 AI 私有歌词，绕开 LyricsRepository/produceState 的异常或缓存分支，
     * 保证「特效能显示 AI 歌词时，播放页歌词文字也一定能显示」。
     *
     * 4.0.85 修复进度变动歌词消失：LyricsPanel(List, long positionMs, String, Modifier) 的 long 参数是
     * 当前播放进度（毫秒），不是歌曲 id。4.0.84 误把它当 songId 与特效总线 songId 比较：进度为 0 时
     * 条件放行所以开头能显示，进度一旦 >0 就判定不匹配并返回空列表，导致歌词在进度条变动瞬间消失。
     * 这里不再用播放进度做歌曲身份判断，空列表时始终按特效总线当前歌曲读取 AI 歌词。
     * @param positionMs 当前播放进度（毫秒）；保留参数只为兼容 smali 调用签名，不参与过滤
     * @return 非 null 列表；已有普通歌词时原样返回 current
     */
    @SuppressWarnings({"unchecked", "rawtypes"})
    public static List<Object> aiLyricsForPanel(List current, long positionMs) {
        try {
            if (current != null && !current.isEmpty()) return current;
            android.content.Context appCtx = AppCtxProvider.app();
            if (appCtx == null) appCtx = CyrActivityRef.context();
            if (appCtx == null || !CyrLyricsAiStore.isPlayerShowEnabled(appCtx)
                    || !CyrLyricsAiStore.isAiEnabled(appCtx)) return new ArrayList<Object>();
            String path = CyrLyricFxBus.path();
            String title = CyrLyricFxBus.title();
            if (path == null || path.length() == 0) return new ArrayList<Object>();
            List<Object> out = buildAiLyrics(appCtx, path, title, "", 0L);
            if (out == null) {
                try { CyrLyricsAiEngine.requestSong(appCtx, path, title, "", 0L); } catch (Throwable ignored) { }
                return new ArrayList<Object>();
            }
            return out;
        } catch (Throwable ignored) {
            return new ArrayList<Object>();
        }
    }

    /** 读取 AI 私有歌词并转成播放页 LyricsRepository.Line 列表；无歌词返回 null。 */
    @SuppressWarnings({"unchecked", "rawtypes"})
    private static List<Object> buildAiLyrics(android.content.Context appCtx, String path,
                                              String title, String artist, long durationMs) {
        try {
            // 4.0.80：索引被旧版清空的歌曲，播放页读取前按当前路径/歌名/歌手/时长自动从残留私有 LRC 恢复索引
            try {
                if (path != null && path.length() > 0) {
                    CyrLyricsAiStore.recoverForSong(appCtx, path, title, artist, durationMs);
                }
            } catch (Throwable ignored) { }
            List<CyrLyricFxLyrics.Line> lines = CyrLyricsAiStore.loadLines(appCtx, path, title);
            if (lines == null || lines.isEmpty()) return null;
            // 4.0.79：AI 歌词进入播放页前先做防御性清洗——按时间排序、过滤空行/负时间戳、
            // 合并同一时间戳的重复行、限制最大行数，避免异常/超长列表让 Compose 歌词面板崩溃。
            List<CyrLyricFxLyrics.Line> clean = new ArrayList<CyrLyricFxLyrics.Line>(lines.size());
            for (CyrLyricFxLyrics.Line l : lines) {
                if (l == null) continue;
                long at = l.atMs;
                if (at < 0L || at > 24L * 60L * 60L * 1000L) continue;
                String txt = l.text == null ? "" : l.text.trim();
                if (txt.length() == 0) continue;
                if (txt.length() > 500) txt = txt.substring(0, 500);
                clean.add(new CyrLyricFxLyrics.Line(at, txt));
            }
            if (clean.isEmpty()) return null;
            java.util.Collections.sort(clean, new java.util.Comparator<CyrLyricFxLyrics.Line>() {
                @Override public int compare(CyrLyricFxLyrics.Line a, CyrLyricFxLyrics.Line b) {
                    return Long.compare(a.atMs, b.atMs);
                }
            });
            List<CyrLyricFxLyrics.Line> merged = new ArrayList<CyrLyricFxLyrics.Line>();
            for (CyrLyricFxLyrics.Line l : clean) {
                if (!merged.isEmpty()) {
                    CyrLyricFxLyrics.Line last = merged.get(merged.size() - 1);
                    if (last.atMs == l.atMs) {
                        if (!last.text.equals(l.text)) {
                            merged.set(merged.size() - 1,
                                    new CyrLyricFxLyrics.Line(last.atMs, last.text + " " + l.text));
                        }
                        continue;
                    }
                }
                merged.add(l);
                if (merged.size() >= 500) break;
            }
            List out = new ArrayList(merged.size());
            for (CyrLyricFxLyrics.Line l : merged) {
                try {
                    out.add(new LyricsRepository.Line(l.atMs, l.text == null ? "" : l.text));
                } catch (Throwable ignored) { }
            }
            return out.isEmpty() ? null : out;
        } catch (Throwable ignored) {
            return null;
        }
    }

    /** 列表是否包含至少一行有效歌词（null/空列表都算没有）。 */
    public static boolean hasLines(Object list) {
        try { return list instanceof List && !((List<?>) list).isEmpty(); }
        catch (Throwable ignored) { return false; }
    }

    // ===== 4.0.76：播放页歌词自动刷新信号 =====
    // NowPlayingScreen 的 produceState 以「歌曲 id | 信号版本」为 key；当后台 AI 解析完成当前正在播放的歌曲时，
    // 更新这个 Compose SnapshotState 触发重组并重新读取 LyricsRepository.lines()，无需切换歌曲即可显示新歌词。
    private static final AtomicLong AI_SEQ = new AtomicLong(0L);
    private static volatile MutableState<Long> AI_SIGNAL;

    private static MutableState<Long> aiSignal() {
        MutableState<Long> s = AI_SIGNAL;
        if (s != null) return s;
        synchronized (CyrLrcBridge.class) {
            s = AI_SIGNAL;
            if (s == null) {
                try {
                    s = SnapshotStateKt.mutableStateOf(Long.valueOf(0L),
                            SnapshotStateKt.structuralEqualityPolicy());
                } catch (Throwable ignored) { s = null; }
                if (s != null) AI_SIGNAL = s;
            }
        }
        return s;
    }

    /** 供 NowPlayingScreen 的 produceState 使用：读取 Compose 状态得到随 AI 歌词更新变化的 key。 */
    public static Object lyricsKey(Object base) {
        try {
            MutableState<Long> s = aiSignal();
            long v = AI_SEQ.get();
            if (s != null) {
                Long cur = s.getValue();
                if (cur != null) v = cur;
            }
            return (base == null ? "null" : String.valueOf(base)) + "|ai" + v;
        } catch (Throwable ignored) {
            return base == null ? "null" : String.valueOf(base);
        }
    }

    /** AI 后台生成完某首歌歌词后调用：无条件通知播放页重新加载歌词（不再依赖歌名/路径匹配，避免大小写/别名差异漏刷新）。 */
    public static void notifyAiLyricsReady(String title, List<String> paths) {
        try {
            clearRepoCache();
            final long n = AI_SEQ.incrementAndGet();
            Runnable apply = new Runnable() {
                @Override public void run() {
                    MutableState<Long> s = aiSignal();
                    if (s != null) {
                        try { s.setValue(Long.valueOf(n)); } catch (Throwable ignored) { }
                    }
                }
            };
            try {
                if (Looper.myLooper() == Looper.getMainLooper()) apply.run();
                else new Handler(Looper.getMainLooper()).post(apply);
            } catch (Throwable ignored) {
                apply.run();
            }
        } catch (Throwable ignored) { }
    }

    /** 强制播放页重新读取歌词（设置开关变化时用）。 */
    private static void bumpSignalAlways() {
        try {
            final long n = AI_SEQ.incrementAndGet();
            Runnable apply = new Runnable() {
                @Override public void run() {
                    MutableState<Long> s = aiSignal();
                    if (s != null) {
                        try { s.setValue(Long.valueOf(n)); } catch (Throwable ignored) { }
                    }
                }
            };
            try {
                if (Looper.myLooper() == Looper.getMainLooper()) apply.run();
                else new Handler(Looper.getMainLooper()).post(apply);
            } catch (Throwable ignored) {
                apply.run();
            }
        } catch (Throwable ignored) { }
    }

    private static void clearRepoCache() {
        try {
            Object app = AppCtxProvider.app();
            if (app != null) {
                try {
                    Object container = app.getClass().getMethod("getContainer").invoke(app);
                    Object repo = container.getClass().getMethod("getLyrics").invoke(container);
                    try {
                        java.lang.reflect.Field f = repo.getClass().getDeclaredField("cache");
                        f.setAccessible(true);
                        Object cache = f.get(repo);
                        if (cache instanceof android.util.LruCache) {
                            ((android.util.LruCache<?, ?>) cache).evictAll();
                        }
                    } catch (Throwable ignored) { }
                } catch (Throwable ignored) { }
            }
        } catch (Throwable ignored) { }
    }

    /**
     * 设置页切换「播放页显示 AI 歌词」后调用：
     * 清掉当前歌曲的 LyricsRepository 内存缓存并触发播放页重组重新读取（无需重启/切歌）。
     */
    public static void refreshPlayerLyricsForToggle() {
        try {
            Object app = AppCtxProvider.app();
            if (app != null) {
                try {
                    Object container = app.getClass().getMethod("getContainer").invoke(app);
                    Object repo = container.getClass().getMethod("getLyrics").invoke(container);
                    try {
                        java.lang.reflect.Field f = repo.getClass().getDeclaredField("cache");
                        f.setAccessible(true);
                        Object cache = f.get(repo);
                        if (cache instanceof android.util.LruCache) {
                            ((android.util.LruCache<?, ?>) cache).evictAll();
                        }
                    } catch (Throwable ignored) { }
                    try {
                        repo.getClass().getMethod("invalidate", long.class)
                                .invoke(repo, CyrLyricFxBus.currentSongId());
                    } catch (Throwable ignored) { }
                } catch (Throwable ignored) { }
            }
            bumpSignalAlways();
        } catch (Throwable ignored) { }
    }
}
