package com.cyril.app;

import android.content.Context;
import android.os.Environment;

import java.io.File;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * 4.0.72：歌词文件全盘扫描器。
 *
 * 只在用户开启「全盘扫描歌词」后参与匹配；当前目录的 .lrc 永远优先（由 LyricsRepository.sidecar
 * 与 CyrLyricFxLyrics.sidecar 处理），找不到时才使用这里的结果。
 *
 * 扫描范围：所有可访问的外置存储根目录（/storage/emulated/0、SD 卡等），
 * 跳过 Android/、隐藏目录、DCIM/、LOST.DIR/ 等系统或与歌词无关的目录。
 * 匹配：先按「歌曲文件名 / 标题 / 歌手+标题」归一化精确匹配，再按包含关系兜底；
 * 同等命中优先离歌曲所在目录更近的歌词文件。索引缓存在内存，可在设置中重新全盘扫描。
 */
public final class CyrLrcScanner {
    private static final long MAX_BYTES = 2L * 1024L * 1024L;
    private static final int MAX_FILES = 160000;
    private static final long MAX_SCAN_MS = 28000L;
    private static final int MAX_CANDIDATES = 12;

    private static final Object LOCK = new Object();
    private static final Map<String, List<File>> INDEX = new HashMap<>();
    private static final List<File> ALL = new ArrayList<>();
    private static long builtAt;
    private static String lastSummary = "尚未扫描歌词文件";
    private static volatile boolean scanning;

    private CyrLrcScanner() { }

    public static boolean isScanning() { return scanning; }

    public static String summary() {
        synchronized (LOCK) {
            return lastSummary;
        }
    }

    /** 全盘扫描并重建索引（阻塞，调用方需在后台线程）。返回可展示的结果摘要。 */
    public static String scanNow() {
        if (scanning) {
            return "正在扫描歌词文件，请稍候…";
        }
        scanning = true;
        try {
            return buildIndex(true);
        } catch (Throwable t) {
            String msg = "全盘扫描失败：" + t.getClass().getSimpleName();
            synchronized (LOCK) { lastSummary = msg; }
            return msg;
        } finally {
            scanning = false;
        }
    }

    private static void ensureIndex() {
        synchronized (LOCK) {
            if (builtAt > 0L) return;
        }
        scanNow();
    }

    /**
     * 给当前歌曲找候选题词文件（可能触发一次全盘扫描，只在 IO 线程调用）。
     * 返回按匹配度排序的文件列表；未开启全盘扫描时返回空。
     */
    public static List<File> findCandidates(String title, String path, String artist) {
        if (!CyrLyricsScanPrefs.isFullScanEnabled()) return Collections.emptyList();
        ensureIndex();
        return match(title, path, artist);
    }

    /** 仅使用已经建好的索引，不触发扫描（供 signature 每 500ms 轻量检查用）。 */
    public static List<File> findCandidatesCached(String title, String path, String artist) {
        if (!CyrLyricsScanPrefs.isFullScanEnabled()) return Collections.emptyList();
        synchronized (LOCK) {
            if (builtAt <= 0L) return Collections.emptyList();
            return match(title, path, artist);
        }
    }

