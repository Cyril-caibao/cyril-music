package androidx.compose.ui.node;

import androidx.compose.ui.layout.LayoutCoordinates;

/** 编译期桩：运行时使用 APK classes13.dex 里的真实 GlobalPositionAwareModifierNode。 */
public interface GlobalPositionAwareModifierNode extends DelegatableNode {
    void onGloballyPositioned(LayoutCoordinates coordinates);
}
