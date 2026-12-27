package com.cyril.app;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * 4.0.74：AI 识别歌词的私有存储与索引。
 * 生成结果只保存在 App 私有目录 files/cyr_ai_lyrics（不写入音乐文件、不进媒体库），
 * 用于触发歌词特效，并可在标签页导出为 LRC 到 Download/CyrilMusic。
 * 索引按歌曲路径哈希 + 歌名/歌手去重键映射到同一个 LRC 文件，实现重复歌曲自动去重。
 */
public final class CyrLyricsAiStore {
    public static final String DIR_NAME = "cyr_ai_lyrics";
    private static final String INDEX_NAME = "index.tsv";
    private static final String NONE = "-";

    public static final class Rec {
        public String pathHash;
        public String dedupeHash;
        public String titleKey;
        public String lrcName;
        /** 4.0.80：生成该歌词的引擎/模型版本；升级时可只重做旧版本条目，不先清空索引导致旧歌看不到歌词。 */
        public String ver;
    }

    /** 4.0.80：当前歌词模型（Whisper small）对应的引擎版本标记。 */
    public static final String ENGINE_VER = "small-4.0.81";

    /** 供引擎做索引恢复使用的歌曲信息（不依赖引擎内部 Track 类）。 */
    public static final class TrackInfo {
        public String path;
        public String title;
        public String artist;
        public long durationMs;
        public TrackInfo(String path, String title, String artist, long durationMs) {
            this.path = path;
            this.title = title;
            this.artist = artist;
            this.durationMs = durationMs;
        }
    }

    private static final class Index {
        final Map<String, Rec> byPath = new HashMap<>();
        final Map<String, String> byTitle = new HashMap<>();
        final Map<String, String> byDedupe = new HashMap<>();
        final List<Rec> rows = new ArrayList<>();
        long stamp = -1L;
        long size = -1L;
    }

    private static Index CACHE;

    // 4.0.77：播放页是否回退显示 AI 私有歌词（设置页开关，默认开启）
    private static final String PREF_NAME = "cyr_ai_lyrics_engine";
    private static final String K_PLAYER_SHOW = "show_ai_lyrics_in_player";
    /** 4.0.86：AI 歌词识别总开关（关闭后不自动扫描/单曲解析、不读取 AI 歌词，并停止后台任务释放模型内存） */
    private static final String K_AI_ENABLED = "ai_lyrics_enabled";

    private CyrLyricsAiStore() { }

