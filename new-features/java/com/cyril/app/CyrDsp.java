package com.cyril.app;

/** 3D 空间声场 + 标准图形均衡（各频段 ±12 dB 增益 / 衰减）。只在 CYL 带 CYRILDSP 标签时执行。 */
public final class CyrDsp {

    private static final double Q = 1.2;

    private CyrDsp() {
    }

    public static void apply(Wav w, CyrDspCfg cfg) {
        if (w == null || cfg == null || !cfg.enabled) return;
        if (w.channels != 2) return;
        if (cfg.hasSegments()) {
            applySegments(w, cfg);
            return;
        }
        short[] pcm = w.pcm;
        int rate = w.rate;
        int nb = cfg.bands == null ? 0 : cfg.bands.length;
        float mixf = cfg.mix / 100f;
        if (cfg.mix > 0) spatial(pcm, rate, cfg, mixf);
        if (nb <= 0) return;
        double[][] b = new double[nb][3];
        double[][] a = new double[nb][3];
        for (int k = 0; k < nb; k++) {
            CyrDspCfg.Band band = cfg.bands[k];
            designPeak(band.freq, rate, Q, band.gain, b[k], a[k]);
        }
        double dry = 1.0 - mixf;
        for (int c = 0; c < 2; c++) {
            double[] z1 = new double[nb];
            double[] z2 = new double[nb];
            for (int i = 0; i < pcm.length / 2; i++) {
                double x = pcm[2 * i + c] / 32768.0;
                double y = x;
                for (int k = 0; k < nb; k++) {
                    double in = y;
                    double o = b[k][0] * in + z1[k];
                    z1[k] = b[k][1] * in - a[k][1] * o + z2[k];
                    z2[k] = b[k][2] * in - a[k][2] * o;
                    y = o;
                }
                double out = x * dry + y * mixf;
                pcm[2 * i + c] = clip((float) (out * 32768.0));
            }
        }
    }

    /** 带时间段的处理：跨时间段保留空间延迟线与均衡滤波器状态，参数在边界切换。 */
    private static void applySegments(Wav w, CyrDspCfg cfg) {
        short[] pcm = w.pcm;
        int rate = w.rate;
        int frames = pcm.length / 2;
        java.util.List<CyrDspCfg.Piece> pieces = cfg.buildPieces(rate, frames);
        int maxB = 5;
        if (cfg.bands != null) maxB = Math.max(maxB, cfg.bands.length);
        if (cfg.segments != null) {
            for (CyrDspCfg.Segment sg : cfg.segments) {
                if (sg != null && sg.bands != null) maxB = Math.max(maxB, sg.bands.length);
            }
        }
        if (maxB > 16) maxB = 16;
        double[][] b = new double[maxB][3];
        double[][] a = new double[maxB][3];
        double[][] z1 = new double[2][maxB], z2 = new double[2][maxB];
        int maxDelay = Math.max(4, (int) Math.round(rate * 0.0025) + 2);
        short[] ring = new short[maxDelay];
        int wp = 0;
        int oldNb = 0;

        for (CyrDspCfg.Piece pc : pieces) {
            int from = (int) Math.max(0, pc.startFrame);
            int to = (int) Math.min(frames, pc.endFrame);
            if (to <= from) continue;
            CyrDspCfg c = pc.cfg;
            int nb = c.bands == null ? 0 : Math.min(maxB, c.bands.length);
            float mixf = c.mix / 100f;
            float oneMinusMix = 1.0f - mixf;
            double dry = 1.0 - mixf;
            double wd = c.width / 100.0;
            float sGain = (float) (1.0 + wd * 1.15);
            float haas = 0.35f * c.spatial / 100f;
            float oneMinusHaas = 1.0f - haas;
            int delay = (int) Math.round(rate * 0.0025 * c.spatial / 100.0);
            if (delay < 1) delay = 1;
            if (delay >= maxDelay) delay = maxDelay - 1;
            for (int k = 0; k < nb; k++) {
                CyrDspCfg.Band band = c.bands[k];
                designPeak(band.freq, rate, Q, band.gain, b[k], a[k]);
                if (k >= oldNb) {
                    for (int ch = 0; ch < 2; ch++) {
                        z1[ch][k] = 0.0;
                        z2[ch][k] = 0.0;
                    }
                }
            }
            oldNb = nb;
            for (int i = from; i < to; i++) {
                if (c.mix > 0) {
                    // 3D 空间
                    float l = pcm[2 * i], r = pcm[2 * i + 1];
                    float m = (l + r) * 0.5f;
                    float s = (l - r) * 0.5f * sGain;
                    int ridx = wp - delay;
                    if (ridx < 0) ridx += maxDelay;
                    short dl = ring[ridx];
                    ring[wp] = (short) r;
                    wp++;
                    if (wp >= maxDelay) wp = 0;
                    float left = m + s;
                    float right = (m - s) * oneMinusHaas + dl * haas;
                    pcm[2 * i] = clip(l * oneMinusMix + left * mixf);
                    pcm[2 * i + 1] = clip(r * oneMinusMix + right * mixf);
                }
                // 标准图形均衡（逐声道级联峰值滤波器，状态跨时间段保留）
                for (int ch = 0; ch < 2; ch++) {
                    double x = pcm[2 * i + ch] / 32768.0;
                    double y = x;
                    for (int k = 0; k < nb; k++) {
                        double in = y;
                        double o = b[k][0] * in + z1[ch][k];
                        z1[ch][k] = b[k][1] * in - a[k][1] * o + z2[ch][k];
                        z2[ch][k] = b[k][2] * in - a[k][2] * o;
                        y = o;
                    }
                    double out = x * dry + y * mixf;
                    pcm[2 * i + ch] = clip((float) (out * 32768.0));
                }
            }
        }
    }

