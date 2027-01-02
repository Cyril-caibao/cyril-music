package com.cyril.app;

import android.os.SystemClock;

import java.lang.reflect.Method;

/**
 * 4.1.4：播放页唱片机使用的播放状态探测（120ms 缓存，避免 30fps 反射开销）。
 * 与 MusicBridge 相同的 AppContainer → PlaybackManager → StateFlow<PlaybackUi> 反射链；
 * 失败时退回 CyrPcmBus 实时音频流探测。
 */
public final class CyrVinylState {
    private static final long CACHE_MS = 120L;
    private static volatile long lastAt;
    private static volatile boolean lastPlaying;
    private static volatile Method mGetContainer;
    private static volatile Method mGetPlayback;
    private static volatile Method mGetState;
    private static volatile Method mGetValue;
    private static volatile Method mIsPlaying;

    private CyrVinylState() { }

    public static boolean isPlaying() {
        long now = SystemClock.uptimeMillis();
        if (now - lastAt < CACHE_MS) return lastPlaying;
        boolean r = false;
        try {
            Object app = AppCtxProvider.app();
            if (app != null) {
                Method gc = mGetContainer;
                if (gc == null) {
                    gc = app.getClass().getMethod("getContainer");
                    mGetContainer = gc;
                }
                Object container = gc.invoke(app);
                if (container != null) {
                    Method gp = mGetPlayback;
                    if (gp == null) {
                        gp = container.getClass().getMethod("getPlayback");
                        mGetPlayback = gp;
                    }
                    Object playback = gp.invoke(container);
                    if (playback != null) {
                        Method gs = mGetState;
                        if (gs == null) {
                            gs = playback.getClass().getMethod("getState");
                            mGetState = gs;
                        }
                        Object flow = gs.invoke(playback);
                        if (flow != null) {
                            Method gv = mGetValue;
                            if (gv == null) {
                                gv = flow.getClass().getMethod("getValue");
                                mGetValue = gv;
                            }
                            Object ui = gv.invoke(flow);
                            if (ui != null) {
                                Method ip = mIsPlaying;
                                if (ip == null) {
                                    ip = ui.getClass().getMethod("isPlaying");
                                    mIsPlaying = ip;
                                }
                                Object v = ip.invoke(ui);
                                r = v instanceof Boolean && (Boolean) v;
                            }
                        }
                    }
                }
            }
        } catch (Throwable ignored) {
            r = false;
        }
        if (!r) {
            try {
                if (CyrPcmBus.isLive(System.currentTimeMillis(), 900L)) r = true;
            } catch (Throwable ignored) { }
        }
        lastAt = now;
        lastPlaying = r;
        return r;
    }
}