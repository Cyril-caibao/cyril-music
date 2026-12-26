package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;

/** 4.0.68：播放页音频可视化偏好。0=关闭，1=绿到红渐变，2=浅蓝到深蓝渐变；alpha=电平不透明度 0-100。 */
public final class CyrVisualizerPrefs {
    public static final String FILE = "cyril_playback_visualizer";
    public static final String KEY_MODE = "mode";
    public static final String KEY_ALPHA = "alpha";
    public static final int MODE_OFF = 0;
    public static final int MODE_GREEN_RED = 1;
    public static final int MODE_BLUE_DEEP = 2;
    public static final int DEFAULT_ALPHA = 100;

    private CyrVisualizerPrefs() { }

    public static SharedPreferences prefs(Context c) {
        Context app = c;
        if (app != null) app = app.getApplicationContext();
        if (app == null) app = AppCtxProvider.app();
        if (app == null) return null;
        return app.getSharedPreferences(FILE, Context.MODE_PRIVATE);
    }

    public static int getMode() {
        Context c = AppCtxProvider.app();
        if (c == null) return MODE_GREEN_RED;
        return getMode(c);
    }

    public static int getMode(Context c) {
        SharedPreferences p = prefs(c);
        if (p == null) return MODE_GREEN_RED;
        int v = p.getInt(KEY_MODE, MODE_GREEN_RED);
        if (v < MODE_OFF || v > MODE_BLUE_DEEP) v = MODE_GREEN_RED;
        return v;
    }

    public static boolean isEnabled(Context c) {
        return getMode(c) != MODE_OFF;
    }

    public static void setMode(Context c, int mode) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        if (mode < MODE_OFF || mode > MODE_BLUE_DEEP) mode = MODE_GREEN_RED;
        p.edit().putInt(KEY_MODE, mode).apply();
    }

    public static String label(int mode) {
        if (mode == MODE_OFF) return "关闭";
        if (mode == MODE_BLUE_DEEP) return "浅蓝到深蓝渐变";
        return "绿到红渐变";
    }

    public static int getAlpha() {
        Context c = AppCtxProvider.app();
        if (c == null) return DEFAULT_ALPHA;
        return getAlpha(c);
    }

    public static int getAlpha(Context c) {
        SharedPreferences p = prefs(c);
        if (p == null) return DEFAULT_ALPHA;
        int v = p.getInt(KEY_ALPHA, DEFAULT_ALPHA);
        if (v < 0) v = 0;
        if (v > 100) v = 100;
        return v;
    }

    public static void setAlpha(Context c, int alpha) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        if (alpha < 0) alpha = 0;
        if (alpha > 100) alpha = 100;
        p.edit().putInt(KEY_ALPHA, alpha).apply();
    }
}
