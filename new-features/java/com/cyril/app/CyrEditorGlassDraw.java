package com.cyril.app;

import android.graphics.drawable.Drawable;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.AndroidCanvas_androidKt;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.ui.graphics.drawscope.DrawContext;
import androidx.compose.ui.layout.LayoutCoordinates;
import androidx.compose.ui.node.DrawModifierNode;
import androidx.compose.ui.node.GlobalPositionAwareModifierNode;
import androidx.compose.ui.node.ModifierNodeElement;

import java.lang.reflect.Method;

/**
 * 4.1.3: 多轨编辑器 Compose 界面的 Glasmio 真实玻璃背景节点。
 * 绘制时调用 Glasmio Clear/Regular RuntimeShader（与 CYR 编码界面、播放页底栏同一套
 * CyrGlasmioGlass.GDrawable），采样多轨编辑窗口的局部环境底图，窗口坐标由
 * LayoutCoordinates.positionInWindow 提供，保证节点平移/换页后折射仍与窗口对齐。
 */
public final class CyrEditorGlassDraw {
    private static volatile Method sizeMethod;
    private static volatile Method posMethod;

    private CyrEditorGlassDraw() { }

    static long drawSize(DrawContext dc) throws Exception {
        Method m = sizeMethod;
        if (m == null) {
            m = Class.forName("androidx.compose.ui.graphics.drawscope.DrawContext")
                    .getMethod("getSize-NH-jbRc");
            sizeMethod = m;
        }
        return ((Long) m.invoke(dc)).longValue();
    }

    static long posInWindow(LayoutCoordinates c) {
        try {
            Method m = posMethod;
            if (m == null) {
                Class<?> lc = Class.forName("androidx.compose.ui.layout.LayoutCoordinates");
                m = Class.forName("androidx.compose.ui.layout.LayoutCoordinatesKt")
                        .getMethod("positionInWindow", lc);
                posMethod = m;
            }
            return ((Long) m.invoke(null, c)).longValue();
        } catch (Throwable t) {
            return 0L;
        }
    }

    static Modifier wrap(Modifier modifier, int style, int tint, float radiusDp, boolean capsule) {
        if (modifier == null) return null;
        return modifier.then(new GlassElement(style, tint, radiusDp, capsule));
    }

    static final class GlassElement extends ModifierNodeElement {
        final int style;
        final int tint;
        final float radiusDp;
        final boolean capsule;

        GlassElement(int style, int tint, float radiusDp, boolean capsule) {
            this.style = style;
            this.tint = tint;
            this.radiusDp = radiusDp;
            this.capsule = capsule;
        }

        @Override public Modifier.Node create() {
            return new GlassNode(style, tint, radiusDp, capsule);
        }

        @Override public void update(Modifier.Node node) {
            if (node instanceof GlassNode) {
                GlassNode n = (GlassNode) node;
                n.style = style;
                n.tint = tint;
                n.radiusDp = radiusDp;
                n.capsule = capsule;
            }
        }

        @Override public boolean equals(Object other) {
            if (other == this) return true;
            if (!(other instanceof GlassElement)) return false;
            GlassElement e = (GlassElement) other;
            return e.style == style && e.tint == tint
                    && Float.compare(e.radiusDp, radiusDp) == 0 && e.capsule == capsule;
        }

        @Override public int hashCode() {
            return ((style * 31 + tint) * 31 + Float.floatToIntBits(radiusDp)) * 31 + (capsule ? 1 : 0);
        }
    }

    static final class GlassNode extends Modifier.Node implements DrawModifierNode, GlobalPositionAwareModifierNode {
        int style;
        int tint;
        float radiusDp;
        boolean capsule;
        private float winX, winY;
        private CyrGlasmioGlass.GDrawable gd;
        private android.graphics.Bitmap built;
        private float builtX, builtY;
        private boolean dead;

        GlassNode(int style, int tint, float radiusDp, boolean capsule) {
            this.style = style;
            this.tint = tint;
            this.radiusDp = radiusDp;
            this.capsule = capsule;
        }

        @Override public void onGloballyPositioned(LayoutCoordinates coordinates) {
            long packed = posInWindow(coordinates);
            winX = Float.intBitsToFloat((int) (packed >> 32));
            winY = Float.intBitsToFloat((int) packed);
        }

        @Override public void draw(ContentDrawScope scope) {
            if (dead || !CyrEditorGlass.enabled()) {
                scope.drawContent();
                return;
            }
            try {
                DrawContext dc = scope.getDrawContext();
                android.graphics.Canvas orig = AndroidCanvas_androidKt.getNativeCanvas(dc.getCanvas());
                int width = 0, height = 0;
                long size = drawSize(dc);
                width = Math.round(Float.intBitsToFloat((int) (size >> 32)));
                height = Math.round(Float.intBitsToFloat((int) (size & 0xffffffffL)));
                if (orig == null || width <= 0 || height <= 0 || !orig.isHardwareAccelerated()) {
                    scope.drawContent();
                    return;
                }
                android.view.View decor = CyrEditorGlass.decorView();
                if (decor == null) {
                    scope.drawContent();
                    return;
                }
                android.graphics.Bitmap amb = CyrEditorGlass.ambient(decor);
                if (amb == null || amb.isRecycled()) {
                    scope.drawContent();
                    return;
                }
                // Clear 按钮走 MODE_NAV 分支：不叠 MainActivity 黑色 scrim，边缘色散更通透
                int mode = style == CyrEditorGlass.STYLE_CLEAR
                        ? CyrGlasmioGlass.MODE_NAV : CyrGlasmioGlass.MODE_REGULAR;
                if (gd == null || built != amb) {
                    gd = CyrGlasmioGlass.createCompose(decor, radiusDp, mode, tint, capsule, amb, decor, winX, winY);
                    built = amb;
                }
                gd.setWindowOffset(winX, winY);
                gd.setBounds(0, 0, width, height);
                gd.draw(orig);
            } catch (Throwable ignored) { }
            scope.drawContent();
        }
    }
}
