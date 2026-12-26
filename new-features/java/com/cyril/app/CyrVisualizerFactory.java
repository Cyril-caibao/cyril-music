package com.cyril.app;

import android.content.Context;
import android.view.View;

import kotlin.jvm.functions.Function1;

/** 4.0.62：给 Compose AndroidView 提供播放页频谱 View。 */
public final class CyrVisualizerFactory implements Function1<Context, View> {
    @Override
    public View invoke(Context context) {
        return new CyrVisualizerView(context);
    }
}
