package com.cyril.app;

import androidx.compose.ui.graphics.GraphicsLayerScope;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;

/**
 * 4.0.90：挂在 PlayerApp 根内容 Column 上的 graphicsLayer 块，把 Clear 实时折射 RenderEffect 写入图层。
 * 单例以保持 Compose 修饰符节点稳定，避免每次重组重建图层。旧版 Compose 的
 * GraphicsLayerModifierKt.graphicsLayer(Modifier, block) 已支持 RenderEffect。
 */
public final class CyrComposeGlassLayer implements Function1<Object, Unit> {
    public static final CyrComposeGlassLayer INSTANCE = new CyrComposeGlassLayer();

    private CyrComposeGlassLayer() { }

    @Override public Unit invoke(Object scope) {
        if (scope instanceof GraphicsLayerScope) {
            ((GraphicsLayerScope) scope).setRenderEffect(CyrComposeClearGlass.composeEffect());
        }
        return Unit.INSTANCE;
    }
}
