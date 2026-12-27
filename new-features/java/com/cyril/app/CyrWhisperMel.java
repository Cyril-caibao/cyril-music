package com.cyril.app;

/**
 * 纯 Java 的 Whisper log-mel 特征提取（16kHz 单声道，30 秒 = 480000 采样 → [80, 3000]）。
 * 与 HuggingFace WhisperFeatureExtractor 对齐：
 *   reflect pad 200 → STFT(n_fft=400, hop=160, periodic Hann) → 丢弃最后一帧 → power
 *   → 80 mel（201×80 滤波器来自 assets/cyr_mel80.bin，librosa Slaney 标准）→ log10
 *   → 最大动态范围 8 → (x + 4) / 4。
 */
public final class CyrWhisperMel {
    public static final int SAMPLE_RATE = 16000;
    public static final int N_SAMPLES = 480000; // 30s
    public static final int N_FFT = 400;
    public static final int HOP = 160;
    public static final int N_MELS = 80;
    public static final int FRAMES = 3000;
    public static final int N_FREQ = 201;

    private static final float[] HANN = new float[N_FFT];
    private static final float[] W25_C = new float[25 * 25];
    private static final float[] W25_S = new float[25 * 25];
    private static final float[] W16_C = new float[16 * 16];
    private static final float[] W16_S = new float[16 * 16];
    private static final float[] W400_C = new float[16 * 25];
    private static final float[] W400_S = new float[16 * 25];

    static {
        for (int n = 0; n < N_FFT; n++) {
            HANN[n] = (float) (0.5 - 0.5 * Math.cos(2.0 * Math.PI * n / N_FFT));
        }
        for (int n = 0; n < 25; n++) {
            for (int k = 0; k < 25; k++) {
                double a = -2.0 * Math.PI * n * k / 25.0;
                W25_C[n * 25 + k] = (float) Math.cos(a);
                W25_S[n * 25 + k] = (float) Math.sin(a);
            }
        }
        for (int n = 0; n < 16; n++) {
            for (int k = 0; k < 16; k++) {
                double a = -2.0 * Math.PI * n * k / 16.0;
                W16_C[n * 16 + k] = (float) Math.cos(a);
                W16_S[n * 16 + k] = (float) Math.sin(a);
            }
        }
        for (int n1 = 0; n1 < 16; n1++) {
            for (int k1 = 0; k1 < 25; k1++) {
                double a = -2.0 * Math.PI * n1 * k1 / 400.0;
                W400_C[n1 * 25 + k1] = (float) Math.cos(a);
                W400_S[n1 * 25 + k1] = (float) Math.sin(a);
            }
        }
    }

    private CyrWhisperMel() { }

    /** melFilters 为 [201 * 80] 行优先（频率在外层，对应 mel80.bin 原始布局）。 */
    public static float[] compute(float[] wav, float[] melFilters) {
        float[] x = new float[N_SAMPLES];
        if (wav != null) System.arraycopy(wav, 0, x, 0, Math.min(wav.length, N_SAMPLES));
        // reflect pad 200
        final int pad = N_FFT / 2;
        float[] padded = new float[N_SAMPLES + pad * 2];
        for (int i = 0; i < pad; i++) padded[i] = x[pad - i];
        System.arraycopy(x, 0, padded, pad, N_SAMPLES);
        for (int i = 0; i < pad; i++) padded[pad + N_SAMPLES + i] = x[N_SAMPLES - 2 - i];

        // scratch
        float[] aRe = new float[16 * 25], aIm = new float[16 * 25];
        float[] bRe = new float[16 * 25], bIm = new float[16 * 25];
        float[] pRe = new float[16 * 25], pIm = new float[16 * 25];
        float[] power = new float[N_FREQ];
        float[][] frameVals = new float[16][25]; // n1 + 16*n2
        float[] out = new float[N_MELS * FRAMES];
        double globalMax = -1e30;

        for (int t = 0; t < FRAMES; t++) {
            int start = t * HOP;
            for (int n = 0; n < N_FFT; n++) {
                frameVals[n & 15][n >> 4] = padded[start + n] * HANN[n];
            }
            // Stage1: 25-point DFT over n2 for each n1 → A[n1][k2]，并乘 W400^(n1*k2)
            for (int n1 = 0; n1 < 16; n1++) {
                for (int k2 = 0; k2 < 25; k2++) {
                    float sr = 0f, si = 0f;
                    for (int n2 = 0; n2 < 25; n2++) {
                        float v = frameVals[n1][n2];
                        sr += v * W25_C[n2 * 25 + k2];
                        si += v * W25_S[n2 * 25 + k2];
                    }
                    float c = W400_C[n1 * 25 + k2], s = W400_S[n1 * 25 + k2];
                    bRe[n1 * 25 + k2] = sr * c - si * s;
                    bIm[n1 * 25 + k2] = sr * s + si * c;
                }
            }
            // Stage2: 16-point DFT over n1 → X[k2 + 25*k1]
            for (int k2 = 0; k2 < 25; k2++) {
                for (int k1 = 0; k1 < 16; k1++) {
                    float sr = 0f, si = 0f;
                    for (int n1 = 0; n1 < 16; n1++) {
                        float vr = bRe[n1 * 25 + k2], vi = bIm[n1 * 25 + k2];
                        float c = W16_C[n1 * 16 + k1], s = W16_S[n1 * 16 + k1];
                        sr += vr * c - vi * s;
                        si += vr * s + vi * c;
                    }
                    int k = k2 + 25 * k1;
                    if (k < N_FREQ) {
                        power[k] = sr * sr + si * si;
                    }
                }
            }
            // mel projection
            for (int m = 0; m < N_MELS; m++) {
                float sum = 0f;
                for (int f = 0; f < N_FREQ; f++) {
                    sum += melFilters[f * N_MELS + m] * power[f];
                }
                if (sum < 1e-10f) sum = 1e-10f;
                float log = (float) Math.log10(sum);
                out[m * FRAMES + t] = log;
                if (log > globalMax) globalMax = log;
            }
        }
        float floor = (float) (globalMax - 8.0);
        for (int i = 0; i < out.length; i++) {
            float v = out[i];
            if (v < floor) v = floor;
            out[i] = (v + 4.0f) / 4.0f;
        }
        return out;
    }

    public static float[] parseMelFilters(byte[] raw) {
        java.nio.ByteBuffer bb = java.nio.ByteBuffer.wrap(raw).order(java.nio.ByteOrder.LITTLE_ENDIAN);
        float[] f = new float[raw.length / 4];
        bb.asFloatBuffer().get(f);
        return f;
    }
}
