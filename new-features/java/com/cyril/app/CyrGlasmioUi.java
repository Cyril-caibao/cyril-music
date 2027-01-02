package com.cyril.app;

import android.app.Activity;
import android.content.Context;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.TextView;

/**
 * 4.0.87：CYR 编码界面的 Glasmio 玻璃改造入口。
 * 所有通过原有 Glass.pane / Glass.card / Glass.button / Glass.pressable 创建的组件都由这里接管：
 *  - 卡片 / 列表行 / 弹窗底：Glasmio Regular（磨砂 5dp + 折射 + 深色面色矩阵 + CASDF 双高光）；
 *  - 按钮 / 导航页签 / Spinner / 悬浮音符：Glasmio Clear（0.75dp 极清透 + 18pt 折射 + 7 段色散 + Clear 高光）；
 *  - 播放页底部导航栏由 CyrNavClearView 使用同一套 Clear 材质（见该类）。
 */
public final class CyrGlasmioUi {
    private static final int TINT_CARD = 0x14060A14;
    // 4.0.88：Clear 材质几乎不染色（Glasmio Clear 仅 4% 白 luminosity，无深色叠层）
    private static final int TINT_CLEAR_BTN = 0x0CFFFFFF;
    private static final int TINT_NAV_IDLE = 0x0AFFFFFF;
    private static final int TINT_NAV_ACTIVE = 0x404D8DFF;
    private static final int TINT_FAB = 0x7A16A86A;

    private CyrGlasmioUi() { }

    /** 4.0.88：默认使用 Glasmio 新界面；关闭后恢复 4.0.86 旧版 CYR 玻璃界面。 */
    public static boolean useGlasmio(Context c) {
        return c == null || CyrGlassPrefs.isGlasmioUi(c);
    }

    public static boolean useGlasmio(View v) {
        return v == null || useGlasmio(v.getContext());
    }

    /** 替换 Glass.pane(View,float,int)。 */
    public static Drawable pane(View v, float radiusDp, int alpha) {
        try {
            if (v == null) return null;
            String name = idName(v);
            if (v instanceof Spinner) {
                return CyrGlasmioGlass.create(v, 0f, CyrGlasmioGlass.MODE_CLEAR, TINT_CLEAR_BTN, true, false);
            }
            if ("fabNote".equals(name)) {
                return CyrGlasmioGlass.create(v, 0f, CyrGlasmioGlass.MODE_CLEAR, TINT_FAB, true, false);
            }
            if ("btnNavPlay".equals(name) || "btnNavCyl".equals(name) || "btnNavCyr".equals(name)) {
                int tint = "btnNavCyr".equals(name) ? TINT_NAV_ACTIVE : TINT_NAV_IDLE;
                v.setSelected("btnNavCyr".equals(name));
                return CyrGlasmioGlass.create(v, 0f, CyrGlasmioGlass.MODE_CLEAR, tint, true, false);
            }
            if (v instanceof TextView) {
                return CyrGlasmioGlass.create(v, 0f, CyrGlasmioGlass.MODE_CLEAR, TINT_CLEAR_BTN, true, false);
            }
            float r = radiusDp >= 20f ? 26f : 22f;
            return CyrGlasmioGlass.create(v, r, CyrGlasmioGlass.MODE_REGULAR, TINT_CARD, false, false);
        } catch (Throwable t) {
            return null;
        }
    }

    /** 替换 Glass.pane(Context,float,int)（极少用，无宿主 View 时走兜底渐变）。 */
    public static Drawable pane(Context c, float radiusDp, int alpha) {
        try {
            float r = radiusDp >= 20f ? 26f : 22f;
            return CyrGlasmioGlass.create(null, r, CyrGlasmioGlass.MODE_REGULAR, TINT_CARD, false, false);
        } catch (Throwable t) {
            return null;
        }
    }

    public static Drawable pressable(Context c, float radiusDp, int alpha) {
        return pressable(c, radiusDp, alpha, null);
    }

    /** 替换 Glass.pressable(Context,float,int,View)。 */
    public static Drawable pressable(Context c, float radiusDp, int alpha, View host) {
        try {
            String name = idName(host);
            if ("fabNote".equals(name)) {
                return CyrGlasmioGlass.create(host, 0f, CyrGlasmioGlass.MODE_CLEAR, TINT_FAB, true, false);
            }
            return CyrGlasmioGlass.create(host, 0f, CyrGlasmioGlass.MODE_CLEAR, TINT_CLEAR_BTN, true, false);
        } catch (Throwable t) {
            return null;
        }
    }

    /** 对 CYR 编码界面的整棵视图树做一次 Glasmio 玻璃覆盖（导航页签、FAB 以及任何遗留的旧 GlassDrawable）。 */
    public static void apply(Activity activity) {
        if (activity == null) return;
        if (activity.getClass().getName().contains("StemEditorActivity")) {
            applyEditor(activity);
            return;
        }
        try {
            View root = activity.findViewById(android.R.id.content);
            applyTree(activity, root);
        } catch (Throwable ignored) { }
    }

