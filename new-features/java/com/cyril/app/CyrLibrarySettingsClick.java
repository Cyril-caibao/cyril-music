package com.cyril.app;

import android.content.Context;
import android.content.Intent;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/** 设置页“资料库整理”行的点击回调。 */
public final class CyrLibrarySettingsClick implements Function0<Unit> {
    @Override
    public Unit invoke() {
        try {
            Context c = AppCtxProvider.app();
            if (c != null) {
                Intent i = new Intent(c, CyrGlassSettingsActivity.class);
                i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                c.startActivity(i);
            }
        } catch (Throwable ignored) {
        }
        return Unit.INSTANCE;
    }
}