    private static String buildIndex(boolean force) {
        long start = System.currentTimeMillis();
        Context ctx = null;
        try { ctx = AppCtxProvider.app(); } catch (Throwable ignored) { }

        List<File> roots = collectRoots(ctx);
        Map<String, List<File>> idx = new HashMap<>();
        List<File> all = new ArrayList<>();
        ArrayDeque<File> stack = new ArrayDeque<>();
        Set<String> seen = new HashSet<>();
        for (File r : roots) {
            try {
                String cp = r.getCanonicalPath();
                if (seen.add(cp)) stack.add(new File(cp));
            } catch (Throwable ignored) { }
        }

        int dirs = 0, scannedFiles = 0;
        boolean truncated = false;
        outer:
        while (!stack.isEmpty()) {
            if (scannedFiles >= MAX_FILES || System.currentTimeMillis() - start > MAX_SCAN_MS) {
                truncated = true;
                break;
            }
            File dir = stack.removeFirst();
            File[] list;
            try { list = dir.listFiles(); } catch (Throwable t) { list = null; }
            if (list == null) continue;
            dirs++;
            for (File f : list) {
                if (f == null) continue;
                String n = f.getName();
                if (n.isEmpty() || n.charAt(0) == '.') continue;
                boolean isDir;
                try { isDir = f.isDirectory(); } catch (Throwable t) { continue; }
                if (isDir) {
                    if (shouldSkipDir(n)) continue;
                    try {
                        String cp = f.getCanonicalPath();
                        if (seen.add(cp)) stack.add(f);
                    } catch (Throwable ignored) { }
                } else {
                    scannedFiles++;
                    String lower = n.toLowerCase(Locale.ROOT);
                    if (!lower.endsWith(".lrc")) {
                        if (scannedFiles >= MAX_FILES) {
                            truncated = true;
                            break outer;
                        }
                        continue;
                    }
                    try {
                        if (!f.isFile()) continue;
                        long len = f.length();
                        if (len <= 1L || len > MAX_BYTES) continue;
                    } catch (Throwable t) {
                        continue;
                    }
                    String key = normalize(n);
                    if (key.isEmpty()) continue;
                    List<File> bucket = idx.get(key);
                    if (bucket == null) {
                        bucket = new ArrayList<>(2);
                        idx.put(key, bucket);
                    }
                    bucket.add(f);
                    all.add(f);
                    if (scannedFiles >= MAX_FILES) {
                        truncated = true;
                        break outer;
                    }
                }
            }
        }

        long ms = System.currentTimeMillis() - start;
        String msg = "已索引 " + all.size() + " 个歌词文件（扫描 " + dirs + " 个目录 / "
                + scannedFiles + " 个文件，耗时 " + (ms / 1000.0) + " 秒"
                + (truncated ? "，已达到上限提前结束" : "") + "）";
        synchronized (LOCK) {
            INDEX.clear();
            INDEX.putAll(idx);
            ALL.clear();
            ALL.addAll(all);
            builtAt = System.currentTimeMillis();
            lastSummary = msg;
        }
        return msg;
    }

    private static boolean shouldSkipDir(String name) {
        String n = name.toLowerCase(Locale.ROOT);
        return n.equals("android") || n.equals("dcim") || n.equals("lost.dir")
                || n.equals("system volume information") || n.startsWith(".trash");
    }

    private static List<File> collectRoots(Context ctx) {
        LinkedHashMap<String, File> roots = new LinkedHashMap<>();
        File ext = null;
        try { ext = Environment.getExternalStorageDirectory(); } catch (Throwable ignored) { }
        addRoot(roots, ext);
        if (ctx != null) {
            try {
                File[] dirs = ctx.getExternalFilesDirs(null);
                if (dirs != null) {
                    for (File d : dirs) {
                        if (d == null) continue;
                        String p = d.getAbsolutePath();
                        int idx = p.indexOf("/Android/");
                        if (idx > 0) addRoot(roots, new File(p.substring(0, idx)));
                    }
                }
            } catch (Throwable ignored) { }
        }
        // 可移动 SD 卡（/storage/XXXX-XXXX）；/storage/emulated/0 已由上面的根覆盖
        try {
            File st = new File("/storage");
            File[] list = st.listFiles();
            if (list != null) {
                for (File f : list) {
                    String n = f.getName();
                    if (n.equals("emulated") || n.equals("self")) continue;
                    if (f.isDirectory()) addRoot(roots, f);
                }
            }
        } catch (Throwable ignored) { }
        // 个别设备的 /sdcard 软链接未在 Environment 中暴露
        try {
            File sd = new File("/sdcard");
            if (sd.exists()) addRoot(roots, sd);
        } catch (Throwable ignored) { }
        return new ArrayList<>(roots.values());
    }

    private static void addRoot(Map<String, File> roots, File f) {
        if (f == null) return;
        try {
            if (!f.exists() || !f.isDirectory()) return;
            String cp = f.getCanonicalPath();
            if (!roots.containsKey(cp)) roots.put(cp, new File(cp));
        } catch (Throwable ignored) { }
    }

    /** 供歌词特效/歌词页复用的文件名归一化规则。 */
    public static String normalizeKey(String s) {
        return normalize(s);
    }

    private static String normalize(String s) {
        if (s == null) return "";
        String t = s.trim().toLowerCase(Locale.ROOT);
        int slash = Math.max(t.lastIndexOf('/'), t.lastIndexOf('\\'));
        if (slash >= 0) t = t.substring(slash + 1);
        int dot = t.lastIndexOf('.');
        if (dot > 0) t = t.substring(0, dot);
        // 去掉括号内容（如 (Live) / 【伴奏】）
        t = t.replaceAll("[\\(\\[（【].*?[\\)\\]）】]", " ");
        // 去掉前导曲目号 01. / 01 - / 01_
        t = t.replaceFirst("^\\s*\\d{1,3}\\s*[\\.\\-_、\\s]+", "");
        StringBuilder sb = new StringBuilder(t.length());
        for (int i = 0; i < t.length(); i++) {
            char c = t.charAt(i);
            if (Character.isLetterOrDigit(c)) sb.append(c);
        }
        return sb.toString();
    }

