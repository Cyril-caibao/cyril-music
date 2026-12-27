package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;

/** 4.0.69：歌词触发特效开关（默认开启）。 */
public final class CyrLyricFxPrefs {
    public static final String FILE = "cyr_lyric_fx";
    public static final String KEY_ENABLED = "enabled";

    private CyrLyricFxPrefs() { }

    public static SharedPreferences prefs(Context c) {
        Context app = c;
        if (app != null) app = app.getApplicationContext();
        if (app == null) app = AppCtxProvider.app();
        if (app == null) return null;
        return app.getSharedPreferences(FILE, Context.MODE_PRIVATE);
    }

    public static boolean isEnabled(Context c) {
        SharedPreferences p = prefs(c);
        if (p == null) return true;
        return p.getBoolean(KEY_ENABLED, true);
    }

    public static void setEnabled(Context c, boolean on) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        p.edit().putBoolean(KEY_ENABLED, on).apply();
    }
}