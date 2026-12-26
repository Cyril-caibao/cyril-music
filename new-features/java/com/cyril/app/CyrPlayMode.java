package com.cyril.app;

import android.widget.Toast;

import com.multitrack.app.player.AppContainer;

import java.lang.reflect.Method;

/**
 * 4.0.62：播放页循环 / 随机合并为一个模式键。
 * 顺序 → 列表循环 → 单曲循环 → 随机 → 顺序，四态循环。
 * 不修改原 PlaybackManager；只通过它公开的 cycleRepeat / toggleShuffle 组合状态。
 */
public final class CyrPlayMode {
    private CyrPlayMode() { }

    /** 与 ToolActionRow 的单一播放模式按钮共享同一套文案。 */
    public static String label(int repeatMode, boolean shuffle) {
        if (shuffle) return "随机";
        if (repeatMode == 1) return "单曲循环";
        if (repeatMode == 2) return "列表循环";
        return "顺序";
    }

    public static void cycle(AppContainer container) {
        if (container == null) return;
        try {
            Object playback = container.getClass().getMethod("getPlayback").invoke(container);
            if (playback == null) return;
            boolean shuffle = uiBool(playback, "getShuffle");
            int repeat = uiInt(playback, "getRepeatMode");
            String next;
            if (shuffle) {
                // 随机 → 顺序：关闭随机，并确保 repeat=OFF(0)
                call(playback, "toggleShuffle");
                for (int i = 0; i < 3 && uiInt(playback, "getRepeatMode") != 0; i++) {
                    call(playback, "cycleRepeat");
                }
                next = label(0, false);
            } else if (repeat == 0) {
                // 顺序 → 列表循环（0 → 2）
                call(playback, "cycleRepeat");
                next = label(2, false);
            } else if (repeat == 2) {
                // 列表循环 → 单曲循环（2 → 1）
                call(playback, "cycleRepeat");
                next = label(1, false);
            } else {
                // 单曲循环 → 随机（1 → 0，再打开随机）
                call(playback, "cycleRepeat");
                call(playback, "toggleShuffle");
                next = label(0, true);
            }
            android.content.Context ctx = CyrActivityRef.context();
            if (ctx != null) {
                Toast.makeText(ctx, "播放模式：" + next, Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable ignored) {
        }
    }

    private static void call(Object target, String name) {
        try {
            Method m = target.getClass().getMethod(name);
            m.setAccessible(true);
            m.invoke(target);
        } catch (Throwable ignored) {
        }
    }

    private static Object ui(Object playback) {
        try {
            Object flow = playback.getClass().getMethod("getState").invoke(playback);
            return flow.getClass().getMethod("getValue").invoke(flow);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static int uiInt(Object playback, String getter) {
        try {
            Object ui = ui(playback);
            if (ui == null) return 0;
            Object v = ui.getClass().getMethod(getter).invoke(ui);
            return v instanceof Number ? ((Number) v).intValue() : 0;
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static boolean uiBool(Object playback, String getter) {
        try {
            Object ui = ui(playback);
            if (ui == null) return false;
            Object v = ui.getClass().getMethod(getter).invoke(ui);
            return v instanceof Boolean && (Boolean) v;
        } catch (Throwable ignored) {
            return false;
        }
    }
}
