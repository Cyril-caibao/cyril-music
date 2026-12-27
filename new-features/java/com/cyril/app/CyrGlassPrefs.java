package com.cyril.app;

import android.content.Context;

/** 外观偏好：液态玻璃折射材质、Glasmio 新玻璃界面、Clear 底栏开关。 */
public final class CyrGlassPrefs {
    private static final String FILE = "cyr_ui";
    private static final String KEY = "liquid_glass";
    private static final String KEY_NAV_CLEAR = "nav_clear_glass";
    private static final String KEY_GLASMIO_UI = "glasmio_ui";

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

    /** 4.0.87：播放页底部导航栏是否使用 Clear 透明玻璃（默认开启，即时生效）。 */
    public static boolean isNavClear(Context c) {
        try {
            return c.getSharedPreferences(FILE, Context.MODE_PRIVATE).getBoolean(KEY_NAV_CLEAR, true);
        } catch (Throwable t) {
            return true;
        }
    }

    public static void setNavClear(Context c, boolean value) {
        try {
            c.getSharedPreferences(FILE, Context.MODE_PRIVATE).edit().putBoolean(KEY_NAV_CLEAR, value).apply();
        } catch (Throwable ignored) { }
    }

    /** 4.0.88：CYR 编码页是否使用 Glasmio 新玻璃界面（默认开启；关闭 = 4.0.86 旧版界面，重启 App 生效）。 */
    public static boolean isGlasmioUi(Context c) {
        try {
            return c.getSharedPreferences(FILE, Context.MODE_PRIVATE).getBoolean(KEY_GLASMIO_UI, true);
        } catch (Throwable t) {
            return true;
        }
    }

    public static void setGlasmioUi(Context c, boolean value) {
        try {
            c.getSharedPreferences(FILE, Context.MODE_PRIVATE).edit().putBoolean(KEY_GLASMIO_UI, value).apply();
        } catch (Throwable ignored) { }
    }
}