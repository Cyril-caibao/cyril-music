package com.cyril.codec;

/**
 * 任意整数比的带限重采样：Kaiser 窗 sinc 多相滤波器，32 taps/相位。
 * 手机端算力下足够快（10 s 音频 44.1k→24k 约 15 ms），且没有线性插值的混叠。
 */
public final class Resampler {
    private static final int TAPS = 32;
    private static final double BETA = 8.6;

    private Resampler() {}

    public static float[] resample(float[] in, int inRate, int outRate) {
        if (inRate == outRate || in.length == 0) return in.clone();

        int g = gcd(inRate, outRate);
        int up = outRate / g;
        int down = inRate / g;

        // 抗混叠截止：以输入采样率为 1，取两者带宽的较小值
        double fc = 0.5 * Math.min(1.0, (double) outRate / inRate) * 0.92;

        float[][] table = new float[up][TAPS];
        for (int ph = 0; ph < up; ph++) {
            double sum = 0;
            for (int k = 0; k < TAPS; k++) {
                double t = (k - TAPS / 2 + 1) - (double) ph / up;   // 距离输出点的输入采样偏移
                double x = 2 * fc * t;
                double sinc = Math.abs(x) < 1e-9 ? 1.0 : Math.sin(Math.PI * x) / (Math.PI * x);
                double w = kaiser((t / (TAPS / 2.0) + 1) / 2.0);
                table[ph][k] = (float) (2 * fc * sinc * w);
                sum += table[ph][k];
            }
            if (sum != 0) for (int k = 0; k < TAPS; k++) table[ph][k] /= (float) sum;
        }

        long outLen = (long) in.length * up / down;
        float[] out = new float[(int) outLen];
        for (int n = 0; n < outLen; n++) {
            long pos = (long) n * down;        // 以 1/up 输入采样为单位
            long base = Math.floorDiv(pos, up);
            int ph = (int) (pos - base * up);
            double acc = 0;
            int start = (int) base - TAPS / 2 + 1;
            for (int k = 0; k < TAPS; k++) {
                int idx = start + k;
                if (idx >= 0 && idx < in.length) acc += in[idx] * table[ph][k];
            }
            out[n] = (float) acc;
        }
        return out;
    }

    private static double kaiser(double t) {
        if (t <= 0 || t >= 1) return 0;
        double r = 2 * t - 1;
        double v = 1 - r * r;
        if (v <= 0) return 0;
        return besselI0(BETA * Math.sqrt(v)) / besselI0(BETA);
    }

    private static double besselI0(double x) {
        double sum = 1, term = 1, y = x * x / 4;
        for (int k = 1; k < 25; k++) {
            term *= y / (k * k);
            sum += term;
            if (term < 1e-12 * sum) break;
        }
        return sum;
    }

    private static int gcd(int a, int b) {
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }
}
