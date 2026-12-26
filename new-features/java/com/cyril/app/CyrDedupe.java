package com.cyril.app;

import android.content.Context;
import android.util.Log;

import com.multitrack.app.player.data.SongEntity;

import java.io.File;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * 资料库同名文件去重：只影响索引/列表，不删除磁盘文件。
 * 同名时按格式音质优先：FLAC > WAV/DSD/APE/ALAC/AIFF > M4A/AAC > OGG/Opus > MP3。
 */
public final class CyrDedupe {
    private static final String TAG = "CyrDedupe";
    private static final String PREFS = "cyr_library";
    private static final String KEY = "dedupe_same_name";

    private CyrDedupe() {
    }

    public static boolean isEnabled(Context c) {
        try {
            return c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .getBoolean(KEY, true);
        } catch (Throwable ignored) {
            return true;
        }
    }

    public static void setEnabled(Context c, boolean value) {
        try {
            c.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                    .edit().putBoolean(KEY, value).apply();
        } catch (Throwable ignored) {
        }
    }

    /** 过滤扫描结果；返回保留列表，重复项会被丢弃。 */
    public static List<SongEntity> filter(Context ctx, List<SongEntity> songs) {
        if (songs == null) return null;
        if (!isEnabled(ctx)) return songs;
        Map<String, SongEntity> keep = new LinkedHashMap<>();
        for (SongEntity s : songs) {
            if (s == null) continue;
            String uri = s.getUri();
            String key;
            if (uri != null && uri.startsWith("cylcue://")) {
                // 4.0.61：CUE 虚拟分轨共用同一个 CYL 路径，不能按文件名互相去重
                key = "cue:" + uri;
            } else {
                key = key(s.getPath());
                if (key == null || key.length() == 0) {
                    key = "path:" + s.getPath();
                }
            }
            SongEntity old = keep.get(key);
            if (old == null || quality(s) > quality(old)) {
                keep.put(key, s);
            }
        }
        if (keep.size() == songs.size()) return songs;
        ArrayList<SongEntity> out = new ArrayList<>(keep.size());
        for (Map.Entry<String, SongEntity> e : keep.entrySet()) out.add(e.getValue());
        Log.i(TAG, "dedupe " + songs.size() + " -> " + out.size());
        return out;
    }

    /** 只取文件名（不含扩展名），大小写和连续空白归一。 */
    static String key(String path) {
        if (path == null) return null;
        String name = new File(path).getName();
        int dot = name.lastIndexOf('.');
        if (dot > 0) name = name.substring(0, dot);
        return name.trim().toLowerCase(Locale.US).replaceAll("\\s+", " ");
    }

    private static int quality(SongEntity s) {
        String path = s.getPath() == null ? "" : s.getPath();
        String low = path.toLowerCase(Locale.US);
        int base;
        if (low.endsWith(".flac")) base = 100;
        else if (low.endsWith(".wav")) base = 96;
        else if (low.endsWith(".dsf") || low.endsWith(".dff")) base = 94;
        else if (low.endsWith(".ape")) base = 92;
        else if (low.endsWith(".alac") || low.endsWith(".aiff") || low.endsWith(".aif")) base = 90;
        else if (low.endsWith(".m4a")) base = 76;
        else if (low.endsWith(".aac")) base = 72;
        else if (low.endsWith(".ogg") || low.endsWith(".opus")) base = 66;
        else if (low.endsWith(".mp3")) base = 60;
        else if (low.endsWith(".wma")) base = 50;
        else base = 40;
        // 同格式时优先更大的文件；同大小再取更新时间。
        long size = s.getSizeBytes();
        int sizeScore = size > Integer.MAX_VALUE ? Integer.MAX_VALUE : (int) Math.max(0, size / 1024);
        return base * 100000 + Math.min(99999, sizeScore);
    }
}
