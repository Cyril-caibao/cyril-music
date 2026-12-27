package com.cyril.app;

import androidx.compose.ui.Modifier;
import androidx.compose.ui.layout.LayoutCoordinates;
import androidx.compose.ui.node.GlobalPositionAwareModifierNode;
import androidx.compose.ui.node.ModifierNodeElement;

import java.lang.reflect.Method;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * 4.0.97: reports the bounds of the library / queue search fields to CyrComposeClearGlass so
 * the real-time Clear RenderEffect shader renders glass on them (same material as the bottom
 * navigation capsule). The node draws nothing itself; it only observes layout coordinates.
 */
public final class CyrSearchGlassDraw {
    private static final AtomicInteger IDS = new AtomicInteger(1);

    private CyrSearchGlassDraw() { }

    public static Modifier withSearchGlass(Modifier modifier) {
        if (modifier == null) return null;
        return modifier.then(new SearchGlassElement());
    }

    static final class SearchGlassElement extends ModifierNodeElement {
        @Override public Modifier.Node create() {
            return new SearchGlassNode(IDS.getAndIncrement());
        }

        @Override public void update(Modifier.Node node) { }

        @Override public boolean equals(Object other) {
            return other == this || other instanceof SearchGlassElement;
        }

        @Override public int hashCode() {
            return 0x43797253;
        }
    }

    static final class SearchGlassNode extends Modifier.Node implements GlobalPositionAwareModifierNode {
        private final int id;
        private boolean reported;

        SearchGlassNode(int id) {
            this.id = id;
        }

        @Override public void onGloballyPositioned(LayoutCoordinates coordinates) {
            if (coordinates == null) return;
            try {
                // LayoutCoordinates has mangled getSize-YbymL2g; look it up on the public
                // interface (the concrete NodeCoordinator may be non-public, which would make
                // reflection on getClass() fail with IllegalAccessException).
                Class<?> lcIface = Class.forName("androidx.compose.ui.layout.LayoutCoordinates");
                Object sizeObj = lcIface.getMethod("getSize-YbymL2g").invoke(coordinates);
                long size = ((Long) sizeObj).longValue();
                Object posObj = null;
                try {
                    Class<?> k = Class.forName("androidx.compose.ui.layout.LayoutCoordinatesKt");
                    for (Method m : k.getMethods()) {
                        if ("positionInRoot".equals(m.getName()) && m.getParameterTypes().length == 1) {
                            posObj = m.invoke(null, coordinates);
                            break;
                        }
                    }
                } catch (Throwable ignored) { }
                if (posObj == null) return;
                long pos = ((Long) posObj).longValue();
                // Compose packs the first float (width / x) in the high 32 bits, second in low.
                float x = Float.intBitsToFloat((int) (pos >> 32));
                float y = Float.intBitsToFloat((int) (pos & 0xffffffffL));
                float w = Float.intBitsToFloat((int) (size >> 32));
                float h = Float.intBitsToFloat((int) (size & 0xffffffffL));
                if (w > 2f && h > 2f && x == x && y == y && w == w && h == h) {
                    reported = true;
                    CyrComposeClearGlass.setSearchRect(id, x, y, w, h);
                }
            } catch (Throwable ignored) { }
        }

        @Override public void onDetach() {
            try {
                if (reported) CyrComposeClearGlass.clearSearchRect(id);
            } catch (Throwable ignored) { }
            reported = false;
            super.onDetach();
        }
    }
}
