package com.cyril.app;

import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.os.Build;
import android.util.Log;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.AndroidCanvas_androidKt;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.ui.graphics.drawscope.DrawContext;
import androidx.compose.ui.node.DrawModifierNode;
import androidx.compose.ui.node.ModifierNodeElement;

/**
 * 4.0.94: bottom navigation Clear glass, drawn with our own Android RenderNode.
 *
 * 4.0.93 device diagnostics showed: calls=576 r=2 s=1 d=1 ap=1, then failed.
 * The first frame really recorded the page content, attached the Clear RenderEffect and
 * replayed the RenderNode (d=1). On the next frame the second setRenderEffect() call failed
 * and the permanent fail() forced the PixelCopy fallback (wrong position / mirrored).
 *
 * 4.0.94 fixes:
 *  - Attach the RenderEffect to the RenderNode only once (nodeEffect == effect). The
 *    RuntimeShader backing the effect is mutable: uniform updates are picked up on every
 *    replay, so setRenderEffect never has to be called again.
 *  - Failures are no longer permanent: lastDrawOk tracks the latest frame and the PixelCopy
 *    fallback is only used while the RenderNode path is not currently succeeding. The next
 *    frame retries automatically.
 *  - First error string is preserved for the on-screen HUD.
 */
public final class CyrComposeGlassDraw {
    private static final String TAG = "CyrGlassDraw";

    private static RenderNode contentNode;
    private static int nodeW = -1, nodeH = -1;
    private static RenderEffect nodeEffect;
    private static boolean loggedRecordFail = false, loggedDrawFail = false;

    // 4.0.93 diagnostics
    static volatile int drawCalls = 0;
    static volatile int recordOk = 0;
    static volatile int setOk = 0;
    static volatile int drawOk = 0;
    static volatile boolean appliedOnce = false;
    static volatile boolean lastDrawOk = false;
    static volatile String lastError = "";
    static volatile String firstError = "";

    private CyrComposeGlassDraw() { }

    /** Appends the glass content-rendering node to a Modifier chain. */
    public static Modifier withGlass(Modifier modifier) {
        if (modifier == null) return null;
        return modifier.then(new GlassElement());
    }

    static void noteError(String where, Throwable t) {
        String msg = t == null ? "" : (t.getClass().getSimpleName() + ":" + t.getMessage());
        if (msg.length() > 70) msg = msg.substring(0, 70);
        String s = where + (msg.isEmpty() ? "" : (" " + msg));
        lastError = s;
        if (firstError.isEmpty()) firstError = s;
    }

    static String stats() {
        String err = !firstError.isEmpty() ? firstError : lastError;
        return "calls=" + drawCalls + " r=" + recordOk + " s=" + setOk + " d=" + drawOk
                + " ap=" + (appliedOnce ? 1 : 0) + " ok=" + (lastDrawOk ? 1 : 0)
                + (err.isEmpty() ? "" : (" err=" + err));
    }

    static final class GlassElement extends ModifierNodeElement {
        @Override public Modifier.Node create() {
            return new GlassNode();
        }

        @Override public void update(Modifier.Node node) { }

        @Override public boolean equals(Object other) {
            return other == this || other instanceof GlassElement;
        }

        @Override public int hashCode() {
            return 0x43797247;
        }
    }

    static final class GlassNode extends Modifier.Node implements DrawModifierNode {
        @Override public void draw(ContentDrawScope scope) {
            drawCalls++;
            // 4.1.2: 本帧若走 fallback，独立频谱/特效 View 自行绘制；成功录制后再置 true
            CyrGlassEmbed.setEmbedActive(false);
            DrawContext dc = scope.getDrawContext();
            androidx.compose.ui.graphics.Canvas composeCanvas = dc.getCanvas();
            android.graphics.Canvas orig = AndroidCanvas_androidKt.getNativeCanvas(composeCanvas);
            if (orig == null || Build.VERSION.SDK_INT < 31 || !orig.isHardwareAccelerated()) {
                lastDrawOk = false;
                if (firstError.isEmpty()) lastError = "no-hw";
                scope.drawContent();
                return;
            }
            RenderEffect effect = CyrComposeClearGlass.nativeEffect();
            int w = CyrComposeClearGlass.geoW();
            int h = CyrComposeClearGlass.geoH();
            if (effect == null || w <= 0 || h <= 0) {
                lastDrawOk = false;
                if (firstError.isEmpty()) {
                    lastError = "eff=" + (effect != null ? 1 : 0) + " geo=" + w + "x" + h;
                }
                scope.drawContent();
                return;
            }
            // 4.0.95: CyrComposeClearGlass rebuilds its RenderEffect whenever uniforms change.
            // Swap in a fresh RenderNode for the new effect (and for any size change) so we
            // never have to call setRenderEffect again on a node that is already in the
            // window display list; when effect + geometry are unchanged we just re-record
            // the existing node every frame with the live content.
            if (contentNode == null || nodeEffect != effect || nodeW != w || nodeH != h) {
                RenderNode fresh = new RenderNode("CyrGlassContent");
                fresh.setPosition(0, 0, w, h);
                boolean set = fresh.setRenderEffect(effect);
                if (!set) {
                    lastDrawOk = false;
                    noteError("setRenderEffect=false", null);
                    scope.drawContent();
                    return;
                }
                contentNode = fresh;
                nodeEffect = effect;
                nodeW = w;
                nodeH = h;
                setOk++;
            }
            android.graphics.RecordingCanvas rec;
            try {
                rec = contentNode.beginRecording(w, h);
            } catch (Throwable t) {
                lastDrawOk = false;
                noteError("begin", t);
                if (!loggedRecordFail) {
                    loggedRecordFail = true;
                    Log.w(TAG, "beginRecording failed", t);
                }
                scope.drawContent();
                return;
            }
            androidx.compose.ui.graphics.Canvas recCanvas = AndroidCanvas_androidKt.Canvas(rec);
            boolean recorded = false;
            try {
                dc.setCanvas(recCanvas);
                scope.drawContent();
                // 4.1.2: 频谱/歌词特效进入同一录制画布，由 Clear Shader 真实折射+色散
                CyrGlassEmbed.drawInto(rec, w, h);
                recorded = true;
                recordOk++;
            } catch (Throwable t) {
                lastDrawOk = false;
                noteError("record", t);
                if (!loggedRecordFail) {
                    loggedRecordFail = true;
                    Log.w(TAG, "record drawContent failed", t);
                }
            } finally {
                try { contentNode.endRecording(); } catch (Throwable ignored) { }
                dc.setCanvas(composeCanvas);
            }
            if (!recorded) {
                scope.drawContent();
                return;
            }
            try {
                orig.drawRenderNode(contentNode);
                drawOk++;
                appliedOnce = true;
                lastDrawOk = true;
                lastError = "";
                CyrGlassEmbed.setEmbedActive(true);
            } catch (Throwable t) {
                lastDrawOk = false;
                noteError("draw", t);
                if (!loggedDrawFail) {
                    loggedDrawFail = true;
                    Log.w(TAG, "drawRenderNode failed", t);
                }
                scope.drawContent();
            }
        }
    }
}