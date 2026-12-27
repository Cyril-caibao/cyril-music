package com.cyril.app;

import java.io.File;
import java.io.FileInputStream;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.Charset;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 4.0.69：歌词特效的歌词加载与 LRC 解析。
 * 顺序与 App 原歌词页一致：同目录同名 .lrc（也支持标题同名）优先；开启「全盘扫描歌词」后其次全盘扫描 .lrc；最后内嵌歌词（CyrTag.lyricsFor）。
 * 只保留带时间轴的歌词行；空行也保留为时间边界（间奏时让上一句特效准时结束）。
 */
public final class CyrLyricFxLyrics {
    public static final class Line {
        public final long atMs;
        public final String text;

        public Line(long atMs, String text) {
            this.atMs = atMs;
            this.text = text == null ? "" : text;
        }
    }

    private static final Pattern TS = Pattern.compile("\\[(\\d{1,3}):(\\d{1,2})(?:[.:](\\d{1,3}))?\\]");
    private static final Pattern INLINE =
            Pattern.compile("<\\d{1,3}:\\d{1,2}(?:[.:]\\d{1,3})?>");
    private static final long MAX_BYTES = 2L * 1024L * 1024L;

    private CyrLyricFxLyrics() { }

    public static List<Line> load(String path, String title) {
        try {
            List<Line> side = sidecar(path, title);
            if (side != null && !side.isEmpty()) return side;
        } catch (Throwable ignored) { }
        // 4.0.72：同目录找不到时，开启「全盘扫描歌词」才回退全盘扫描；仍优先于内嵌歌词
        try {
            if (CyrLyricsScanPrefs.isFullScanEnabled()) {
                List<File> cands = CyrLrcScanner.findCandidates(title, path, "");
                for (File f : cands) {
                    try {
                        if (!f.isFile() || f.length() <= 1 || f.length() > MAX_BYTES) continue;
                        List<Line> scanned = parseLrc(decode(readAll(f)));
                        if (!scanned.isEmpty()) return scanned;
                    } catch (Throwable ignored) { }
                }
            }
        } catch (Throwable ignored) { }
        try {
            if (path != null && path.length() > 0) {
                String text = CyrTag.lyricsFor(path);
                List<Line> emb = parseLrc(text);
                if (!emb.isEmpty()) return emb;
                // 4.0.69：CyrTag 只处理 CYL/CYR；FLAC / MP3 等内嵌歌词由 App 自带的
                // jaudiotagger 读取（与歌词页 LyricsRepository.embedded 的第二条路径一致）。
                String tagText = embeddedTag(path);
                List<Line> tag = parseLrc(tagText);
                if (!tag.isEmpty()) return tag;
            }
        } catch (Throwable ignored) { }
        // 4.0.74：最后回退到离线模型生成的私有目录歌词（仅在没有任何常规歌词时用于触发特效）
        try {
            List<Line> ai = CyrLyricsAiStore.loadLines(AppCtxProvider.app(), path, title);
            if (ai != null && !ai.isEmpty()) return ai;
        } catch (Throwable ignored) { }
        return Collections.emptyList();
    }

