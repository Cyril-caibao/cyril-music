package androidx.compose.ui.graphics.drawscope;

import androidx.compose.ui.graphics.Canvas;

/** 编译期桩：运行时使用 APK classes13.dex 里的真实 DrawContext。 */
public interface DrawContext {
    Canvas getCanvas();
    void setCanvas(Canvas canvas);
}
