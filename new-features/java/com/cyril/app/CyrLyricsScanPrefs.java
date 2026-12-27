package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;

/**
 * 4.0.72：歌词全盘扫描开关（默认关闭，保持原行为：只查同目录 + 内嵌）。
 * 开启后：当前目录同名/标题 .lrc 优先；找不到再全盘扫描存储中匹配的 .lrc；最后才是内嵌歌词。
 */
public final class CyrLyricsScanPrefs {
    public static final String FILE = "cyr_lyrics_scan";
    public static final String KEY_FULL_SCAN = "full_scan";

    private CyrLyricsScanPrefs() { }

    private static SharedPreferences prefs(Context c) {
        Context app = c;
        if (app != null) app = app.getApplicationContext();
        if (app == null) app = AppCtxProvider.app();
        if (app == null) return null;
        try {
            return app.getSharedPreferences(FILE, Context.MODE_PRIVATE);
        } catch (Throwable t) {
            return null;
        }
    }

    public static boolean isFullScanEnabled(Context c) {
        SharedPreferences p = prefs(c);
        if (p == null) return false;
        try {
            return p.getBoolean(KEY_FULL_SCAN, false);
        } catch (Throwable t) {
            return false;
        }
    }

    public static boolean isFullScanEnabled() {
        return isFullScanEnabled(null);
    }

    public static void setFullScanEnabled(Context c, boolean on) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        try {
            p.edit().putBoolean(KEY_FULL_SCAN, on).apply();
        } catch (Throwable ignored) { }
    }
}
