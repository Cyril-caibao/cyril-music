package com.cyril.codec;

import java.util.Random;

/**
 * 残差向量量化（Residual Vector Quantization）。
 * 每一级都对上一级的残差做 K-means 聚类，解码时把各级码字相加。
 */
public final class Rvq {
    public static final int DIM = 8;

    private Rvq() {}

    /** 训练多级码本，返回 [stages][K][DIM] */
    public static float[][][] train(float[][] vectors, int stages, int K, int iters, long seed) {
        float[][][] cbs = new float[stages][K][DIM];
        float[][] residual = new float[vectors.length][DIM];
        for (int i = 0; i < vectors.length; i++) System.arraycopy(vectors[i], 0, residual[i], 0, DIM);
        for (int s = 0; s < stages; s++) {
            cbs[s] = kmeans(residual, K, iters, seed + s * 7919L);
            for (int i = 0; i < vectors.length; i++) {
                float[] c = nearest(residual[i], cbs[s]);
                for (int d = 0; d < DIM; d++) residual[i][d] -= c[d];
            }
        }
        return cbs;
    }

    public static float[][] kmeans(float[][] data, int K, int iters, long seed) {
        Random rnd = new Random(seed);
        int n = data.length;
        float[][] cen = new float[K][DIM];
        for (int k = 0; k < K; k++) System.arraycopy(data[rnd.nextInt(n)], 0, cen[k], 0, DIM);

        int[] assign = new int[n];
        for (int it = 0; it < iters; it++) {
            for (int i = 0; i < n; i++) assign[i] = indexOfNearest(data[i], cen);
            float[][] sum = new float[K][DIM];
            int[] cnt = new int[K];
            for (int i = 0; i < n; i++) {
                int a = assign[i];
                cnt[a]++;
                for (int d = 0; d < DIM; d++) sum[a][d] += data[i][d];
            }
            for (int k = 0; k < K; k++) {
                if (cnt[k] > 0) {
                    float inv = 1f / cnt[k];
                    for (int d = 0; d < DIM; d++) cen[k][d] = sum[k][d] * inv;
                } else {
                    System.arraycopy(data[rnd.nextInt(n)], 0, cen[k], 0, DIM);
                }
            }
        }
        return cen;
    }

    public static float[] nearest(float[] v, float[][] cb) {
        return cb[indexOfNearest(v, cb)];
    }

    public static int indexOfNearest(float[] v, float[][] cb) {
        int best = 0;
        float bd = Float.MAX_VALUE;
        for (int k = 0; k < cb.length; k++) {
            float[] c = cb[k];
            float d = 0;
            for (int i = 0; i < DIM; i++) {
                float t = v[i] - c[i];
                d += t * t;
            }
            if (d < bd) { bd = d; best = k; }
        }
        return best;
    }

    /** 编码：逐级取最近码字并扣掉，返回各级索引 */
    public static void encode(float[] v, float[][][] cb, int stages, int[] outIdx, float[] tmp) {
        System.arraycopy(v, 0, tmp, 0, DIM);
        for (int s = 0; s < stages; s++) {
            int k = indexOfNearest(tmp, cb[s]);
            outIdx[s] = k;
            float[] c = cb[s][k];
            for (int d = 0; d < DIM; d++) tmp[d] -= c[d];
        }
    }

    /** 解码：各级码字相加 */
    public static void decode(int[] idx, float[][][] cb, int stages, float[] out) {
        for (int d = 0; d < DIM; d++) out[d] = 0;
        for (int s = 0; s < stages; s++) {
            float[] c = cb[s][idx[s]];
            for (int d = 0; d < DIM; d++) out[d] += c[d];
        }
    }
}
