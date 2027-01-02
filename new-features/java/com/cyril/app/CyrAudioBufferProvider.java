package com.cyril.app;

import androidx.media3.exoplayer.audio.DefaultAudioSink;

/**
 * 4.1.7：后台抗卡顿的 AudioTrack 缓冲策略。
 * Media3 默认 PCM 缓冲为 clamp(4*minBufferSize, 250ms, 750ms)，后台被系统压到小核时，
 * AutoEQ + AI 天音（ONNX）偶尔一次推理抖动就会把缓冲吃空。这里在保留 Media3 默认值的基础上，
 * 把 PCM 缓冲下限提高到 1200ms（约 220KB@48k/16bit 立体声），用更大的提前量吸收后台调度抖动；
 * 频谱同步延迟在 CyrVisualizerView 中按同一 1200ms 下限同步修正。
 */
public final class CyrAudioBufferProvider implements DefaultAudioSink.AudioTrackBufferSizeProvider {
    public static final CyrAudioBufferProvider INSTANCE = new CyrAudioBufferProvider();
    private static final int MIN_PCM_BUFFER_MS = 1200;

    private CyrAudioBufferProvider() { }

    @Override
    public int getBufferSizeInBytes(int minBufferSizeInBytes, int encoding, int outputMode,
                                    int pcmFrameSize, int sampleRate, int bitrate,
                                    double maxAudioTrackPlaybackSpeed) {
        int result = Math.max(0, minBufferSizeInBytes);
        try {
            int def = DefaultAudioSink.AudioTrackBufferSizeProvider.DEFAULT.getBufferSizeInBytes(
                    minBufferSizeInBytes, encoding, outputMode, pcmFrameSize, sampleRate,
                    bitrate, maxAudioTrackPlaybackSpeed);
            if (def > result) result = def;
        } catch (Throwable ignored) { }
        try {
            if (pcmFrameSize > 0 && sampleRate > 0) {
                double speed = maxAudioTrackPlaybackSpeed > 0.25 ? maxAudioTrackPlaybackSpeed : 1.0;
                long target = (long) sampleRate * pcmFrameSize * MIN_PCM_BUFFER_MS / 1000L;
                target = (long) (target * speed);
                if (target > Integer.MAX_VALUE - pcmFrameSize) target = Integer.MAX_VALUE - pcmFrameSize;
                int aligned = (int) (((target + pcmFrameSize - 1L) / pcmFrameSize) * pcmFrameSize);
                if (aligned > result) result = aligned;
            }
        } catch (Throwable ignored) { }
        return result;
    }
}