    public static boolean isAiEnabled(Context c) {
        if (c == null) return true;
        try {
            return c.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE)
                    .getBoolean(K_AI_ENABLED, true);
        } catch (Throwable ignored) {
            return true;
        }
    }

    public static void setAiEnabled(Context c, boolean on) {
        if (c == null) return;
        try {
            c.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE)
                    .edit().putBoolean(K_AI_ENABLED, on).apply();
        } catch (Throwable ignored) { }
    }

    public static boolean isPlayerShowEnabled(Context c) {
        if (c == null) return true;
        try {
            return c.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE)
                    .getBoolean(K_PLAYER_SHOW, true);
        } catch (Throwable ignored) {
            return true;
        }
    }

    public static void setPlayerShowEnabled(Context c, boolean on) {
        if (c == null) return;
        try {
            c.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE)
                    .edit().putBoolean(K_PLAYER_SHOW, on).apply();
        } catch (Throwable ignored) { }
    }

    public static File dir(Context c) {
        File d = new File(c.getFilesDir(), DIR_NAME);
        if (!d.exists()) d.mkdirs();
        return d;
    }

    private static File indexFile(Context c) {
        return new File(dir(c), INDEX_NAME);
    }

    public static String sha1(String s) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] b = md.digest((s == null ? "" : s).getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte x : b) sb.append(String.format(Locale.ROOT, "%02x", x & 0xFF));
            return sb.toString();
        } catch (Throwable t) {
            return Integer.toHexString(String.valueOf(s).hashCode());
        }
    }

    public static String norm(String s) {
        return CyrLrcScanner.normalizeKey(s == null ? "" : s);
    }

    public static String titleKey(String title) {
        return norm(title);
    }

    public static String pathHash(String path) {
        String p = path == null ? "" : path;
        try { p = new File(p).getAbsolutePath(); } catch (Throwable ignored) { }
        return sha1("path:" + p);
    }

    public static String dedupeKey(String title, String artist, long durationMs, String path) {
        String t = norm(title);
        String base = "";
        if (path != null) {
            String n = new File(path).getName();
            int dot = n.lastIndexOf('.');
            base = norm(dot > 0 ? n.substring(0, dot) : n);
        }
        if (t.length() == 0) t = base;
        String a = norm(artist);
        if (t.length() == 0) t = "unknown";
        if (a.length() > 0) return sha1("song:" + t + "|" + a);
        long bucket = durationMs > 0 ? (durationMs + 1500L) / 3000L : -1L;
        return sha1("song:" + t + "|" + bucket);
    }

    private static String cleanField(String s) {
        if (s == null) return "";
        return s.replace('\t', ' ').replace('\n', ' ').replace('\r', ' ').trim();
    }

    private static synchronized Index readIndex(Context c) {
        File f = indexFile(c);
        long mtime = f.isFile() ? f.lastModified() : 0L;
        long len = f.isFile() ? f.length() : 0L;
        Index idx = CACHE;
        if (idx != null && idx.stamp == mtime && idx.size == len) return idx;
        idx = new Index();
        idx.stamp = mtime;
        idx.size = len;
        if (f.isFile()) {
            try {
                String text = new String(readAll(f), StandardCharsets.UTF_8);
                String[] rows = text.split("\n", -1);
                for (String row : rows) {
                    if (row == null || row.length() == 0) continue;
                    String[] p = row.split("\t", -1);
                    if (p.length < 4) continue;
                    Rec r = new Rec();
                    r.pathHash = p[0];
                    r.dedupeHash = p[1];
                    r.titleKey = p[2];
                    r.lrcName = p[3];
                    r.ver = p.length >= 5 ? p[4] : "";
                    idx.rows.add(r);
                    idx.byPath.put(r.pathHash, r);
                    if (r.titleKey.length() > 0) idx.byTitle.put(r.titleKey, r.lrcName);
                    if (r.dedupeHash.length() > 0) idx.byDedupe.put(r.dedupeHash, r.lrcName);
                }
            } catch (Throwable ignored) { }
        }
        CACHE = idx;
        return idx;
    }

    private static void writeIndex(Context c, Index idx) throws Exception {
        StringBuilder sb = new StringBuilder();
        for (Rec r : idx.rows) {
            sb.append(r.pathHash).append('\t').append(r.dedupeHash).append('\t')
                    .append(r.titleKey).append('\t').append(r.lrcName).append('\t')
                    .append(r.ver == null ? "" : r.ver).append('\n');
        }
        File f = indexFile(c);
        File tmp = new File(dir(c), INDEX_NAME + ".tmp");
        try (FileOutputStream os = new FileOutputStream(tmp)) {
            os.write(sb.toString().getBytes(StandardCharsets.UTF_8));
        }
        if (f.exists()) f.delete();
        if (!tmp.renameTo(f)) throw new Exception("写入歌词索引失败");
        CACHE = null;
    }

    private static byte[] readAll(File f) throws Exception {
        try (FileInputStream in = new FileInputStream(f)) {
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int r;
            while ((r = in.read(buf)) > 0) bo.write(buf, 0, r);
            return bo.toByteArray();
        }
    }

    /** 去掉歌名开头的曲目序号（如 "02.西西里" → "西西里"），便于匹配用元数据标题生成的旧歌词文件。 */
    private static String stripTrackNo(String s) {
        if (s == null) return "";
        String x = s.trim();
        int i = 0;
        while (i < x.length() && x.charAt(i) >= '0' && x.charAt(i) <= '9') i++;
        if (i > 0 && i <= 3) {
            int j = i;
            while (j < x.length()) {
                char ch = x.charAt(j);
                if (ch == '.' || ch == ' ' || ch == '_' || ch == '-' || ch == '\u3001' || ch == ')' || ch == '\uff09' || ch == '\u3002') j++;
                else break;
            }
            if (j < x.length()) {
                String rest = x.substring(j).trim();
                if (rest.length() > 0) return rest;
            }
        }
        return x;
    }

    private static String baseKeyOfTitle(String title, String path) {
        try {
            String src = path == null ? "" : new File(path).getName();
            int dot = src.lastIndexOf('.');
            String base = dot > 0 ? src.substring(0, dot) : src;
            if (base.length() > 0) return norm(base);
        } catch (Throwable ignored) { }
        return norm(title);
    }

    private static boolean titleMatch(String a, String b) {
        if (a == null || b == null) return false;
        if (a.length() < 2 || b.length() < 2) return false;
        return a.equals(b) || a.contains(b) || b.contains(a);
    }

    /** 在索引所有行里找 titleKey 匹配且对应 .lrc 文件仍存在的真实歌词（跳过 NONE）。 */
    private static Rec findValidRowByTitle(Index idx, String tk, String base, Context c) {
        if (idx == null) return null;
        File d = dir(c);
        for (int pass = 0; pass < 2; pass++) {
            for (Rec row : idx.rows) {
                if (row == null || row.lrcName == null || row.lrcName.length() == 0 || NONE.equals(row.lrcName)) continue;
                String k = row.titleKey;
                if (k == null || k.length() < 2) continue;
                boolean hit = pass == 0
                        ? (k.equals(tk) || k.equals(base))
                        : (titleMatch(k, tk) || titleMatch(k, base));
                if (!hit) continue;
                File f = new File(d, row.lrcName);
                if (f.isFile() && f.length() > 1) return row;
            }
        }
        return null;
    }

    /**
     * 4.0.84：为恢复旧私有 LRC 生成候选文件名：兼容元数据标题/文件名、去掉曲目序号、空歌手、
     * 有时长/无时长等多种去重键，解决旧版本用全盘枚举或不同元数据生成时文件名不一致的问题。
     */
    private static void addRecoverCandidates(List<String> cand, String title, String artist, long durationMs, String path) {
        if (cand == null) return;
        java.util.LinkedHashSet<String> titles = new java.util.LinkedHashSet<>();
        String tt = title == null ? "" : title.trim();
        if (tt.length() > 0) { titles.add(tt); titles.add(stripTrackNo(tt)); }
        try {
            String src = path == null ? "" : new File(path).getName();
            int dot = src.lastIndexOf('.');
            String base = dot > 0 ? src.substring(0, dot) : src;
            if (base.length() > 0) { titles.add(base); titles.add(stripTrackNo(base)); }
        } catch (Throwable ignored) { }
        String aa = artist == null ? "" : artist.trim();
        if ("<unknown>".equalsIgnoreCase(aa)) aa = "";
        java.util.LinkedHashSet<String> artists = new java.util.LinkedHashSet<>();
        artists.add(aa);
        artists.add("");
        for (String t : titles) {
            String nt = norm(t);
            if (nt.length() == 0) continue;
            for (String a : artists) {
                cand.add(dedupeKey(t, a, durationMs, path) + ".lrc");
                if (durationMs > 0) cand.add(dedupeKey(t, a, 0L, path) + ".lrc");
            }
            String sha = sha1(nt) + ".lrc";
            if (!cand.contains(sha)) cand.add(sha);
        }
    }

    /** 查找某首歌（路径优先；同歌名/歌手兜底）对应的私有 LRC 文件；无歌词或未解析返回 null。 */
    public static File findLrcFile(Context c, String path, String title) {
        if (c == null) return null;
        try {
            Index idx = readIndex(c);
            Rec r = idx.byPath.get(pathHash(path));
            // 4.0.78：旧索引里同一路径可能残留“无歌词(-)”；不要直接返回空，继续尝试标题/去重兜底
            if (r != null && (r.lrcName == null || NONE.equals(r.lrcName))) r = null;
            if (r == null && path != null && path.length() > 0) {
                try {
                    String cp = new File(path).getCanonicalPath();
                    if (!cp.equals(new File(path).getAbsolutePath())) {
                        Rec rc = idx.byPath.get(pathHash(cp));
                        if (rc != null && rc.lrcName != null && !NONE.equals(rc.lrcName)) r = rc;
                    }
                } catch (Throwable ignored) { }
            }
            if (r == null) {
                String tk = titleKey(title);
                if (tk.length() > 0) {
                    String fn = idx.byTitle.get(tk);
                    if (fn == null) {
                        // 也允许按歌曲文件名的归一化名称匹配
                        File src = new File(path == null ? "" : path);
                        String n = src.getName();
                        int dot = n.lastIndexOf('.');
                        String base = norm(dot > 0 ? n.substring(0, dot) : n);
                        fn = idx.byTitle.get(base);
                    }
                    if (fn == null && tk.length() >= 2) {
                        // 歌名含 _plus / 版本后缀 / 元数据标题与文件名不一致时，做一次包含匹配兜底
                        try {
                            for (Map.Entry<String, String> en : idx.byTitle.entrySet()) {
                                String k = en.getKey();
                                if (k == null || k.length() < 2) continue;
                                if (k.contains(tk) || tk.contains(k)) { fn = en.getValue(); break; }
                            }
                        } catch (Throwable ignored) { }
                    }
                    if (fn != null) r = new Rec();
                    else return null;
                    if (r != null && r.lrcName == null) r.lrcName = fn;
                } else {
                    // 按元数据歌名没命中时，再用文件名归一化名称在 byTitle 里找（含包含匹配）
                    File src = new File(path == null ? "" : path);
                    String n = src.getName();
                    int dot = n.lastIndexOf('.');
                    String base = norm(dot > 0 ? n.substring(0, dot) : n);
                    String fn = base.length() > 0 ? idx.byTitle.get(base) : null;
                    if (fn == null && base.length() >= 2) {
                        try {
                            for (Map.Entry<String, String> en : idx.byTitle.entrySet()) {
                                String k = en.getKey();
                                if (k == null || k.length() < 2) continue;
                                if (k.contains(base) || base.contains(k)) { fn = en.getValue(); break; }
                            }
                        } catch (Throwable ignored) { }
                    }
                    if (fn == null) return null;
                    r = new Rec();
                    r.lrcName = fn;
                }
            }
            if (r == null || r.lrcName == null || r.lrcName.length() == 0 || NONE.equals(r.lrcName)) {
                // 4.0.84：索引里该路径/歌名被后来误判的“无歌词(-)”覆盖，但私有目录仍留有以前生成的
                // 同名歌词时，扫描其他 titleKey 匹配且文件存在的真实歌词，避免以前解析过的歌一直显示暂无歌词。
                Rec alt = findValidRowByTitle(idx, titleKey(title), baseKeyOfTitle(title, path), c);
                if (alt != null) r = alt;
            }
            if (r == null || r.lrcName == null || r.lrcName.length() == 0 || NONE.equals(r.lrcName)) return null;
            File f = new File(dir(c), r.lrcName);
            return f.isFile() && f.length() > 1 ? f : null;
        } catch (Throwable t) {
            return null;
        }
    }

    public static String readLrcText(Context c, String path, String title) {
        File f = findLrcFile(c, path, title);
        if (f == null) return null;
        try {
            return new String(readAll(f), StandardCharsets.UTF_8);
        } catch (Throwable t) {
            return null;
        }
    }

    public static List<CyrLyricFxLyrics.Line> loadLines(Context c, String path, String title) {
        // 4.0.86：AI 歌词识别总开关关闭时，播放页/歌词特效都不再读取私有 AI 歌词
        if (c == null || !isAiEnabled(c)) return new ArrayList<>();
        String text = readLrcText(c, path, title);
        if (text == null || text.length() == 0) return new ArrayList<>();
        try { return CyrLyricFxLyrics.parseLrc(text); }
        catch (Throwable t) { return new ArrayList<>(); }
    }

    /** 判断某路径是否已处理过（有生成歌词，或已确认纯音乐/无歌词）。 */
    public static boolean isProcessed(Context c, String path) {
        try {
            Index idx = readIndex(c);
            Rec r = idx.byPath.get(pathHash(path));
            if (r == null) return false;
            if (NONE.equals(r.lrcName)) return true;
            File f = new File(dir(c), r.lrcName);
            return f.isFile() && f.length() > 1;
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean hasGeneratedLyrics(Context c, String path, String title) {
        return findLrcFile(c, path, title) != null;
    }

    /**
     * 4.0.80：该路径是否已经由当前版本的歌词模型处理过（含已确认无歌词）。
     * 升级/重新解析时用它跳过已完成的歌，避免每次重启都从头再来。
     */
    public static boolean isCurrentProcessed(Context c, String path) {
        try {
            Index idx = readIndex(c);
            Rec r = idx.byPath.get(pathHash(path));
            if (r == null || !ENGINE_VER.equals(r.ver)) return false;
            if (NONE.equals(r.lrcName)) return true;
            File f = new File(dir(c), r.lrcName);
            return f.isFile() && f.length() > 1;
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * 4.0.80：4.0.79 已经用 small 模型生成的索引行标记为当前版本（保留结果，不重复解析）。
     * 文件不存在/无歌词标记的条目不动，交给恢复或重新解析。
     */
    public static synchronized void markAllCurrent(Context c) {
        try {
            Index idx = readIndex(c);
            boolean changed = false;
            for (Rec r : idx.rows) {
                if (r == null || r.lrcName == null) continue;
                if (ENGINE_VER.equals(r.ver)) continue;
                boolean ok;
                if (NONE.equals(r.lrcName)) ok = true;
                else {
                    File f = new File(dir(c), r.lrcName);
                    ok = f.isFile() && f.length() > 1;
                }
                if (ok) { r.ver = ENGINE_VER; changed = true; }
            }
            if (changed) writeIndex(c, idx);
        } catch (Throwable ignored) { }
    }

    /**
     * 4.0.80：从残留的私有 LRC 文件恢复丢失的索引。
     * 4.0.79 升级时曾把旧索引行清空（但 LRC 文件仍在），导致以前解析过的歌曲看不到歌词；
     * 这里按当前曲库每首歌重新计算去重键并检查 <dedupeHash>.lrc 是否存在，恢复后可立即在播放页显示，
     * 恢复条目的版本标记留空，升级扫描时再用当前 small 模型重做覆盖。
     * @return 恢复的条目数
     */
    public static synchronized int recoverFromTracks(Context c, List<TrackInfo> tracks) {
        if (c == null || tracks == null || tracks.isEmpty()) return 0;
        int recovered = 0;
        try {
            Index idx = readIndex(c);
            boolean changed = false;
            File d = dir(c);
            for (TrackInfo t : tracks) {
                if (t == null || t.path == null || t.path.length() == 0) continue;
                String ph = pathHash(t.path);
                Rec old = idx.byPath.get(ph);
                if (old != null) {
                    if (old.lrcName != null && !NONE.equals(old.lrcName) && old.lrcName.length() > 0) {
                        File of = new File(d, old.lrcName);
                        if (of.isFile() && of.length() > 1) continue;
                    }
                    // 4.0.84：旧行是“无歌词(-)”时不再直接跳过，继续按候选文件名找残留的旧 LRC 恢复
                }
                String title = t.title == null ? "" : t.title;
                String artist = t.artist == null ? "" : t.artist;
                if ("<unknown>".equalsIgnoreCase(artist.trim())) artist = "";
                String dedupe = dedupeKey(title, artist, t.durationMs, t.path);
                java.util.List<String> cand = new ArrayList<>();
                addRecoverCandidates(cand, title, artist, t.durationMs, t.path);
                String found = null;
                for (String n : cand) {
                    if (n == null || n.length() <= 4) continue;
                    File f = new File(d, n);
                    if (f.isFile() && f.length() > 1) {
                        found = n;
                        if (n.endsWith(".lrc") && !n.equals(cand.get(0))) {
                            // 命中的是备用键：同步推导对应的真实去重键，避免之后重复解析同一文件
                            String base = n.substring(0, n.length() - 4);
                            if (base.length() == 40) dedupe = base;
                        }
                        break;
                    }
                }
                if (found == null) continue;
                Rec r = old;
                if (r == null) {
                    r = new Rec();
                    r.pathHash = ph;
                    idx.byPath.put(ph, r);
                    idx.rows.add(r);
                }
                r.dedupeHash = dedupe;
                r.titleKey = titleKey(title);
                r.lrcName = found;
                String ver = "";
                for (Rec x : idx.rows) {
                    if (x != null && x != r && found.equals(x.lrcName)
                            && x.ver != null && x.ver.length() > 0) { ver = x.ver; break; }
                }
                // 旧结果（可能是 base/tiny）版本标记留空，升级扫描时重做；重做前先保留可见
                r.ver = ver;
                if (r.titleKey.length() > 0) idx.byTitle.put(r.titleKey, found);
                idx.byDedupe.put(dedupe, found);
                recovered++;
                changed = true;
            }
            if (changed) writeIndex(c, idx);
        } catch (Throwable ignored) { }
        return recovered;
    }

    /**
     * 4.0.80：播放页按需恢复单首歌的旧索引（4.0.79 清空索引后，即使还没打开设置页触发扫描，也能立刻显示以前解析过的歌词）。
     * 恢复条目的版本标记为空，之后升级扫描会用 small 模型重做覆盖。
     */
    public static synchronized boolean recoverForSong(Context c, String path, String title,
                                                      String artist, long durationMs) {
        if (c == null || path == null || path.length() == 0) return false;
        try {
            Index idx = readIndex(c);
            String ph = pathHash(path);
            Rec old = idx.byPath.get(ph);
            File d = dir(c);
            if (old != null) {
                if (old.lrcName != null && !NONE.equals(old.lrcName) && old.lrcName.length() > 0) {
                    File of = new File(d, old.lrcName);
                    if (of.isFile() && of.length() > 1) return true;
                }
                // 4.0.84：旧行是“无歌词(-)”时不再直接 return，继续查找以前生成、仍留在私有目录的旧 LRC
            }
            String tt = title == null ? "" : title.trim();
            String aa = artist == null ? "" : artist.trim();
            if ("<unknown>".equalsIgnoreCase(aa)) aa = "";
            String dedupe = dedupeKey(tt, aa, durationMs, path);
            java.util.List<String> cand = new ArrayList<>();
            addRecoverCandidates(cand, tt, aa, durationMs, path);
            String found = null;
            for (String n : cand) {
                if (n == null || n.length() <= 4) continue;
                File f = new File(d, n);
                if (f.isFile() && f.length() > 1) {
                    found = n;
                    if (!n.equals(cand.get(0))) {
                        String base = n.substring(0, n.length() - 4);
                        if (base.length() == 40) dedupe = base;
                    }
                    break;
                }
            }
            if (found == null) return false;
            Rec r = old;
            if (r == null) {
                r = new Rec();
                r.pathHash = ph;
                idx.byPath.put(ph, r);
                idx.rows.add(r);
            }
            r.dedupeHash = dedupe;
            r.titleKey = titleKey(tt);
            r.lrcName = found;
            String ver = "";
            for (Rec x : idx.rows) {
                if (x != null && x != r && found.equals(x.lrcName)
                        && x.ver != null && x.ver.length() > 0) { ver = x.ver; break; }
            }
            r.ver = ver;
            if (r.titleKey.length() > 0) idx.byTitle.put(r.titleKey, found);
            idx.byDedupe.put(dedupe, found);
            writeIndex(c, idx);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** 某个「歌名+歌手」去重键是否已有处理结果；返回 LRC 文件名、NONE（已确认无歌词）或 null（未处理）。 */
    public static String lrcNameForDedupe(Context c, String dedupeHash) {
        if (c == null || dedupeHash == null || dedupeHash.length() == 0) return null;
        try {
            Index idx = readIndex(c);
            String n = idx.byDedupe.get(dedupeHash);
            if (n == null || n.length() == 0) return null;
            if (NONE.equals(n)) return NONE;
            File f = new File(dir(c), n);
            return f.isFile() && f.length() > 1 ? n : null;
        } catch (Throwable t) {
            return null;
        }
    }

    /** 把新增的重复副本路径直接指向已有的私有 LRC（不再重复解析）。 */
    public static synchronized void linkExisting(Context c, String dedupeHash, String path, String title, String lrcName) {
        if (c == null || path == null || lrcName == null) return;
        try {
            Index idx = readIndex(c);
            String ph = pathHash(path);
            Rec r = idx.byPath.get(ph);
            if (r == null) {
                r = new Rec();
                r.pathHash = ph;
                idx.byPath.put(ph, r);
                idx.rows.add(r);
            }
            r.dedupeHash = dedupeHash == null ? "" : dedupeHash;
            r.titleKey = titleKey(title);
            r.lrcName = lrcName;
            // 4.0.80：优先沿用同 LRC 已有条目的版本标记；恢复出来的（无标记）仍保持为空，升级时会重做
            String ver = "";
            for (Rec x : idx.rows) {
                if (x != null && x.lrcName != null && x.lrcName.equals(lrcName)
                        && x.ver != null && x.ver.length() > 0) {
                    ver = x.ver;
                    break;
                }
            }
            r.ver = ver;
            if (r.titleKey.length() > 0) idx.byTitle.put(r.titleKey, lrcName);
            idx.byDedupe.put(r.dedupeHash, lrcName);
            writeIndex(c, idx);
        } catch (Throwable ignored) { }
    }

    public static String formatLrc(List<CyrLyricFxLyrics.Line> lines) {
        StringBuilder sb = new StringBuilder();
        for (CyrLyricFxLyrics.Line l : lines) {
            if (l == null) continue;
            long ms = Math.max(0L, l.atMs);
            long min = ms / 60000L;
            long sec = (ms / 1000L) % 60L;
            long cs = (ms % 1000L) / 10L;
            sb.append(String.format(Locale.ROOT, "[%02d:%02d.%02d]%s\n", min, sec, cs, l.text == null ? "" : l.text));
        }
        return sb.toString();
    }

    /**
     * 保存去重后的同一首歌的歌词，并为 groupPaths 中所有重复歌曲建立索引。
     * @return 写入的 LRC 文件名；lyrics 为空时写入无歌词标记并返回 null
     */
    public static synchronized String saveGenerated(Context c, String dedupeHash, List<String> groupPaths,
                                                    String title, List<CyrLyricFxLyrics.Line> lines) throws Exception {
        File d = dir(c);
        String lrcName;
        if (lines == null || lines.isEmpty()) {
            lrcName = NONE;
        } else {
            // dedupeHash 相同的歌曲沿用同一 LRC 文件名，实现去重共享
            String existing = null;
            try { existing = readIndex(c).byDedupe.get(dedupeHash); } catch (Throwable ignored) { }
            if (existing != null && existing.length() > 0 && !NONE.equals(existing)) lrcName = existing;
            else lrcName = (dedupeHash == null || dedupeHash.length() == 0 ? sha1(String.valueOf(title)) : dedupeHash) + ".lrc";
            File out = new File(d, lrcName);
            File tmp = new File(d, lrcName + ".tmp");
            try (FileOutputStream os = new FileOutputStream(tmp)) {
                os.write(formatLrc(lines).getBytes(StandardCharsets.UTF_8));
            }
            if (out.exists()) out.delete();
            if (!tmp.renameTo(out)) throw new Exception("写入私有歌词失败");
        }
        Index idx = readIndex(c);
        String tk = titleKey(title);
        // 如果此前已有同一去重键的 LRC，沿用旧文件名
        String useName = lrcName;
        if (!NONE.equals(lrcName)) {
            String old = idx.byDedupe.get(dedupeHash);
            if (old != null && old.length() > 0 && !NONE.equals(old)) useName = old;
        }
        for (String p : groupPaths) {
            String ph = pathHash(p);
            Rec r = idx.byPath.get(ph);
            if (r == null) {
                r = new Rec();
                r.pathHash = ph;
                idx.byPath.put(ph, r);
                idx.rows.add(r);
            }
            r.dedupeHash = dedupeHash;
            r.titleKey = tk;
            r.lrcName = useName;
            r.ver = ENGINE_VER;
        }
        if (tk.length() > 0) idx.byTitle.put(tk, useName);
        idx.byDedupe.put(dedupeHash, useName);
        writeIndex(c, idx);
        return NONE.equals(useName) ? null : useName;
    }

    /**
     * 4.0.77：升级引擎后，清掉旧版本记录的「无歌词（-）」条目，让之前因 CYL/CYR 未支持或解码失败被跳过/判定无歌词的歌曲重新解析；
     * 已生成的真实歌词保留不动。
     */
    public static synchronized void clearNoneRows(Context c) {
        try {
            Index idx = readIndex(c);
            boolean changed = false;
            java.util.Iterator<Rec> it = idx.rows.iterator();
            while (it.hasNext()) {
                Rec r = it.next();
                if (r == null) { it.remove(); changed = true; continue; }
                if (NONE.equals(r.lrcName)) {
                    it.remove();
                    if (r.pathHash != null) idx.byPath.remove(r.pathHash);
                    if (r.dedupeHash != null && NONE.equals(idx.byDedupe.get(r.dedupeHash))) idx.byDedupe.remove(r.dedupeHash);
                    if (r.titleKey != null && NONE.equals(idx.byTitle.get(r.titleKey))) idx.byTitle.remove(r.titleKey);
                    changed = true;
                }
            }
            if (changed) writeIndex(c, idx);
        } catch (Throwable ignored) { }
    }

    /** 4.0.78：清掉某一语言歌曲已生成的歌词索引（下载了更高质量模型时自动用新模型重新解析这些歌曲）。 */
    public static synchronized void clearGeneratedForLanguage(Context c, boolean chinese) {
        try {
            Index idx = readIndex(c);
            boolean changed = false;
            java.util.Iterator<Rec> it = idx.rows.iterator();
            while (it.hasNext()) {
                Rec r = it.next();
                if (r == null) { it.remove(); changed = true; continue; }
                boolean zh = false;
                String k = r.titleKey == null ? "" : r.titleKey;
                for (int i = 0; i < k.length(); i++) {
                    char ch = k.charAt(i);
                    if ((ch >= 0x4E00 && ch <= 0x9FFF) || (ch >= 0x3400 && ch <= 0x4DBF) || (ch >= 0xF900 && ch <= 0xFAFF)) { zh = true; break; }
                }
                if (zh == chinese) {
                    it.remove();
                    if (r.pathHash != null) idx.byPath.remove(r.pathHash);
                    if (r.dedupeHash != null && r.lrcName != null && r.lrcName.equals(idx.byDedupe.get(r.dedupeHash))) idx.byDedupe.remove(r.dedupeHash);
                    if (r.titleKey != null && r.lrcName != null && r.lrcName.equals(idx.byTitle.get(r.titleKey))) idx.byTitle.remove(r.titleKey);
                    changed = true;
                }
            }
            if (changed) writeIndex(c, idx);
        } catch (Throwable ignored) { }
    }

    /** 4.0.78：清掉由错误语言模型生成的索引行（中文模型只应处理中文名，英文模型只应处理非中文名）。 */
    public static synchronized void clearRowsForOtherLanguage(Context c, boolean keepChinese) {
        try {
            Index idx = readIndex(c);
            boolean changed = false;
            java.util.Iterator<Rec> it = idx.rows.iterator();
            while (it.hasNext()) {
                Rec r = it.next();
                if (r == null) { it.remove(); changed = true; continue; }
                boolean zh = false;
                String k = r.titleKey == null ? "" : r.titleKey;
                for (int i = 0; i < k.length(); i++) {
                    char ch = k.charAt(i);
                    if ((ch >= 0x4E00 && ch <= 0x9FFF) || (ch >= 0x3400 && ch <= 0x4DBF) || (ch >= 0xF900 && ch <= 0xFAFF)) { zh = true; break; }
                }
                if (zh != keepChinese) {
                    it.remove();
                    if (r.pathHash != null) idx.byPath.remove(r.pathHash);
                    if (r.dedupeHash != null && r.lrcName != null && r.lrcName.equals(idx.byDedupe.get(r.dedupeHash))) idx.byDedupe.remove(r.dedupeHash);
                    if (r.titleKey != null && r.lrcName != null && r.lrcName.equals(idx.byTitle.get(r.titleKey))) idx.byTitle.remove(r.titleKey);
                    changed = true;
                }
            }
            if (changed) writeIndex(c, idx);
        } catch (Throwable ignored) { }
    }

    /** 清空私有 AI 歌词与索引（用于设置里「重新解析全部歌曲」）。 */
    public static synchronized void resetAll(Context c) {
        try {
            File d = dir(c);
            File[] fs = d.listFiles();
            if (fs != null) for (File f : fs) { try { f.delete(); } catch (Throwable ignored) { } }
            CACHE = null;
        } catch (Throwable ignored) { }
    }

    public static String signatureFor(String path, String title) {
        try {
            Context c = AppCtxProvider.app();
            if (c == null) c = CyrActivityRef.context();
            if (c == null) return "";
            File f = findLrcFile(c, path, title);
            if (f == null) return "";
            return "|AI:" + f.getName() + ":" + f.length() + ":" + f.lastModified();
        } catch (Throwable t) {
            return "";
        }
    }

    /**
     * 4.0.85：标签页「编辑 AI 歌词」保存。把用户编辑后的 LRC 原文写入该歌曲对应的私有 LRC，
     * 同步路径/去重索引并把版本标记为当前引擎（后续自动升级扫描不会覆盖人工修改）；
     * 留空保存表示清除该歌曲的 AI 歌词（删除文件并把相关条目标为无歌词）。
     * @return true 写入成功（空内容也算清除成功）；LRC 非空但解析不出任何带时间轴的行时返回 false
     */
    public static synchronized boolean saveEdited(Context c, String path, String title, String artist,
                                                  long durationMs, String lrcText) {
        if (c == null || path == null || path.length() == 0) return false;
        try {
            String text = lrcText == null ? "" : lrcText.replace("\r\n", "\n").replace('\r', '\n').trim();
            if (text.startsWith("\uFEFF")) text = text.substring(1).trim();
            if (text.length() > 0) {
                List<CyrLyricFxLyrics.Line> parsed = CyrLyricFxLyrics.parseLrc(text);
                if (parsed == null || parsed.isEmpty()) return false;
            }
            Index idx = readIndex(c);
            String ph = pathHash(path);
            Rec old = idx.byPath.get(ph);
            String tt = title == null ? "" : title.trim();
            String aa = artist == null ? "" : artist.trim();
            if ("<unknown>".equalsIgnoreCase(aa)) aa = "";
            String dedupe = dedupeKey(tt, aa, durationMs, path);
            File d = dir(c);
            // 优先沿用该路径 / 去重键 / 恢复候选已有的私有 LRC 文件名，避免产生孤儿文件
            String lrcName = null;
            if (old != null && old.lrcName != null && !NONE.equals(old.lrcName) && old.lrcName.endsWith(".lrc")) {
                File of = new File(d, old.lrcName);
                if (of.isFile()) lrcName = old.lrcName;
            }
            if (lrcName == null) {
                String byD = idx.byDedupe.get(dedupe);
                if (byD != null && !NONE.equals(byD) && byD.endsWith(".lrc")) lrcName = byD;
            }
            if (lrcName == null) {
                List<String> cand = new ArrayList<>();
                addRecoverCandidates(cand, tt, aa, durationMs, path);
                for (String n : cand) {
                    if (n != null && n.endsWith(".lrc") && new File(d, n).isFile()) { lrcName = n; break; }
                }
            }
            if (lrcName == null) {
                String byD = idx.byDedupe.get(dedupe);
                if (byD != null && byD.endsWith(".lrc")) lrcName = byD;
                else lrcName = (dedupe.length() == 0 ? sha1(String.valueOf(tt)) : dedupe) + ".lrc";
            }
            File out = new File(d, lrcName);
            if (text.length() == 0) {
                try { if (out.isFile()) out.delete(); } catch (Throwable ignored) { }
                for (Rec x : idx.rows) {
                    if (x != null && lrcName.equals(x.lrcName)) {
                        x.lrcName = NONE;
                        x.ver = ENGINE_VER;
                        x.dedupeHash = dedupe;
                    }
                }
                Rec r = old;
                if (r == null) {
                    r = new Rec();
                    r.pathHash = ph;
                    idx.byPath.put(ph, r);
                    idx.rows.add(r);
                }
                r.dedupeHash = dedupe;
                r.titleKey = titleKey(tt);
                r.lrcName = NONE;
                r.ver = ENGINE_VER;
                idx.byDedupe.put(dedupe, NONE);
                writeIndex(c, idx);
                return true;
            }
            File tmp = new File(d, lrcName + ".tmp");
            try (FileOutputStream os = new FileOutputStream(tmp)) {
                os.write(text.getBytes(StandardCharsets.UTF_8));
            }
            if (out.exists()) out.delete();
            if (!tmp.renameTo(out)) return false;
            Rec r = old;
            if (r == null) {
                r = new Rec();
                r.pathHash = ph;
                idx.byPath.put(ph, r);
                idx.rows.add(r);
            }
            r.dedupeHash = dedupe;
            r.titleKey = titleKey(tt);
            r.lrcName = lrcName;
            r.ver = ENGINE_VER;
            // 同一 LRC 文件的其它重复副本行同步标记当前版本，避免自动升级扫描覆盖人工修改
            for (Rec x : idx.rows) {
                if (x == null) continue;
                if (lrcName.equals(x.lrcName)) x.ver = ENGINE_VER;
                if (dedupe.equals(x.dedupeHash)) {
                    x.lrcName = lrcName;
                    x.ver = ENGINE_VER;
                }
            }
            idx.byDedupe.put(dedupe, lrcName);
            if (r.titleKey.length() > 0) idx.byTitle.put(r.titleKey, lrcName);
            writeIndex(c, idx);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static String safeName(String s) {
        if (s == null || s.trim().length() == 0) s = "lyrics";
        s = s.trim().replaceAll("[\\\\/:*?\"<>|\\r\\n\\t]", "_");
        if (s.length() > 80) s = s.substring(0, 80);
        return s;
    }

    /**
     * 导出 LRC 到公共下载目录 Download/CyrilMusic（Android 10+ 走 MediaStore，无需额外权限）。
     * 优先导出私有 AI 生成歌词；没有时回退到当前已加载歌词（同目录/全盘/内嵌），不改写音乐文件。
     * @return 导出的相对路径，失败或没有歌词返回 null
     */
    public static String exportLrc(Context c, String path, String title, String artist) {
        if (c == null) return null;
        String text = readLrcText(c, path, title);
        if (text == null || text.trim().length() == 0) {
            try {
                List<CyrLyricFxLyrics.Line> loaded = CyrLyricFxLyrics.load(path, title);
                if (loaded != null && !loaded.isEmpty()) text = formatLrc(loaded);
            } catch (Throwable ignored) { }
        }
        if (text == null || text.trim().length() == 0) return null;
        String base = null;
        if (path != null) {
            String n = new File(path).getName();
            int dot = n.lastIndexOf('.');
            if (dot > 0) base = n.substring(0, dot);
        }
        if (base == null || base.length() == 0) base = title != null && title.length() > 0 ? title : "lyrics";
        String fileName = safeName(base) + ".lrc";
        byte[] data = text.getBytes(StandardCharsets.UTF_8);
        if (Build.VERSION.SDK_INT >= 29) {
            try {
                ContentValues cv = new ContentValues();
                cv.put(MediaStore.MediaColumns.DISPLAY_NAME, fileName);
                cv.put(MediaStore.MediaColumns.MIME_TYPE, "text/plain");
                cv.put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS + "/CyrilMusic");
                cv.put(MediaStore.MediaColumns.IS_PENDING, 1);
                Uri uri = c.getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cv);
                if (uri != null) {
                    try (OutputStream os = c.getContentResolver().openOutputStream(uri)) {
                        os.write(data);
                        os.flush();
                    }
                    ContentValues done = new ContentValues();
                    done.put(MediaStore.MediaColumns.IS_PENDING, 0);
                    c.getContentResolver().update(uri, done, null, null);
                    return "Download/CyrilMusic/" + fileName;
                }
            } catch (Throwable ignored) { }
        }
        try {
            File dir = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), "CyrilMusic");
            if (!dir.exists()) dir.mkdirs();
            File out = new File(dir, fileName);
            try (FileOutputStream os = new FileOutputStream(out)) {
                os.write(data);
            }
            return "Download/CyrilMusic/" + fileName;
        } catch (Throwable t) {
            return null;
        }
    }
}
