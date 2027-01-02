package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;

/**
 * 4.1.4：播放页「唱片机结构」偏好。
 * style: 0=关闭（保持普通方形封面），1=黑胶唱片机（大黑胶 + 中央圆形封面 + 右侧唱臂 + 星光）
 * rotate: 播放时是否旋转唱片；arm: 是否显示唱臂；sparkle: 是否显示星光；speed: 旋转速度百分比 25~200。
 */
public final class CyrVinylPrefs {
    public static final String FILE = "cyril_vinyl_player";
    public static final String KEY_STYLE = "style";
    public static final String KEY_ROTATE = "rotate";
    public static final String KEY_ARM = "arm";
    public static final String KEY_SPARKLE = "sparkle";
    public static final String KEY_SPEED = "speed";

    public static final int STYLE_OFF = 0;
    public static final int STYLE_VINYL = 1;
    public static final int DEFAULT_STYLE = STYLE_VINYL;
    public static final int DEFAULT_SPEED = 100;

    private CyrVinylPrefs() { }

    public static SharedPreferences prefs(Context c) {
        Context app = c;
        if (app != null) app = app.getApplicationContext();
        if (app == null) app = AppCtxProvider.app();
        if (app == null) return null;
        return app.getSharedPreferences(FILE, Context.MODE_PRIVATE);
    }

    public static int getStyle(Context c) {
        SharedPreferences p = prefs(c);
        if (p == null) return DEFAULT_STYLE;
        int v = p.getInt(KEY_STYLE, DEFAULT_STYLE);
        if (v != STYLE_OFF && v != STYLE_VINYL) v = DEFAULT_STYLE;
        return v;
    }

    public static int getStyle() {
        Context c = AppCtxProvider.app();
        if (c == null) return DEFAULT_STYLE;
        return getStyle(c);
    }

    public static boolean isEnabled(Context c) {
        return getStyle(c) == STYLE_VINYL;
    }

    public static boolean isEnabled() {
        return getStyle() == STYLE_VINYL;
    }

    public static void setStyle(Context c, int style) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        if (style != STYLE_OFF && style != STYLE_VINYL) style = DEFAULT_STYLE;
        p.edit().putInt(KEY_STYLE, style).apply();
    }

    public static boolean getRotate(Context c) {
        SharedPreferences p = prefs(c);
        return p == null || p.getBoolean(KEY_ROTATE, true);
    }

    public static void setRotate(Context c, boolean v) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        p.edit().putBoolean(KEY_ROTATE, v).apply();
    }

    public static boolean getArm(Context c) {
        SharedPreferences p = prefs(c);
        return p == null || p.getBoolean(KEY_ARM, true);
    }

    public static void setArm(Context c, boolean v) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        p.edit().putBoolean(KEY_ARM, v).apply();
    }

    public static boolean getSparkle(Context c) {
        SharedPreferences p = prefs(c);
        return p == null || p.getBoolean(KEY_SPARKLE, true);
    }

    public static void setSparkle(Context c, boolean v) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        p.edit().putBoolean(KEY_SPARKLE, v).apply();
    }

    public static int getSpeed(Context c) {
        SharedPreferences p = prefs(c);
        if (p == null) return DEFAULT_SPEED;
        int v = p.getInt(KEY_SPEED, DEFAULT_SPEED);
        if (v < 25) v = 25;
        if (v > 200) v = 200;
        return v;
    }

    public static void setSpeed(Context c, int v) {
        SharedPreferences p = prefs(c);
        if (p == null) return;
        if (v < 25) v = 25;
        if (v > 200) v = 200;
        p.edit().putInt(KEY_SPEED, v).apply();
    }

    public static String label(int style) {
        return style == STYLE_OFF ? "关闭（普通封面）" : "黑胶唱片机";
    }
}