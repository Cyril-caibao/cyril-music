package com.cyril.app;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.TextView;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;

/**
 * 把 Activity 中“透明按钮 + 页签 + 显式标记按钮 + 歌曲行 + 右下角切换圆钮”
 * 统一换成真实液态玻璃背景。窗口背景只抓一次并缓存，滚动时只更新目标，
 * 不再每帧截全屏，避免按钮迟迟不出现。
 */
public final class CyrLiquidGlass {
    public static final String TAG_EXPLICIT = "cyr_liquid_glass_explicit";
    private static final String[] NAV_IDS = {"btnNavPlay", "btnNavCyl", "btnNavCyr"};
    private static final WeakHashMap<Activity, Bitmap> BACKDROPS = new WeakHashMap<>();

    private CyrLiquidGlass() { }

    public static void mark(View v) {
        if (v != null) v.setTag(TAG_EXPLICIT);
    }

    public static void install(final Activity activity) {
        if (activity == null) return;
        // 4.0.88：CYR 主界面按设置分支——新界面走 Glasmio，关闭后回到 4.0.86 旧版液态玻璃界面
        boolean stemEditor = activity.getClass().getName().contains("StemEditorActivity");
        if ((isMainActivity(activity) || stemEditor) && CyrGlasmioUi.useGlasmio(activity)) {
            CyrGlasmioUi.apply(activity);
            final View content = activity.findViewById(android.R.id.content);
            if (content != null) {
                content.postDelayed(new Runnable() {
                    @Override public void run() { CyrGlasmioUi.apply(activity); }
                }, 180L);
            }
            return;
        }
        if (!CyrGlassPrefs.isLiquid(activity)) return;
        final View content = activity.findViewById(android.R.id.content);
        if (content == null) return;
        // 只等第一帧布局，不再固定延迟 220ms。背景抓取缓存后立即套用。
        content.post(new Runnable() {
            @Override public void run() { apply(activity, false); }
        });
        // MainActivity 的 GlassDrawable 会在每次 draw 读取位置，滚动不需要重建；
        // CYL 页仍保留滚动刷新。
        if (!isMainActivity(activity)) {
            content.getViewTreeObserver().addOnScrollChangedListener(new ViewTreeObserver.OnScrollChangedListener() {
                private Runnable pending;
                @Override public void onScrollChanged() {
                    if (!CyrGlassPrefs.isLiquid(activity)) return;
                    if (pending != null) content.removeCallbacks(pending);
                    pending = new Runnable() {
                        @Override public void run() { apply(activity, true); }
                    };
                    content.postDelayed(pending, 120L);
                }
            });
        }
    }

