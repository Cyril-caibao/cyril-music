package com.cyril.app;

import android.app.Activity;
import android.content.Context;

import java.lang.ref.WeakReference;

/** 4.0.62：记录当前前台 Activity，供设置弹窗、Toast 等轻量入口使用。 */
public final class CyrActivityRef {
    private static volatile WeakReference<Activity> ref;

    private CyrActivityRef() { }

    public static void set(Activity a) {
        if (a != null) ref = new WeakReference<>(a);
    }

    public static Activity get() {
        WeakReference<Activity> r = ref;
        if (r == null) return null;
        Activity a = r.get();
        if (a == null || a.isFinishing()) return null;
        return a;
    }

    public static Context context() {
        Activity a = get();
        return a != null ? a : AppCtxProvider.app();
    }
}
