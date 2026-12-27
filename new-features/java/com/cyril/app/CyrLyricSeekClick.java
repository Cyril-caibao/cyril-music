package com.cyril.app;

import android.content.Context;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.0.73：点击播放页歌词跳转到该句对应进度。
 * 不直接依赖 PlaybackManager 类型（新功能 Java 编译期不引入 App dex），
 * 通过当前 Application → CyrilApp.getContainer() → AppContainer.getPlayback() 反射拿到实例并调 seekTo(ms)。
 */
public final class CyrLyricSeekClick implements Function0<Unit> {
    private final long atMs;

    public CyrLyricSeekClick(long atMs) {
        this.atMs = Math.max(0L, atMs);
    }

    @Override public Unit invoke() {
        try {
            Object app = AppCtxProvider.app();
            if (app == null) {
                Context c = CyrActivityRef.context();
                if (c != null) app = c.getApplicationContext();
            }
            if (app == null) return Unit.INSTANCE;
            Object container = app.getClass().getMethod("getContainer").invoke(app);
            if (container == null) return Unit.INSTANCE;
            Object playback = container.getClass().getMethod("getPlayback").invoke(container);
            if (playback == null) return Unit.INSTANCE;
            playback.getClass().getMethod("seekTo", long.class).invoke(playback, atMs);
        } catch (Throwable ignored) { }
        return Unit.INSTANCE;
    }
}
