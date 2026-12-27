package androidx.compose.ui.graphics.drawscope;

/** 编译期桩：运行时使用 APK classes13.dex 里的真实 ContentDrawScope。 */
public interface ContentDrawScope extends DrawScope {
    void drawContent();
}
