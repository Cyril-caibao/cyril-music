package com.cyril.app;

import android.os.SystemClock;

/**
 * 4.2.0：后台播放降载与播放恢复保护（替代 4.1.7 的延迟跳过策略）。
 *
 * 后台卡顿根因：
 *  1) LavaSR 的 STFT/Mel 在 4.1.7 的 skip 钩子之前就全量跑完了，skip 只跳过最后一步 ONNX；
 *  2) TinyBandMask（AI 降噪 / 天音带掩码）后台仍每 256 帧做 2 次 1024 点 FFT + 逐帧 sqrt；
 *  3) AutoEQ 自适应分析虽已冻结，但 10 段双声道双二阶滤波与逐样本的分析判断仍在后台全速跑。
 *
 * 4.2.0 做法：后台把 LavaSR 整块提前旁路（保持 ring/outQ 时序）、TinyBandMask 直接拷贝、
 * AutoEQ 自适应与滤波在后台整体旁路（手动 EQ / 低音架 / 限幅仍生效），回前台立即恢复。
 */
public final class CyrPlaybackPerf {
    private static volatile boolean foreground = true;
    private static volatile long lastBgMeterFlushMs = 0L;
    private static volatile boolean initialRestoreClaimed = false;
    private static volatile boolean maskResetPending = false;

    /** 4.2.0：供 FxAudioProcessor 逐样本直接读取（前台 true / 后台 false），后台跳过 AutoEQ。 */
    public static boolean runAutoEq = true;

    private CyrPlaybackPerf() { }

    /** 每次进程只允许 PlayerApp 初始恢复一次上次队列（4.1.9 加入，4.2.0 保留）。 */
    public static boolean shouldRestoreLast() {
        if (initialRestoreClaimed) return false;
        initialRestoreClaimed = true;
        return true;
    }

    /** MainActivity.onResume / onPause 调用。 */
    public static void setForeground(boolean fg) {
        boolean prev = foreground;
        foreground = fg;
        runAutoEq = fg;
        if (fg) {
            if (!prev) maskResetPending = true;
            lastBgMeterFlushMs = 0L;
        }
    }

    public static boolean isForeground() {
        return foreground;
    }

    /** 兼容旧调用：后台不做 AutoEQ 自适应重算。 */
    public static boolean allowAutoEqAnalysis() {
        return foreground;
    }

    /** 音频线程：后台电平表最多 ~350ms 刷新一次，避免高频分配。 */
    public static boolean allowMeterFlush() {
        if (foreground) return true;
        long now = SystemClock.uptimeMillis();
        if (now - lastBgMeterFlushMs >= 350L) {
            lastBgMeterFlushMs = now;
            return true;
        }
        return false;
    }

    /** EQ 是否真的有增益，全平直时跳过每样本 10 段双声道双二阶滤波。 */
    public static boolean eqActive(float[] eq) {
        if (eq == null) return false;
        int n = Math.min(eq.length, 10);
        for (int i = 0; i < n; i++) {
            float v = eq[i];
            if (v > 0.05f || v < -0.05f) return true;
        }
        return false;
    }

    /** 低音架是否启用；0dB 时跳过每样本双二阶滤波。 */
    public static boolean shelfActive(float bassDb) {
        return bassDb > 0.05f || bassDb < -0.05f;
    }

    /** 剖析界面假过载吸收：+0.1dBFS 内的 float 舍入按 0dBFS 处理。 */
    public static float cleanPeak(float a) {
        if (a > 1.0f && a <= 1.01158f) return 1.0f;
        return a;
    }

    /** 4.2.0：后台整块旁路 LavaSR（不再跑 STFT/Mel/ONNX），保持 outQ 时序连续。 */
    public static boolean skipAiInference() {
        return !foreground;
    }

    public static void aiBlockBegin() {
    }

    public static void aiBlockEnd() {
    }

    /** 4.2.0：后台旁路 TinyBandMask 的 FFT 处理，直接拷贝原始 PCM。 */
    public static boolean skipMaskInBackground() {
        return !foreground;
    }

    /** 后台切回前台时清一次 TinyBandMask 延迟缓存，避免旧缓冲造成回声。 */
    public static boolean consumeMaskReset() {
        if (!maskResetPending) return false;
        maskResetPending = false;
        return true;
    }
}
