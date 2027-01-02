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
            // 4.1.7：一键恢复旧版界面时同时关闭黑胶唱片主题，播放页也回到以前版本的方形封面。
            CyrVinylUi.setEnabledState(false);
            // 4.1.9：一键恢复旧版界面同时恢复多轨音乐编辑旧版界面（独立开关仍可在设置中单独切换）。
            CyrEditorOldUi.setOldState(true);
            Toast.makeText(ctx, "已恢复旧版界面：底栏、搜索栏、CYR 编码页、多轨编辑页与旧版播放页封面均已还原",
                    Toast.LENGTH_LONG).show();
            // 4.1.2: 立即重建当前界面，让两处 Compose 搜索框圆角(28dp→10dp)与 CYR 页面同步生效；
            // 播放由 PlaybackService 前台服务承载，重建 Activity 不会停止歌曲。
            android.app.Activity a = CyrActivityRef.get();
            if (a != null) a.recreate();
        } catch (Throwable t) {
            Toast.makeText(ctx, "恢复旧版界面失败", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}
