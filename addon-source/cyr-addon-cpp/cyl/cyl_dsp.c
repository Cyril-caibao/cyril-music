#include "cyl_dsp.h"
#include <stdlib.h>
#include <string.h>
#include <math.h>

struct CylDsp {
    double mix;
    int nb;
    int rate;
    /* 3D 空间 */
    int delay;
    int wp;
    int ring_cap;
    float sGain;
    float haas;
    float mixf;
    int16_t *ring;
    /* 多段图形均衡（级联峰值 biquad，增益 ±12 dB） */
    double b[16][3], a[16][3];
    double z1[2][16], z2[2][16];
    int16_t *buf;
    size_t buf_cap;
};

/* RBJ 峰值均衡器：f 中心频率，q 品质因数，gain_db 正增益 / 负衰减。 */
static void design_peak(double f, int rate, double q, double gain_db,
                        double *b, double *a) {
    double fs = (double)(rate > 0 ? rate : 44100);
    double fc = f;
    if (fc < 10.0) fc = 10.0;
    if (fc > fs * 0.5 - 1.0) fc = fs * 0.5 - 1.0;
    double w0 = 2.0 * 3.14159265358979323846 * fc / fs;
    double cs = cos(w0);
    double alpha = sin(w0) / (2.0 * q);
    double A = pow(10.0, gain_db / 40.0);
    double b0 = 1.0 + alpha * A;
    double b1 = -2.0 * cs;
    double b2 = 1.0 - alpha * A;
    double a0 = 1.0 + alpha / A;
    double a1 = -2.0 * cs;
    double a2 = 1.0 - alpha / A;
    b[0] = b0 / a0;
    b[1] = b1 / a0;
    b[2] = b2 / a0;
    a[1] = a1 / a0;
    a[2] = a2 / a0;
}

static int apply_scene(CylDsp *d, float mix, int spatial, int width,
                       const float *band_params, int nb) {
    if (!d || d->rate <= 0) return -1;
    if (nb < 0 || nb > 16) return -1;
    int rate = d->rate;
    int old_nb = d->nb;
    d->mix = (double)mix;
    d->mixf = mix;
    d->nb = nb;
    double w = width / 100.0;
    d->sGain = (float)(1.0 + w * 1.15);
    d->haas = 0.35f * (float)spatial / 100.0f;
    double dly = d->rate * 0.0025 * spatial / 100.0;
    int delay = (int)floor(dly + 0.5);
    if (delay < 1) delay = 1;
    if (delay >= d->ring_cap) delay = d->ring_cap - 1;
    if (delay < 1) delay = 1;
    d->delay = delay;
    for (int k = 0; k < nb; k++) {
        const float *p = band_params ? band_params + (size_t)k * 6 : NULL;
        double freq = p ? p[0] : 800.0;
        double gain = p ? p[1] : 0.0;
        if (gain < -12.0) gain = -12.0;
        if (gain > 12.0) gain = 12.0;
        design_peak(freq, rate, 1.2, gain, d->b[k], d->a[k]);
        if (k >= old_nb) {
            for (int c = 0; c < 2; c++) {
                d->z1[c][k] = 0.0;
                d->z2[c][k] = 0.0;
            }
        }
    }
    return 0;
}

CylDsp *cyl_dsp_create(int rate, float mix, int spatial, int width,
                       const float *band_params, int nb) {
    if (rate <= 0 || nb < 0 || nb > 16) return NULL;
    CylDsp *d = (CylDsp *)calloc(1, sizeof(*d));
    if (!d) return NULL;
    d->rate = rate;
    int max_delay = (int)floor(rate * 0.0025 + 0.5) + 2;
    if (max_delay < 4) max_delay = 4;
    d->ring_cap = max_delay;
    d->wp = 0;
    d->ring = (int16_t *)calloc((size_t)max_delay, sizeof(int16_t));
    if (!d->ring) { free(d); return NULL; }
    d->nb = 0;
    if (apply_scene(d, mix, spatial, width, band_params, nb) != 0) {
        free(d->ring);
        free(d);
        return NULL;
    }
    return d;
}

int cyl_dsp_set_params(CylDsp *d, float mix, int spatial, int width,
                       const float *band_params, int nb) {
    return apply_scene(d, mix, spatial, width, band_params, nb);
}

static inline int16_t clip_f(float v) {
    if (v > 32767.0f) return 32767;
    if (v < -32768.0f) return -32768;
    return (int16_t)v;
}

int cyl_dsp_process(CylDsp *d, uint8_t *bytes, size_t frames) {
    if (!d || !bytes || frames == 0) return 0;
    if (frames > d->buf_cap) {
        size_t ncap = frames < 8192 ? 8192 : frames;
        int16_t *nb = (int16_t *)realloc(d->buf, ncap * 4);
        if (!nb) return -1;
        d->buf = nb;
        d->buf_cap = ncap;
    }
    int16_t *pcm = d->buf;
    memcpy(pcm, bytes, frames * 4);
    int n = (int)frames;

    /* --- 3D 空间（与 Java CyrDsp.spatial 相同的 float 运算顺序） --- */
    if (d->mix > 0.0) {
        float mixf = d->mixf;
        float one_minus_mix = 1.0f - mixf;
        float sGain = d->sGain;
        float haas = d->haas;
        float one_minus_haas = 1.0f - haas;
        int delay = d->delay;
        int wp = d->wp;
        int cap = d->ring_cap;
        int16_t *ring = d->ring;
        for (int i = 0; i < n; i++) {
            float l = (float)pcm[2 * i];
            float r = (float)pcm[2 * i + 1];
            float m = (l + r) * 0.5f;
            float s = (l - r) * 0.5f * sGain;
            int ridx = wp - delay;
            if (ridx < 0) ridx += cap;
            int16_t dl = ring[ridx];
            ring[wp] = (int16_t)r;
            wp++;
            if (wp >= cap) wp = 0;
            float left = m + s;
            float right = (m - s) * one_minus_haas + (float)dl * haas;
            pcm[2 * i] = clip_f(l * one_minus_mix + left * mixf);
            pcm[2 * i + 1] = clip_f(r * one_minus_mix + right * mixf);
        }
        d->wp = wp;
    }

    /* --- 标准图形均衡：多段峰值滤波器级联，正增益 / 负衰减 --- */
    {
        int nb = d->nb;
        double mix = d->mix;
        double dry = 1.0 - mix;
        for (int c = 0; c < 2; c++) {
            double *z1 = d->z1[c], *z2 = d->z2[c];
            for (int i = 0; i < n; i++) {
                double x = (double)pcm[2 * i + c] / 32768.0;
                double y = x;
                for (int k = 0; k < nb; k++) {
                    double in = y;
                    double b0 = d->b[k][0], b1 = d->b[k][1], b2 = d->b[k][2];
                    double a1 = d->a[k][1], a2 = d->a[k][2];
                    double o = b0 * in + z1[k];
                    z1[k] = b1 * in - a1 * o + z2[k];
                    z2[k] = b2 * in - a2 * o;
                    y = o;
                }
                double out = x * dry + y * mix;
                pcm[2 * i + c] = clip_f((float)(out * 32768.0));
            }
        }
    }

    memcpy(bytes, pcm, frames * 4);
    return 0;
}

void cyl_dsp_destroy(CylDsp *d) {
    if (!d) return;
    free(d->ring);
    free(d->buf);
    free(d);
}
