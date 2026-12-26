package com.cyril.app;

import android.content.Context;

/** 外观偏好：液态玻璃折射材质开关。默认开启，关闭后回到 4.0.13 的静态玻璃。 */
public final class CyrGlassPrefs {
    private static final String FILE = "cyr_ui";
    private static final String KEY = "liquid_glass";

    private CyrGlassPrefs() { }

    public static boolean isLiquid(Context c) {
        try {
            return c.getSharedPreferences(FILE, Context.MODE_PRIVATE).getBoolean(KEY, true);
        } catch (Throwable t) {
            return true;
        }
    }

    public static void setLiquid(Context c, boolean value) {
        try {
            c.getSharedPreferences(FILE, Context.MODE_PRIVATE).edit().putBoolean(KEY, value).apply();
        } catch (Throwable ignored) { }
    }
}
