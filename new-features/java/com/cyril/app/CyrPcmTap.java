package com.cyril.app;

import androidx.media3.common.audio.AudioProcessor;
import androidx.media3.common.audio.BaseAudioProcessor;

import java.nio.ByteBuffer;

/**
 * 4.0.65：挂在 ExoPlayer 音频处理链里的透传 PCM 采集器。
 *
 * 参考开源项目 Koda (VisualizerAudioProcessor)、Nevumi (VisualizerAudioProcessor)
 * 与 LISTEN.moe (VisualizerAudioProcessor)：把已经解码、准备送往 AudioTrack 的
 * PCM 复制一份单声道混合数据到 {@link CyrPcmBus}，原样放行音频缓冲区。
 * 因为读取的是应用自己解码出的数据，无需 RECORD_AUDIO 权限，也不使用系统录音接口。
 */
public final class CyrPcmTap extends BaseAudioProcessor {
    private int rate = 44100;
    private int channels = 2;
    private int encoding = 2; // ENCODING_PCM_16BIT
    private float[] mono = new float[4096];

    @Override
    protected AudioProcessor.AudioFormat onConfigure(AudioProcessor.AudioFormat inputAudioFormat) {
        if (inputAudioFormat == null) return AudioProcessor.AudioFormat.NOT_SET;
        int enc = inputAudioFormat.encoding;
        if (sampleBytes(enc) <= 0) return AudioProcessor.AudioFormat.NOT_SET;
        int sr = inputAudioFormat.sampleRate;
        int ch = inputAudioFormat.channelCount;
        if (sr <= 0 || ch <= 0 || ch > 32) return AudioProcessor.AudioFormat.NOT_SET;
        this.rate = sr;
        this.channels = ch;
        this.encoding = enc;
        return inputAudioFormat; // 原样透传，保持处理器处于 active 状态
    }

    @Override
    public void queueInput(ByteBuffer inputBuffer) {
        if (inputBuffer == null || !inputBuffer.hasRemaining()) return;
        int pos = inputBuffer.position();
        int lim = inputBuffer.limit();
        int bps = sampleBytes(encoding);
        int frameBytes = bps * channels;

        if (frameBytes > 0 && CyrPcmBus.consumerActive()) {
            int frames = (lim - pos) / frameBytes;
            if (frames > 0) {
                if (mono.length < frames) mono = new float[frames];
                for (int f = 0; f < frames; f++) {
                    int base = pos + f * frameBytes;
                    float sum = 0f;
                    for (int c = 0; c < channels; c++) {
                        sum += readSample(inputBuffer, base + c * bps, encoding);
                    }
                    mono[f] = sum / channels;
                }
                CyrPcmBus.push(mono, frames, rate, channels);
            }
        }

        // 原样放行 PCM 给后续的 SilenceSkipping / Sonic / AudioTrack
        ByteBuffer out = replaceOutputBuffer(lim - pos);
        out.put(inputBuffer);
        inputBuffer.position(lim);
        out.flip();
    }

    private static int sampleBytes(int enc) {
        if (enc == 2 || enc == 268435456) return 2;               // PCM 16-bit LE/BE
        if (enc == 4 || enc == 22 || enc == 1610612736) return 4; // float / 32-bit LE/BE
        if (enc == 3) return 1;                                   // PCM 8-bit
        if (enc == 21 || enc == 1342177280) return 3;             // PCM 24-bit LE/BE
        return 0;
    }

    private static float readSample(ByteBuffer b, int off, int enc) {
        switch (enc) {
            case 2: { // 16-bit little endian
                int v = (b.get(off) & 0xFF) | (b.get(off + 1) << 8);
                return ((short) v) / 32768f;
            }
            case 268435456: { // 16-bit big endian
                int v = (b.get(off) << 8) | (b.get(off + 1) & 0xFF);
                return ((short) v) / 32768f;
            }
            case 4: { // float little endian
                int v = (b.get(off) & 0xFF)
                        | ((b.get(off + 1) & 0xFF) << 8)
                        | ((b.get(off + 2) & 0xFF) << 16)
                        | ((b.get(off + 3) & 0xFF) << 24);
                return Float.intBitsToFloat(v);
            }
            case 3: { // 8-bit unsigned
                return ((b.get(off) & 0xFF) - 128) / 128f;
            }
            case 21: { // 24-bit little endian
                int v = (b.get(off) & 0xFF)
                        | ((b.get(off + 1) & 0xFF) << 8)
                        | (b.get(off + 2) << 16);
                return v / 8388608f;
            }
            case 1342177280: { // 24-bit big endian
                int v = (b.get(off) << 16)
                        | ((b.get(off + 1) & 0xFF) << 8)
                        | (b.get(off + 2) & 0xFF);
                return v / 8388608f;
            }
            case 22: { // 32-bit int little endian
                int v = (b.get(off) & 0xFF)
                        | ((b.get(off + 1) & 0xFF) << 8)
                        | ((b.get(off + 2) & 0xFF) << 16)
                        | (b.get(off + 3) << 24);
                return v / 2147483648f;
            }
            case 1610612736: { // 32-bit int big endian
                int v = (b.get(off) << 24)
                        | ((b.get(off + 1) & 0xFF) << 16)
                        | ((b.get(off + 2) & 0xFF) << 8)
                        | (b.get(off + 3) & 0xFF);
                return v / 2147483648f;
            }
            default:
                return 0f;
        }
    }
}