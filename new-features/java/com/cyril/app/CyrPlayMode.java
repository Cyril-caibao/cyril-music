package com.cyril.app;

import android.widget.Toast;

import com.multitrack.app.player.AppContainer;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * 4.0.62：播放页循环 / 随机合并为一个模式键。
 * 顺序 → 列表循环 → 单曲循环 → 随机 → 顺序，四态循环。
 * 不修改原 PlaybackManager；只通过它公开的 cycleRepeat / toggleShuffle 组合状态。
 *
 * 4.1.7：切换前读取 PlaybackManager 当前真实状态（manualShuffle 字段 + MediaController.getRepeatMode），
 * 不再依赖可能滞后的 UI State；否则快速切换或“随机 → 顺序”时实际 repeat 可能停在列表循环，
 * 出现文字/图标显示“顺序”但实际仍循环播放的问题。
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
            boolean shuffle = shuffleNow(playback);
            int repeat = repeatNow(playback);
            String next;
            if (shuffle) {
                // 随机 → 顺序：关闭随机，并把真实 repeat 精确设为 OFF(0)
                call(playback, "toggleShuffle");
                setRepeat(playback, 0);
                next = label(0, false);
            } else if (repeat == 0) {
                // 顺序 → 列表循环（0 → 2）
                setRepeat(playback, 2);
                next = label(2, false);
            } else if (repeat == 2) {
                // 列表循环 → 单曲循环（2 → 1）
                setRepeat(playback, 1);
                next = label(1, false);
            } else {
                // 单曲循环 → 随机（1 → 0，再打开随机）
                setRepeat(playback, 0);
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

    /** 直接设置 MediaController 的目标 repeatMode（0 顺序 / 1 单曲 / 2 列表），避免连续 cycle 读到异步缓存旧值。 */
    private static void setRepeat(Object playback, int mode) {
        try {
            Field f = playback.getClass().getDeclaredField("controller");
            f.setAccessible(true);
            Object c = f.get(playback);
            if (c != null) {
                Method m = c.getClass().getMethod("setRepeatMode", int.class);
                m.setAccessible(true);
                m.invoke(c, Integer.valueOf(mode));
                return;
            }
        } catch (Throwable ignored) { }
        // 兜底：没有 controller 时按 cycle 到目标值（UI 状态通常已同步）
        for (int i = 0; i < 3 && uiInt(playback, "getRepeatMode") != mode; i++) {
            call(playback, "cycleRepeat");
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

    /** 读取 MediaController 的真实 repeatMode，读不到再退回 UI 状态。 */
    private static int repeatNow(Object playback) {
        try {
            Field f = playback.getClass().getDeclaredField("controller");
            f.setAccessible(true);
            Object c = f.get(playback);
            if (c != null) {
                Object v = c.getClass().getMethod("getRepeatMode").invoke(c);
                if (v instanceof Number) return ((Number) v).intValue();
            }
        } catch (Throwable ignored) { }
        return uiInt(playback, "getRepeatMode");
    }

    /** 读取 PlaybackManager.manualShuffle（同步变化），读不到再退回 UI 状态。 */
    private static boolean shuffleNow(Object playback) {
        try {
            Field f = playback.getClass().getDeclaredField("manualShuffle");
            f.setAccessible(true);
            Object v = f.get(playback);
            if (v instanceof Boolean) return (Boolean) v;
        } catch (Throwable ignored) { }
        return uiBool(playback, "getShuffle");
    }
}
