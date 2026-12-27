package com.cyril.app;

import android.os.SystemClock;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * 4.0.69：播放页歌词特效的实时状态总线。
 * 由 PlaybackManager.publish(Player) 每 50ms 写入一次（显示出来的那首歌的 songId/路径/标题 +
 * 播放位置/暂停状态/时长），CyrLyricFxView 只读这里，不改播放器任何逻辑。
 *
 * 4.0.70：新增 App 歌词页同源歌词桥接（LyricsRepository.lines 的返回值）。
 * 这样无论歌词来自 .lrc、CYL/FLAC/MP3 内嵌还是 content:// 歌曲，只要歌词页能显示，
 * 特效就使用同一份带时间轴的歌词，不再重复踩路径解析的坑。
 */
public final class CyrLyricFxBus {
    private static volatile long songId;
    private static volatile long positionMs;
    private static volatile boolean playing;
    private static volatile long durationMs;
    private static volatile String path = "";
    private static volatile String title = "";
    private static volatile long updatedAtElapsed;

    private static final int APP_LYRICS_MAX = 12;
    private static final class AppEntry {
        long songId;
        String path;
        List<CyrLyricFxLyrics.Line> lines;
    }
    private static final LinkedHashMap<String, AppEntry> APP_LYRICS =
            new LinkedHashMap<>(16, 0.75f, true);
    private static volatile int appLyricsVersion = 0;

    private CyrLyricFxBus() { }

    public static long currentSongId() {
        return songId;
    }

    public static String currentPath() {
        String p = path;
        return p == null ? "" : p;
    }

    public static String currentTitle() {
        String t = title;
        return t == null ? "" : t;
    }

    public static synchronized void update(long id, long pos, boolean isPlaying, long dur,
                                           String songPath, String songTitle) {
        songId = id;
        positionMs = pos < 0 ? 0 : pos;
        playing = isPlaying;
        durationMs = dur < 0 ? 0 : dur;
        path = songPath == null ? "" : songPath;
        title = songTitle == null ? "" : songTitle;
        updatedAtElapsed = SystemClock.elapsedRealtime();
    }

    /**
     * 4.0.70：由 App 歌词页 LyricsRepository.lines 的返回值同步过来（song 对象反射取 id 与 path）。
     * repoLines 是 List&lt;LyricsRepository$Line&gt;（atMs + text），用反射转换，避免编译期依赖。
     * 任何异常都吞掉，绝不影响歌词页本身。
     */
    public static void setAppLyricsFromSong(Object song, Object repoLines) {
        try {
            if (song == null || !(repoLines instanceof List)) return;
            long id = 0L;
            String songPath = "";
            try {
                Class<?> sc = song.getClass();
                Object idv = sc.getMethod("getId").invoke(song);
                if (idv instanceof Long) id = (Long) idv;
                Object pv = sc.getMethod("getPath").invoke(song);
                if (pv instanceof String) songPath = (String) pv;
            } catch (Throwable ignored) { }
            List<?> src = (List<?>) repoLines;
            if (src.isEmpty()) return;
            List<CyrLyricFxLyrics.Line> out = new ArrayList<>(src.size());
            for (int i = 0; i < src.size(); i++) {
                Object o = src.get(i);
                if (o == null) continue;
                long at = 0L;
                String txt = "";
                try {
                    Class<?> cls = o.getClass();
                    Method mAt = cls.getMethod("getAtMs");
                    Method mText = cls.getMethod("getText");
                    Object av = mAt.invoke(o);
                    Object tv = mText.invoke(o);
                    if (av instanceof Long) at = (Long) av;
                    if (tv instanceof String) txt = (String) tv;
                } catch (Throwable ignored) {
                    continue;
                }
                out.add(new CyrLyricFxLyrics.Line(at, txt));
            }
            if (out.isEmpty()) return;
            Collections.sort(out, new Comparator<CyrLyricFxLyrics.Line>() {
                @Override public int compare(CyrLyricFxLyrics.Line a, CyrLyricFxLyrics.Line b) {
                    return Long.compare(a.atMs, b.atMs);
                }
            });
            AppEntry e = new AppEntry();
            e.songId = id;
            e.path = songPath == null ? "" : songPath;
            e.lines = out;
            String key = (e.path.length() > 0 ? e.path : "#" + id);
            synchronized (APP_LYRICS) {
                APP_LYRICS.put(key, e);
                if (APP_LYRICS.size() > APP_LYRICS_MAX) {
                    Iterator<Map.Entry<String, AppEntry>> it = APP_LYRICS.entrySet().iterator();
                    if (it.hasNext()) {
                        it.next();
                        it.remove();
                    }
                }
            }
            appLyricsVersion++;
        } catch (Throwable ignored) {
        }
    }