    // ---------------------------------------------------------------- 3D

    private static void spatial(short[] pcm, int rate, CyrDspCfg cfg, float mix) {
        int frames = pcm.length / 2;
        double w = cfg.width / 100.0;
        double sGain = 1.0 + w * 1.15;
        float haas = 0.35f * cfg.spatial / 100f;
        int delay = (int) Math.round(rate * 0.0025 * cfg.spatial / 100.0);   // 最宽 2.5 ms
        if (delay < 1) delay = 1;
        short[] ring = new short[delay];
        int rp = 0;
        for (int i = 0; i < frames; i++) {
            float l = pcm[2 * i], r = pcm[2 * i + 1];
            float m = (l + r) * 0.5f;
            float s = (l - r) * 0.5f * (float) sGain;
            short dl = ring[rp];
            ring[rp] = (short) r;
            rp = (rp + 1) % delay;
            float left = m + s;
            float right = (m - s) * (1 - haas) + dl * haas;
            pcm[2 * i] = clip(l * (1 - mix) + left * mix);
            pcm[2 * i + 1] = clip(r * (1 - mix) + right * mix);
        }
    }

    /** RBJ 峰值均衡：正增益提升，负增益衰减。 */
    private static void designPeak(float f, int rate, double q, float gainDb, double[] b, double[] a) {
        double fs = rate > 0 ? rate : 44100;
        double fc = f;
        if (fc < 10.0) fc = 10.0;
        if (fc > fs * 0.5 - 1.0) fc = fs * 0.5 - 1.0;
        double w0 = 2 * Math.PI * fc / fs;
        double cs = Math.cos(w0);
        double alpha = Math.sin(w0) / (2 * q);
        double A = Math.pow(10.0, gainDb / 40.0);
        double b0 = 1 + alpha * A;
        double b1 = -2 * cs;
        double b2 = 1 - alpha * A;
        double a0 = 1 + alpha / A;
        double a1 = -2 * cs;
        double a2 = 1 - alpha / A;
        b[0] = b0 / a0;
        b[1] = b1 / a0;
        b[2] = b2 / a0;
        a[1] = a1 / a0;
        a[2] = a2 / a0;
    }

    private static short clip(float v) {
        if (v > 32767) return 32767;
        if (v < -32768) return -32768;
        return (short) v;
    }

    /** 4.2.0：AutoEQ 前级补偿：按曲线最大提升全量抵消并留 1.0dB 余量，避免持续顶到软限幅。 */
    public static float autoEqMakeup(float[] curve) {
        if (curve == null) return 1.0f;
        float peak = 0.0f;
        for (int i = 0; i < curve.length; i++) {
            float v = curve[i];
            if (v > peak) peak = v;
        }
        if (peak <= 0.05f) return 1.0f;
        return (float) Math.pow(10.0, -(peak + 1.0f) / 20.0);
    }
}
