package com.cyril.app;

import android.content.Context;
import android.view.View;
import kotlin.jvm.functions.Function1;

/** 4.0.87：AndroidView 工厂 —— 播放页底部导航栏 Clear 玻璃叠层。 */
public final class CyrNavClearFactory implements Function1<Context, View> {
    @Override public View invoke(Context context) {
        return new CyrNavClearView(context);
    }
}