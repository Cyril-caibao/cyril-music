package com.cyril.app;

import android.content.Context;
import android.widget.Toast;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.0.89：设置页（歌曲库及标签 → 界面）中的「一键恢复旧版界面」按钮。
 * 点一下同时关闭 Glasmio 新 CYR 玻璃界面与 Clear 底栏，并恢复旧版液态玻璃材质开关。
 */
public final class CyrRestoreOldUiClick implements Function0<Unit> {
    @Override public Unit invoke() {
        final Context ctx = CyrActivityRef.context();
        if (ctx == null) return Unit.INSTANCE;
        try {
            CyrGlassPrefs.setGlasmioUi(ctx, false);
            CyrGlassPrefs.setNavClear(ctx, false);
            CyrGlassPrefs.setLiquid(ctx, true);
            Toast.makeText(ctx, "已恢复旧版界面：底栏立即恢复，CYR 编码页重启 App 后恢复 4.0.86 旧版界面",
                    Toast.LENGTH_LONG).show();
        } catch (Throwable t) {
            Toast.makeText(ctx, "恢复旧版界面失败", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}
