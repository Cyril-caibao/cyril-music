package com.cyril.app;

/**
 * 4.0.66：进程内 PCM 总线（参考 Koda / Nevumi / LISTEN.moe 的 AudioProcessor 方案）。
 *
 * 播放器（ExoPlayer / Media3）自己解码出的 PCM 会经过音频处理链；CyrPcmTap 在
 * FxAudioProcessor 之后复制一份单声道混音到本环形缓冲，播放页直接对这份 PCM 做 FFT。
 * 不调用系统 Visualizer / 录音接口，不需要 RECORD_AUDIO，不触发隐私指示灯。
 *
 * 4.0.66：缓冲扩大到 65536 帧，并支持按延迟取窗（64kHz 下 100ms 仍能容纳），
 * 用于补偿 AudioTrack 输出缓冲带来的「频谱比实际听到的声音提前」问题。
 */
public final class CyrPcmBus {
    private static final int CAP = 65536;
    private static final int MASK = CAP - 1;

    private static final float[] RING = new float[CAP];
    private static int sWrite;
    private static int sTotal;
    private static int sRate = 44100;
    private static int sChannels = 2;
    private static long sLastFeedAt;
    private static int sSeq;
    private static volatile boolean sConsumer;

    private CyrPcmBus() {
    }

    /** 4.1.2: 播放页频谱是否可见；后台/息屏时音频线程完全跳过 PCM 复制与混音。 */
    public static void setConsumerActive(boolean active) {
        sConsumer = active;
    }

    public static boolean consumerActive() {
        return sConsumer;
    }

    /** 音频线程调用：写入一段单声道（多声道已混合）的 PCM 浮点采样。 */
    public static void push(float[] src, int count, int sampleRate, int channels) {
        if (!sConsumer) return;
        if (src == null || count <= 0) return;
        synchronized (CyrPcmBus.class) {
            pushLocked(src, count, sampleRate, channels);
        }
    }

    private static void pushLocked(float[] src, int count, int sampleRate, int channels) {
        if (count > src.length) count = src.length;
        if (sampleRate > 0) sRate = sampleRate;
        if (channels > 0) sChannels = channels;
        int w = sWrite;
        for (int i = 0; i < count; i++) {
            float v = src[i];
            if (Float.isNaN(v) || Float.isInfinite(v)) v = 0f;
            if (v > 1.5f) v = 1.5f;
            if (v < -1.5f) v = -1.5f;
            RING[w] = v;
            w = (w + 1) & MASK;
        }
        sWrite = w;
        sTotal += count;
        sLastFeedAt = System.currentTimeMillis();
        sSeq++;
    }

    /** UI 线程调用：按时间顺序取出最近 count 个采样；不足部分填 0。 */
    public static synchronized void fillLatest(float[] dst, int count) {
        fillLatestDelayed(dst, count, 0L);
    }

    /**
     * 取出「距今 delayMs 毫秒之前结束」的连续 count 个采样（模拟实际听到的声音时刻），
     * 不足部分填 0。delayMs=0 等价于最新数据。
     */
    public static synchronized void fillLatestDelayed(float[] dst, int count, long delayMs) {
        if (dst == null || count <= 0) return;
        if (count > dst.length) count = dst.length;
        if (count > CAP) count = CAP;
        int delayFrames = 0;
        if (delayMs > 0) {
            long d = (long) sRate * delayMs / 1000L;
            if (d > CAP - count) d = CAP - count;
            delayFrames = (int) d;
        }
        int end = sWrite - delayFrames;          // 右开区间
        int available = sTotal - delayFrames;    // 延迟点之前已有的采样总数
        int n = Math.min(count, available);
        if (n < 0) n = 0;
        int pad = count - n;
        for (int i = 0; i < pad; i++) dst[i] = 0f;
        int start = end - n;
        for (int i = 0; i < n; i++) {
            dst[pad + i] = RING[(start + i) & MASK];
        }
    }

    public static synchronized int sampleRate() {
        return sRate > 0 ? sRate : 44100;
    }

    public static synchronized int channels() {
        return sChannels;
    }

    public static synchronized long lastFeedAt() {
        return sLastFeedAt;
    }

    public static synchronized int sequence() {
        return sSeq;
    }

    public static synchronized long totalFrames() {
        return sTotal;
    }

    public static synchronized boolean isLive(long nowMs, long maxAgeMs) {
        return sTotal > 0 && sLastFeedAt > 0L && nowMs - sLastFeedAt <= maxAgeMs;
    }
}