    /** 4.0.71：App 内保存/修改歌词时（LyricsRepository.invalidate）立刻清掉这首歌的旧歌词缓存。 */
    public static void invalidateAppLyricsById(long id) {
        try {
            boolean changed = false;
            synchronized (APP_LYRICS) {
                Iterator<Map.Entry<String, AppEntry>> it = APP_LYRICS.entrySet().iterator();
                while (it.hasNext()) {
                    AppEntry e = it.next().getValue();
                    if (e != null && e.songId == id) {
                        it.remove();
                        changed = true;
                    }
                }
            }
            if (changed) appLyricsVersion++;
        } catch (Throwable ignored) {
        }
    }

    /** 4.0.71：按歌曲 id / 路径清掉 App 歌词桥缓存（保留其他歌的预取缓存）。 */
    public static void invalidateAppLyrics(long id, String path) {
        try {
            boolean changed = false;
            String p = path == null ? "" : path;
            synchronized (APP_LYRICS) {
                if (p.length() > 0) {
                    AppEntry e = APP_LYRICS.get(p);
                    if (e != null) {
                        APP_LYRICS.remove(p);
                        changed = true;
                    }
                }
                if (id != 0L) {
                    Iterator<Map.Entry<String, AppEntry>> it = APP_LYRICS.entrySet().iterator();
                    while (it.hasNext()) {
                        AppEntry e = it.next().getValue();
                        if (e != null && e.songId == id) {
                            it.remove();
                            changed = true;
                        }
                    }
                }
            }
            if (changed) appLyricsVersion++;
        } catch (Throwable ignored) {
        }
    }

    public static List<CyrLyricFxLyrics.Line> appLyricsFor(long id, String path) {
        String p = path == null ? "" : path;
        synchronized (APP_LYRICS) {
            if (p.length() > 0) {
                AppEntry e = APP_LYRICS.get(p);
                if (e != null && e.lines != null && !e.lines.isEmpty()) return e.lines;
            }
            if (id != 0L) {
                for (AppEntry e : APP_LYRICS.values()) {
                    if (e != null && e.songId == id && e.lines != null && !e.lines.isEmpty()) {
                        return e.lines;
                    }
                }
            }
        }
        return Collections.emptyList();
    }

    public static int appLyricsVersion() {
        return appLyricsVersion;
    }

    public static long songId() { return songId; }
    public static long positionMs() { return positionMs; }

    /** 4.0.72：两次 publish（50ms）之间做线性外推，减少特效相对歌词的滞后感。 */
    public static long estimatedPositionMs() {
        long pos = positionMs;
        if (playing) {
            long dt = SystemClock.elapsedRealtime() - updatedAtElapsed;
            if (dt > 0 && dt < 160) pos += dt;
        }
        long dur = durationMs;
        if (dur > 0 && pos > dur) pos = dur;
        return pos;
    }
    public static boolean isPlaying() { return playing; }
    public static long durationMs() { return durationMs; }
    public static String path() { return path; }
    public static String title() { return title; }

    public static boolean isFresh(long maxAgeMs) {
        long t = updatedAtElapsed;
        if (t <= 0) return false;
        return SystemClock.elapsedRealtime() - t <= maxAgeMs;
    }
}