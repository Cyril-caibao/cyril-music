package androidx.compose.ui.node;

import androidx.compose.ui.graphics.drawscope.ContentDrawScope;

/** 编译期桩：运行时使用 APK classes13.dex 里的真实 DrawModifierNode。 */
public interface DrawModifierNode extends DelegatableNode {
    void draw(ContentDrawScope scope);
}