    /** 列表在 getView 里动态创建行时调用；已有缓存背景时立即生效。 */
    public static void applyRow(final Activity activity, final View row) {
        if (activity == null || row == null || !CyrGlassPrefs.isLiquid(activity)) return;
        row.post(new Runnable() {
            @Override public void run() {
                try {
                    Bitmap bg = BACKDROPS.get(activity);
                    if (bg == null || bg.isRecycled()) {
                        // 列表行比首次安装晚创建时，主动补一次；apply 内部只抓一次背景。
                        apply(activity, false);
                        bg = BACKDROPS.get(activity);
                    }
                    if (bg == null || bg.isRecycled()) return;
                    applyOne(activity, row, bg);
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void apply(Activity activity, boolean refresh) {
        try {
            applyInner(activity, refresh);
        } catch (Throwable ignored) {
            // 液态玻璃只是装饰，任何机型/异常都不能影响页面正常打开
        }
    }

    private static void applyInner(Activity activity, boolean refresh) {
        if (!CyrGlassPrefs.isLiquid(activity)) return;
        View content = activity.findViewById(android.R.id.content);
        if (content == null || content.getWidth() <= 0 || content.getHeight() <= 0) {
            content.postDelayed(new Runnable() {
                @Override public void run() { apply(activity, refresh); }
            }, 24L);
            return;
        }
        List<View> all = new ArrayList<>();
        collectViews(content, all);
        List<View> targets = new ArrayList<>();
        for (View v : all) {
            if (!isTarget(activity, v)) continue;
            if (v.getWidth() <= 0 || v.getHeight() <= 0) continue;
            targets.add(v);
        }
        if (targets.isEmpty()) return;

        // 主界面：直接使用项目里已有的 GlassDrawable/GlassShader（Backdrop 会随
        // 背景代际刷新，且每次 draw 重新读取 getLocationInWindow，滚动时不会拖影）。
        if (isMainActivity(activity)) {
            for (View v : targets) applyMainPane(activity, v);
            return;
        }

        Bitmap bg = BACKDROPS.get(activity);
        if (bg == null || bg.isRecycled()) {
            bg = CyrGlassBackdrop.capture(activity, new ArrayList<View>(targets));
            if (bg == null || bg.isRecycled()) return;
            BACKDROPS.put(activity, bg);
        }
        for (View v : targets) applyOne(activity, v, bg);
        if (refresh) {
            for (View v : targets) v.invalidate();
        }
    }

    private static void applyOne(Activity activity, View v, Bitmap bg) {
        if (v == null || bg == null || bg.isRecycled()) return;
        int tint = tintFor(activity, v);
        if (v.getBackground() instanceof CyrLiquidGlassDrawable) {
            ((CyrLiquidGlassDrawable) v.getBackground()).setBackdrop(bg);
        } else {
            v.setBackground(new CyrLiquidGlassDrawable(v, bg, tint));
        }
        if (isFab(activity, v) && v instanceof TextView) {
            ((TextView) v).setTextColor(0xFFBFF3FF);
        }
    }

    /** 主界面用项目自带的 GlassDrawable，它已经处理 Backdrop 代际和滚动坐标。 */
    private static void applyMainPane(Activity a, View v) {
        float radiusDp = isFab(a, v) ? 28f : 18f;
        int alpha = alphaFor(a, v);
        try {
            Class<?> glass = Class.forName("com.cyril.app.Glass");
            Method pane = glass.getMethod("pane", View.class, float.class, int.class);
            Object d = pane.invoke(null, v, radiusDp, alpha);
            if (d instanceof Drawable) {
                v.setBackground((Drawable) d);
            }
        } catch (Throwable ignored) { }
        if (isFab(a, v) && v instanceof TextView) {
            ((TextView) v).setTextColor(0xFFBFF3FF);
        }
    }

    private static boolean isMainActivity(Activity a) {
        return a != null && a.getClass().getName().contains("MainActivity");
    }

    private static int alphaFor(Activity a, View v) {
        if (isFab(a, v)) return 0x2A;
        if (isNav(a, v)) return 0x2A;
        return 0x12;
    }

    private static void collectViews(View root, List<View> out) {
        if (root == null) return;
        out.add(root);
        if (root instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) root;
            for (int i = 0; i < g.getChildCount(); i++) collectViews(g.getChildAt(i), out);
        }
    }

    private static boolean isTarget(Activity a, View v) {
        if (v == null) return false;
        if (isFab(a, v)) return true;
        if (!(v instanceof Button)) return false;
        Button b = (Button) v;
        if (isNav(a, b)) return true;
        // 已有 GlassDrawable/StateListDrawable 的按钮保持原样；只接管透明按钮。
        return b.getBackground() == null;
    }

    private static boolean isFab(Activity a, View v) {
        int id = v.getId();
        if (id == View.NO_ID) return false;
        if (!a.getClass().getName().contains("MainActivity")) return false;
        return a.getResources().getIdentifier("fabNote", "id", a.getPackageName()) == id;
    }

    private static int tintFor(Activity a, View v) {
        if (isFab(a, v)) return 0x2A4D8DFF;
        int id = v.getId();
        if (id == View.NO_ID) return 0x12FFFFFF;
        boolean stem = a.getClass().getName().contains("StemEditor");
        if (id == a.getResources().getIdentifier("btnNavCyl", "id", a.getPackageName()) && stem) {
            return 0x2A1FD7EE;
        }
        if (id == a.getResources().getIdentifier("btnNavCyr", "id", a.getPackageName()) && !stem) {
            return 0x2A4D8DFF;
        }
        return 0x12FFFFFF;
    }

    private static boolean isNav(Activity a, View v) {
        int id = v.getId();
        if (id == View.NO_ID) return false;
        for (String name : NAV_IDS) {
            if (a.getResources().getIdentifier(name, "id", a.getPackageName()) == id) return true;
        }
        return false;
    }
}
