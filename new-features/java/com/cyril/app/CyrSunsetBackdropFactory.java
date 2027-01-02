package com.cyril.app;

import android.content.Context;
import android.view.View;

import kotlin.jvm.functions.Function1;

/** 4.3.2：给 Compose 根 Box 提供位于所有内容下方的日落动态背景 View。 */
public final class CyrSunsetBackdropFactory implements Function1<Context, View> {
    @Override
    public View invoke(Context context) {
        return new CyrSunsetBackdropView(context);
    }
}