    private static String baseName(String path) {
        if (path == null) return "";
        int slash = Math.max(path.lastIndexOf('/'), path.lastIndexOf('\\'));
        String n = slash >= 0 ? path.substring(slash + 1) : path;
        int dot = n.lastIndexOf('.');
        if (dot > 0) n = n.substring(0, dot);
        return n;
    }

    private static List<File> match(String title, String path, String artist) {
        String base = normalize(baseName(path));
        String titleRaw = title == null ? "" : title.trim();
        int td = titleRaw.lastIndexOf('.');
        if (td > 0) {
            String ext = titleRaw.substring(td + 1);
            if (ext.length() <= 5 && ext.matches("[A-Za-z0-9]+")) titleRaw = titleRaw.substring(0, td);
        }
        String titleKey = normalize(titleRaw);
        String artistKey = normalize(artist);
        Set<String> exactKeys = new LinkedHashSet<>();
        if (base.length() >= 2) exactKeys.add(base);
        if (titleKey.length() >= 2) exactKeys.add(titleKey);
        if (artistKey.length() >= 1 && titleKey.length() >= 1) {
            exactKeys.add(artistKey + titleKey);
            exactKeys.add(titleKey + artistKey);
        }

        String songDir = "";
        try {
            if (path != null && path.length() > 0) {
                File src = new File(path);
                File parent = src.getParentFile();
                if (parent != null) songDir = parent.getAbsolutePath();
            }
        } catch (Throwable ignored) { }

        Map<File, Integer> score = new HashMap<>();
        for (String k : exactKeys) {
            List<File> bucket = INDEX.get(k);
            if (bucket == null) continue;
            int s = (k.equals(base) ? 100 : 85);
            for (File f : bucket) {
                int sc = s + (isSameDir(f, songDir) ? 200 : 0);
                Integer old = score.get(f);
                if (old == null || old < sc) score.put(f, sc);
            }
        }

        // 包含关系兜底：标题/文件名（至少 4 个归一化字符，避免误匹配）
        List<String> needles = new ArrayList<>();
        if (base.length() >= 4) needles.add(base);
        if (titleKey.length() >= 4 && !titleKey.equals(base)) needles.add(titleKey);
        if (!needles.isEmpty()) {
            for (Map.Entry<String, List<File>> e : INDEX.entrySet()) {
                String k = e.getKey();
                for (String needle : needles) {
                    if (k.contains(needle)) {
                        for (File f : e.getValue()) {
                            int s = isSameDir(f, songDir) ? 245 : 45;
                            Integer old = score.get(f);
                            if (old == null || old < s) score.put(f, s);
                        }
                    }
                }
            }
        }
        if (score.isEmpty()) return Collections.emptyList();

        final String songPath = path == null ? "" : path;
        List<File> out = new ArrayList<>(score.keySet());
        Collections.sort(out, new Comparator<File>() {
            @Override public int compare(File a, File b) {
                int sa = score.get(a), sb = score.get(b);
                if (sa != sb) return sb - sa;
                int da = commonPrefix(songPath, a.getAbsolutePath());
                int db = commonPrefix(songPath, b.getAbsolutePath());
                if (da != db) return db - da;
                int la = a.getAbsolutePath().length(), lb = b.getAbsolutePath().length();
                return la == lb ? a.getAbsolutePath().compareTo(b.getAbsolutePath()) : la - lb;
            }
        });
        if (out.size() > MAX_CANDIDATES) out = new ArrayList<>(out.subList(0, MAX_CANDIDATES));
        return out;
    }

    private static boolean isSameDir(File f, String dirAbs) {
        if (f == null || dirAbs == null || dirAbs.isEmpty()) return false;
        try {
            File parent = f.getParentFile();
            return parent != null && dirAbs.equals(parent.getAbsolutePath());
        } catch (Throwable t) {
            return false;
        }
    }

    private static int commonPrefix(String a, String b) {
        int n = Math.min(a.length(), b.length());
        int i = 0;
        while (i < n && a.charAt(i) == b.charAt(i)) i++;
        return i;
    }
}
