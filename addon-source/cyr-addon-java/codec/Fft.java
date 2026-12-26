package com.cyril.codec;

/** 迭代式 radix-2 复数 FFT，就地运算。 */
public final class Fft {
    public final int n;
    private final int[] rev;
    private final float[] cosT, sinT;

    public Fft(int size) {
        if (Integer.bitCount(size) != 1) throw new IllegalArgumentException("power of 2 required");
        this.n = size;
        rev = new int[size];
        int bits = Integer.numberOfTrailingZeros(size);
        for (int i = 0; i < size; i++) rev[i] = Integer.reverse(i) >>> (32 - bits);
        cosT = new float[size / 2];
        sinT = new float[size / 2];
        for (int i = 0; i < size / 2; i++) {
            double a = -2 * Math.PI * i / size;
            cosT[i] = (float) Math.cos(a);
            sinT[i] = (float) Math.sin(a);
        }
    }

    /** 正变换 */
    public void forward(float[] re, float[] im) { transform(re, im, false); }

    /** 逆变换（含 1/N 归一化） */
    public void inverse(float[] re, float[] im) {
        transform(re, im, true);
        float s = 1f / n;
        for (int i = 0; i < n; i++) { re[i] *= s; im[i] *= s; }
    }

    private void transform(float[] re, float[] im, boolean inv) {
        for (int i = 0; i < n; i++) {
            int j = rev[i];
            if (j > i) {
                float t = re[i]; re[i] = re[j]; re[j] = t;
                t = im[i]; im[i] = im[j]; im[j] = t;
            }
        }
        for (int len = 2; len <= n; len <<= 1) {
            int half = len >> 1, step = n / len;
            for (int i = 0; i < n; i += len) {
                int k = 0;
                for (int j = 0; j < half; j++, k += step) {
                    float wr = cosT[k], wi = inv ? -sinT[k] : sinT[k];
                    int a = i + j, b = a + half;
                    float xr = re[b] * wr - im[b] * wi;
                    float xi = re[b] * wi + im[b] * wr;
                    re[b] = re[a] - xr; im[b] = im[a] - xi;
                    re[a] += xr;        im[a] += xi;
                }
            }
        }
    }
}
