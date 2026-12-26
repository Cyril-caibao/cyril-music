package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;

/** 首次启动显示扫描进度；之后静默扫描，不再占用顶部提示条。 */
public final class CyrScanGate {
    private static final String P = "cyril_scan_v404";
    private static final String K = "first_full_done";

    private CyrScanGate() {
    }

    public static boolean showProgress() {
        try {
            Context c = AppCtxProvider.app();
            if (c == null) return true;
            return !c.getSharedPreferences(P, Context.MODE_PRIVATE).getBoolean(K, false);
        } catch (Throwable t) {
            return true;
        }
    }

    public static void markDone() {
        try {
            Context c = AppCtxProvider.app();
            if (c == null) return;
            SharedPreferences sp = c.getSharedPreferences(P, Context.MODE_PRIVATE);
            sp.edit().putBoolean(K, true).apply();
        } catch (Throwable ignored) {
        }
    }
}
