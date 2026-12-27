package com.cyril.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.widget.Toast;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/** 4.0.89：设置页入口，打开玻璃界面 / Clear / 旧版切换设置页。 */
public final class CyrGlassUiSettingsClick implements Function0<Unit> {
    @Override public Unit invoke() {
        final Context ctx = CyrActivityRef.context();
        if (ctx == null) return Unit.INSTANCE;
        try {
            Intent it = new Intent(ctx, CyrGlassSettingsActivity.class);
            if (!(ctx instanceof Activity)) it.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(it);
        } catch (Throwable t) {
            Toast.makeText(ctx, "无法打开玻璃界面设置", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}
