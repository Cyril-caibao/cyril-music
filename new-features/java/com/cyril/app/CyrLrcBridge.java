package com.cyril.app;

import java.io.File;
import java.lang.reflect.Method;
import java.util.List;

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
}
