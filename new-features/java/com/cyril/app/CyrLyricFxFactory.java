package com.cyril.app;

import android.content.Context;
import android.view.View;

import kotlin.jvm.functions.Function1;

/** 4.0.69：给 Compose AndroidView 提供歌词触发特效的全屏透明 View。 */
public final class CyrLyricFxFactory implements Function1<Context, View> {
    @Override
    public View invoke(Context context) {
        return new CyrLyricFxView(context);
    }
}