    /** 反射调用 org.jaudiotagger，避免新功能 Java 编译期直接依赖 App 的第三方 dex 类。 */
    private static String embeddedTag(String path) {
        try {
            File f = new File(path);
            if (!f.isFile() || f.length() <= 0) return "";
            Class<?> io = Class.forName("org.jaudiotagger.audio.AudioFileIO");
            Object af = io.getMethod("read", File.class).invoke(null, f);
            if (af == null) return "";
            Object tag = af.getClass().getMethod("getTag").invoke(af);
            if (tag == null) return "";
            Class<?> tagCls = Class.forName("org.jaudiotagger.tag.Tag");
            Class<?> keyCls = Class.forName("org.jaudiotagger.tag.FieldKey");
            Object key = keyCls.getField("LYRICS").get(null);
            Object v = tagCls.getMethod("getFirst", keyCls).invoke(tag, key);
            return v instanceof String ? (String) v : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static List<String> sidecarNames(File src, String title) {
        List<String> names = new ArrayList<>();
        if (src == null) return names;
        String name = src.getName();
        int dot = name.lastIndexOf('.');
        String base = dot > 0 ? name.substring(0, dot) : name;
        String cleanTitle = title == null ? "" : title;
        String rawTitle = cleanTitle.trim();
        int td = cleanTitle.lastIndexOf('.');
        if (td > 0) cleanTitle = cleanTitle.substring(0, td);
        cleanTitle = cleanTitle.trim();
        addName(names, base + ".lrc");
        // 与 App 歌词页 LyricsRepository.sidecar 完全对齐：原始标题 + ".lrc" 也尝试
        if (rawTitle.length() > 0) addName(names, rawTitle + ".lrc");
        if (cleanTitle.length() > 0) addName(names, cleanTitle + ".lrc");
        addName(names, base + ".LRC");
        if (rawTitle.length() > 0) addName(names, rawTitle + ".LRC");
        if (cleanTitle.length() > 0) addName(names, cleanTitle + ".LRC");
        return names;
    }

    private static List<Line> sidecar(String path, String title) {
        if (path == null || path.length() == 0) return null;
        File src = new File(path);
        File parent = src.getParentFile();
        if (parent == null || !parent.isDirectory()) return null;
        List<String> names = sidecarNames(src, title);
        for (String n : names) {
            File f = new File(parent, n);
            try {
                if (!f.isFile() || f.length() <= 1 || f.length() > MAX_BYTES) continue;
                String text = decode(readAll(f));
                List<Line> lines = parseLrc(text);
                if (!lines.isEmpty()) return lines;
            } catch (Throwable ignored) { }
        }
        // 4.0.72：同目录文件名不完全一致时（如“歌手 - 歌名.lrc”“歌名 (Live).lrc”），
        // 也只在该歌曲所在目录内按归一化名称匹配，仍然优先于全盘扫描和内嵌歌词。
        try {
            File[] list = parent.listFiles();
            if (list == null) return null;
            String baseKey = CyrLrcScanner.normalizeKey(src.getName());
            String titleKey = CyrLrcScanner.normalizeKey(title == null ? "" : title);
            List<File> fuzzy = new ArrayList<>();
            for (File f : list) {
                if (f == null || !f.isFile()) continue;
                String lower = f.getName().toLowerCase(java.util.Locale.ROOT);
                if (!lower.endsWith(".lrc")) continue;
                try {
                    if (f.length() <= 1 || f.length() > MAX_BYTES) continue;
                } catch (Throwable t) { continue; }
                String k = CyrLrcScanner.normalizeKey(f.getName());
                if ((baseKey.length() >= 2 && k.equals(baseKey))
                        || (titleKey.length() >= 2 && k.equals(titleKey))
                        || (baseKey.length() >= 4 && k.contains(baseKey))
                        || (titleKey.length() >= 4 && k.contains(titleKey))) {
                    fuzzy.add(f);
                }
            }
            for (File f : fuzzy) {
                try {
                    List<Line> lines = parseLrc(decode(readAll(f)));
                    if (!lines.isEmpty()) return lines;
                } catch (Throwable ignored) { }
            }
        } catch (Throwable ignored) { }
        return null;
    }

    /**
     * 4.0.71：本机歌曲文件与同目录 .lrc 的轻量签名（大小 + 修改时间）。
     * 用于检测「歌词被修改/新增 .lrc」并触发重新解析；纯 stat，不读文件内容。
     */
    public static String signature(String path, String title) {
        try {
            if (path == null || path.length() == 0) return "";
            File src = new File(path);
            File parent = src.getParentFile();
            StringBuilder sb = new StringBuilder();
            boolean any = false;
            if (src.isFile()) {
                any = true;
                sb.append("S:").append(src.length()).append(':').append(src.lastModified());
            }
            if (parent != null && parent.isDirectory()) {
                List<String> names = sidecarNames(src, title);
                for (String n : names) {
                    File f = new File(parent, n);
                    if (!f.isFile()) continue;
                    any = true;
                    sb.append("|L:").append(n).append(':').append(f.length())
                            .append(':').append(f.lastModified());
                }
            }
            try {
                if (CyrLyricsScanPrefs.isFullScanEnabled()) {
                    List<File> extra = CyrLrcScanner.findCandidatesCached(title, path, "");
                    for (File f : extra) {
                        if (!f.isFile()) continue;
                        any = true;
                        sb.append("|F:").append(f.getAbsolutePath()).append(':')
                                .append(f.length()).append(':').append(f.lastModified());
                    }
                }
            } catch (Throwable ignored) { }
            try {
                String ai = CyrLyricsAiStore.signatureFor(path, title);
                if (ai != null && ai.length() > 0) {
                    any = true;
                    sb.append(ai);
                }
            } catch (Throwable ignored) { }
            return any ? sb.toString() : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static void addName(List<String> names, String n) {
        if (n != null && n.length() > 0 && !names.contains(n)) names.add(n);
    }

    private static byte[] readAll(File f) throws Exception {
        try (FileInputStream in = new FileInputStream(f)) {
            long len = f.length();
            byte[] data = new byte[(int) len];
            int off = 0;
            while (off < data.length) {
                int r = in.read(data, off, data.length - off);
                if (r < 0) break;
                off += r;
            }
            if (off == data.length) return data;
            byte[] out = new byte[off];
            System.arraycopy(data, 0, out, 0, off);
            return out;
        }
    }

    /** 优先 UTF-8（严格校验），不是 UTF-8 时按 GBK 读（大量中文 .lrc 是 GBK）。 */
    private static String decode(byte[] data) {
        if (data == null || data.length == 0) return "";
        if (data.length >= 2 && (data[0] & 0xFF) == 0xFF && (data[1] & 0xFF) == 0xFE) {
            return new String(data, 2, data.length - 2, StandardCharsets.UTF_16LE);
        }
        if (data.length >= 2 && (data[0] & 0xFF) == 0xFE && (data[1] & 0xFF) == 0xFF) {
            return new String(data, 2, data.length - 2, StandardCharsets.UTF_16BE);
        }
        int start = 0;
        if (data.length >= 3 && (data[0] & 0xFF) == 0xEF && (data[1] & 0xFF) == 0xBB
                && (data[2] & 0xFF) == 0xBF) {
            start = 3;
        }
        ByteBuffer bb = ByteBuffer.wrap(data, start, data.length - start);
        try {
            return StandardCharsets.UTF_8.newDecoder()
                    .onMalformedInput(CodingErrorAction.REPORT)
                    .onUnmappableCharacter(CodingErrorAction.REPORT)
                    .decode(bb).toString();
        } catch (CharacterCodingException e) {
            try {
                return Charset.forName("GBK").newDecoder()
                        .onMalformedInput(CodingErrorAction.REPLACE)
                        .onUnmappableCharacter(CodingErrorAction.REPLACE)
                        .decode(ByteBuffer.wrap(data, start, data.length - start)).toString();
            } catch (Throwable t) {
                return new String(data, start, data.length - start, StandardCharsets.UTF_8);
            }
        } catch (Throwable t) {
            return new String(data, start, data.length - start, StandardCharsets.UTF_8);
        }
    }

    /** 解析 LRC 文本为按时间排序的行（纯 Java，可单独测试）。 */
    public static List<Line> parseLrc(String text) {
        List<Line> raw = new ArrayList<>();
        if (text == null || text.length() == 0) return raw;
        String norm = text.replace("\r\n", "\n").replace('\r', '\n');
        String[] rows = norm.split("\n", -1);
        for (String row : rows) {
            if (row == null) continue;
            String s = row.trim();
            if (s.length() == 0) continue;
            Matcher m = TS.matcher(s);
            List<Long> times = null;
            int end = 0;
            while (m.find()) {
                if (m.start() != end) break;
                if (times == null) times = new ArrayList<>();
                times.add(toMs(m));
                end = m.end();
                while (end < s.length() && (s.charAt(end) == ' ' || s.charAt(end) == '\t')) end++;
            }
            if (times == null || times.isEmpty()) continue;
            String body = s.substring(Math.min(end, s.length())).trim();
            if (body.indexOf('<') >= 0) body = INLINE.matcher(body).replaceAll("").trim();
            for (long t : times) raw.add(new Line(t, body));
        }
        Collections.sort(raw, new Comparator<Line>() {
            @Override public int compare(Line a, Line b) {
                return Long.compare(a.atMs, b.atMs);
            }
        });
        List<Line> out = new ArrayList<>(raw.size());
        for (Line l : raw) {
            if (!out.isEmpty()) {
                Line last = out.get(out.size() - 1);
                if (last.atMs == l.atMs) {
                    if (last.text.length() == 0) {
                        out.set(out.size() - 1, l);
                    } else if (l.text.length() > 0 && !last.text.equals(l.text)) {
                        out.set(out.size() - 1, new Line(last.atMs, last.text + " " + l.text));
                    }
                    continue;
                }
            }
            out.add(l);
        }
        return out;
    }

    private static long toMs(Matcher m) {
        long min = 0, sec = 0, ms = 0;
        try { min = Long.parseLong(m.group(1)); } catch (Throwable ignored) { }
        try { sec = Long.parseLong(m.group(2)); } catch (Throwable ignored) { }
        String f = m.group(3);
        if (f != null && f.length() > 0) {
            if (f.length() == 1) ms = Long.parseLong(f) * 100L;
            else if (f.length() == 2) ms = Long.parseLong(f) * 10L;
            else ms = Long.parseLong(f.substring(0, 3));
        }
        return min * 60000L + sec * 1000L + ms;
    }
}