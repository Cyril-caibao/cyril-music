package androidx.compose.ui.graphics;

/** javac 编译桩；运行时使用 Compose 的 GraphicsLayerScope。 */
public interface GraphicsLayerScope {
    RenderEffect getRenderEffect();
    void setRenderEffect(RenderEffect renderEffect);
}
