package com.cyril.app;

import android.graphics.Canvas;
import android.graphics.RecordingCanvas;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;

import java.lang.ref.WeakReference;

/**
 * 4.1.2: 把播放页底部音频可视化与歌词特效纳入底栏 Clear 玻璃的 RenderNode 录制内容。
 *
 * 背景：这两个 View 是 PlayerApp 外层 Box 中 Column 的兄弟节点（AndroidView 互操作），
 * 不经过挂在 Column 上的 withGlass DrawModifier，所以底栏玻璃采样不到它们（无折射/无色散）。
 * 方案：把两个 View 手动绘制进 GlassNode 的录制画布（在页面内容之后、Shader 求值之前），
 * 同时当玻璃路径活跃时跳过它们自己的独立绘制（由玻璃 RenderNode 完整输出，避免重复叠画）。
 * 每帧 tick 时轻量请求 ComposeView 重录玻璃 RenderNode。
 */
public final class CyrGlassEmbed {
    private static WeakReference<View> visualizer;
    private static WeakReference<View> lyricFx;
    private static WeakReference<View> composeHost;
    private static volatile boolean embedActive = false;
    private static boolean drawingEmbedded = false;
    private static long lastHostInvalidate = 0L;

    private CyrGlassEmbed() { }

    public static void registerVisualizer(View v) {
        if (v != null) visualizer = new WeakReference<>(v);
    }

    public static void registerLyricFx(View v) {
        if (v != null) lyricFx = new WeakReference<>(v);
    }

    public static void unregister(View v) {
        if (v == null) return;
        if (visualizer != null && visualizer.get() == v) visualizer = null;
        if (lyricFx != null && lyricFx.get() == v) lyricFx = null;
    }

    /** GlassNode 成功录制含嵌入 View 的帧后置 true；fallback 时置 false。 */
    public static void setEmbedActive(boolean active) {
        embedActive = active;
    }

    public static boolean isEmbedActive() {
        return embedActive;
    }

    /** 独立 View.onDraw 调用：玻璃正在接管时跳过，避免未折射副本叠在玻璃上。 */
    public static boolean shouldSkipStandalone() {
        return embedActive && !drawingEmbedded;
    }

    public static boolean isDrawingEmbedded() {
        return drawingEmbedded;
    }

    /** 在 GlassNode 录制期间调用：按 z 序绘制频谱与歌词特效。 */
    public static void drawInto(Canvas rec, int rootW, int rootH) {
        View host = findComposeHost();
        if (host == null) return;
        int[] hl = new int[2];
        host.getLocationInWindow(hl);
        boolean prev = drawingEmbedded;
        drawingEmbedded = true;
        try {
            drawOne(rec, visualizer, host, hl);
            drawOne(rec, lyricFx, host, hl);
        } catch (Throwable ignored) {
        } finally {
            drawingEmbedded = prev;
        }
    }

    private static void drawOne(Canvas rec, WeakReference<View> ref, View host, int[] hostLoc) {
        if (ref == null) return;
        View v = ref.get();
        if (v == null || !v.isAttachedToWindow() || v.getVisibility() != View.VISIBLE) return;
        int vw = v.getWidth(), vh = v.getHeight();
        if (vw <= 0 || vh <= 0) return;
        float alpha = v.getAlpha();
        if (alpha <= 0.002f) return;
        int[] vl = new int[2];
        v.getLocationInWindow(vl);
        int dx = vl[0] - hostLoc[0];
        int dy = vl[1] - hostLoc[1];
        int save = rec.save();
        try {
            rec.translate(dx, dy);
            rec.clipRect(0, 0, vw, vh);
            if (alpha < 0.998f) {
                int a = Math.max(0, Math.min(255, Math.round(alpha * 255f)));
                rec.saveLayerAlpha(0, 0, vw, vh, a);
            }
            v.draw(rec);
        } catch (Throwable ignored) {
        } finally {
            rec.restoreToCount(save);
        }
    }

    /**
     * 每帧 tick 触发 ComposeView 重录（30ms 节流）。仅 invalidate 独立 View 不会让
     * Column 的 DrawModifier 重新执行，所以必须打到 AndroidComposeView 上。
     */
    public static void requestRedraw(View from) {
        if (!embedActive) return;
        long now = SystemClock.uptimeMillis();
        if (now - lastHostInvalidate < 28L) return;
        View host = findComposeHost();
        if (host == null) return;
        try { if (!host.isShown()) return; } catch (Throwable ignored) { }
        lastHostInvalidate = now;
        try {
            host.invalidate();
        } catch (Throwable ignored) { }
    }

    private static View findComposeHost() {
        WeakReference<View> ref = composeHost;
        View host = ref != null ? ref.get() : null;
        if (host != null && host.isAttachedToWindow()) return host;
        View root = null;
        View v = visualizer != null ? visualizer.get() : null;
        if (v == null) v = lyricFx != null ? lyricFx.get() : null;
        if (v != null) root = v.getRootView();
        if (root == null) return null;
        host = findComposeView(root);
        if (host != null) composeHost = new WeakReference<>(host);
        return host;
    }

    private static View findComposeView(View v) {
        if (v == null) return null;
        String cn = v.getClass().getName();
        if (cn.endsWith("AndroidComposeView") || cn.endsWith("AndroidComposeViewTransparent")) {
            return v;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View r = findComposeView(g.getChildAt(i));
                if (r != null) return r;
            }
        }
        return null;
    }
}