    // 4.1.2: CYL 多轨编辑界面 Glasmio 玻璃改造（局部底图折射，不触碰全局 Backdrop）
    private static void applyEditor(final Activity a) {
        try {
            if (!useGlasmio(a)) return;
            View content = a.findViewById(android.R.id.content);
            if (!(content instanceof ViewGroup)) return;
            ViewGroup cg = (ViewGroup) content;
            final View root = cg.getChildCount() > 0 ? cg.getChildAt(0) : null;
            if (root == null) return;
            if (root.getWidth() <= 0 || root.getHeight() <= 0) {
                root.postDelayed(new Runnable() {
                    @Override public void run() { applyEditor(a); }
                }, 24L);
                return;
            }
            Bitmap bmp = CyrGlasmioGlass.navAmbient();
            if (bmp == null || bmp.isRecycled()) return;
            ImageView iv = findEditorBackdrop(root);
            if (iv == null && root instanceof ViewGroup) {
                iv = new ImageView(a);
                iv.setTag("cyr_editor_backdrop");
                iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
                iv.setImageBitmap(bmp);
                iv.setClickable(false);
                iv.setFocusable(false);
                FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
                ((ViewGroup) root).addView(iv, 0, lp);
            }
            applyEditorTree(root, root, bmp);
        } catch (Throwable ignored) { }
    }

    private static ImageView findEditorBackdrop(View v) {
        if (v == null) return null;
        if ("cyr_editor_backdrop".equals(v.getTag()) && v instanceof ImageView) return (ImageView) v;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                ImageView r = findEditorBackdrop(g.getChildAt(i));
                if (r != null) return r;
            }
        }
        return null;
    }

    private static void applyEditorTree(View v, View host, Bitmap bmp) {
        if (v == null) return;
        if ("cyr_editor_backdrop".equals(v.getTag())) return;
        try {
            Drawable bg = v.getBackground();
            boolean already = bg instanceof CyrGlasmioGlass.GDrawable;
            String name = idName(v);
            boolean nav = "btnNavPlay".equals(name) || "btnNavCyl".equals(name) || "btnNavCyr".equals(name);
            if (nav) {
                if (!already) {
                    int tint = "btnNavCyl".equals(name) ? TINT_NAV_ACTIVE : TINT_NAV_IDLE;
                    v.setSelected("btnNavCyl".equals(name));
                    v.setBackground(CyrGlasmioGlass.createLocal(v, 0f, CyrGlasmioGlass.MODE_CLEAR,
                            tint, true, false, bmp, host));
                }
            } else if (v instanceof Spinner) {
                if (!already) {
                    v.setBackground(CyrGlasmioGlass.createLocal(v, 0f, CyrGlasmioGlass.MODE_CLEAR,
                            TINT_CLEAR_BTN, true, false, bmp, host));
                }
            } else if (v instanceof Button) {
                if (!already) {
                    v.setBackground(CyrGlasmioGlass.createLocal(v, 0f, CyrGlasmioGlass.MODE_CLEAR,
                            TINT_CLEAR_BTN, true, false, bmp, host));
                }
            } else if (v instanceof TextView) {
                if (bg != null && !already) {
                    v.setBackground(CyrGlasmioGlass.createLocal(v, 22f, CyrGlasmioGlass.MODE_REGULAR,
                            TINT_CARD, false, false, bmp, host));
                }
            } else if (v instanceof ViewGroup && !(v instanceof FrameLayout)) {
                if (bg != null && !already) {
                    v.setBackground(CyrGlasmioGlass.createLocal(v, 26f, CyrGlasmioGlass.MODE_REGULAR,
                            TINT_CARD, false, false, bmp, host));
                }
            }
        } catch (Throwable ignored) { }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) applyEditorTree(g.getChildAt(i), host, bmp);
        }
    }

    private static void applyTree(Activity a, View v) {
        if (v == null) return;
        String name = idName(v);
        int id = v.getId();
        if (id != View.NO_ID) {
            Drawable bg = v.getBackground();
            if ("btnNavPlay".equals(name) || "btnNavCyl".equals(name) || "btnNavCyr".equals(name)) {
                if (!(bg instanceof CyrGlasmioGlass.GDrawable)) {
                    int tint = "btnNavCyr".equals(name) ? TINT_NAV_ACTIVE : TINT_NAV_IDLE;
                    v.setSelected("btnNavCyr".equals(name));
                    v.setBackground(CyrGlasmioGlass.create(v, 0f, CyrGlasmioGlass.MODE_CLEAR, tint, true, false));
                }
            } else if ("fabNote".equals(name)) {
                if (!(bg instanceof CyrGlasmioGlass.GDrawable)) {
                    v.setBackground(CyrGlasmioGlass.create(v, 0f, CyrGlasmioGlass.MODE_CLEAR, TINT_FAB, true, false));
                }
            } else if (bg != null && !(bg instanceof CyrGlasmioGlass.GDrawable)
                    && (bg.getClass().getName().contains("GlassDrawable") || bg instanceof StateListDrawable)) {
                boolean isBtn = (v instanceof TextView);
                v.setBackground(pane(v, isBtn ? 14f : 22f, 9));
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) applyTree(a, g.getChildAt(i));
        }
    }

    private static String idName(View v) {
        if (v == null) return "";
        try {
            int id = v.getId();
            if (id == View.NO_ID) return "";
            return v.getResources().getResourceEntryName(id);
        } catch (Throwable t) {
            return "";
        }
    }
}