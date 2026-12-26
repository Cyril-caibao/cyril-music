#include <stdio.h>
#include "cyl_internal.h"
#include <math.h>

/* 解码线程局部暂存：避免每个子帧、每一帧都 malloc/free。 */
static __thread int32_t *tls_res_buf = NULL;
static __thread size_t   tls_res_cap = 0;
static __thread int32_t *tls_ab_buf = NULL;
static __thread size_t   tls_ab_cap = 0;

static int32_t *tls_res(size_t n) {
    if (n > tls_res_cap) {
        int32_t *p = (int32_t *)realloc(tls_res_buf, n * sizeof(int32_t));
        if (!p) return NULL;
        tls_res_buf = p; tls_res_cap = n;
    }
    return tls_res_buf;
}

static int32_t *tls_ab(size_t n2) {
    if (n2 > tls_ab_cap) {
        int32_t *p = (int32_t *)realloc(tls_ab_buf, n2 * sizeof(int32_t));
        if (!p) return NULL;
        tls_ab_buf = p; tls_ab_cap = n2;
    }
    return tls_ab_buf;
}

#define SF_CONST 0
#define SF_VERBATIM 1
#define SF_FIXED 2
#define SF_LPC 3

#define ENT_RICE 0
#define ENT_RC 1

typedef struct {
    int type;
    int order;
    int shift;
    int32_t q[32];
    int porder;
    int ks[256];
    int ent;
    double est;
} Plan;

/* ------------------------------------------------------------------ 估价 */

static uint64_t rice_cost_exact(const int32_t *res, int m, int porder, int *ks_out) {
    int parts = 1 << porder;
    int base = m / parts;
    uint64_t total = 0;
    int at = 0;
    for (int p = 0; p < parts; p++) {
        int len = (p == parts - 1) ? (m - at) : base;
        if (len <= 0) { ks_out[p] = 0; continue; }
        uint64_t bits = 0;
        int k = cyl_rice_best_k(res + at, len, &bits);
        ks_out[p] = k;
        total += bits;
        at += len;
    }
    return total;
}

static int choose_porder(const int32_t *res, int m, int maxp, int *ks_out, uint64_t *bits_out) {
    uint64_t best = UINT64_MAX;
    int bestp = 0;
    int tmp[256];
    for (int p = 0; p <= maxp; p++) {
        if ((1 << p) > m) break;
        uint64_t b = rice_cost_exact(res, m, p, tmp) + (uint64_t)(1 << p) * 8u + 8u;  /* ks 按字节存，按真实开销计价 */
        if (b < best) { best = b; bestp = p; memcpy(ks_out, tmp, sizeof(int) * (size_t)(1 << p)); }
    }
    *bits_out = best;
    return bestp;
}

static void residual_fixed(const int32_t *x, int n, int order, int32_t *res) {
    for (int i = 0; i < order && i < n; i++) res[i] = x[i];
    for (int i = order; i < n; i++) res[i] = cyl_fixed_residual(x, i, order);
}

static void residual_lpc(const int32_t *x, int n, const int32_t *q, int order, int shift, int32_t *res) {
    for (int i = 0; i < order && i < n; i++) res[i] = x[i];
    for (int i = order; i < n; i++) {
        int64_t s = 0;
        for (int k = 0; k < order; k++) s += (int64_t)q[k] * (int64_t)x[i - 1 - k];
        res[i] = x[i] - (int32_t)(s >> shift);
    }
}

/* 候选：返回真实分区 Rice 位耗（含预热与系数开销），并给出 porder/ks */
static uint64_t eval_residual(const int32_t *res, int m, int maxp, int order, int bd,
                              int *porder_out, int *ks_out) {
    uint64_t bits = 0;
    int p = choose_porder(res, m, maxp, ks_out, &bits);
    *porder_out = p;
    return bits + (uint64_t)order * (uint64_t)bd;
}

/* ------------------------------------------------------------ 子帧计划 */

static void plan_subframe(const int32_t *x, int n, int bd, int profile, Plan *out,
                          double *scratch_a, int32_t *res, int32_t *res2) {
    memset(out, 0, sizeof(*out));
    out->type = SF_VERBATIM;
    out->est = (double)n * (double)bd;

    int allsame = 1;
    for (int i = 1; i < n; i++) if (x[i] != x[0]) { allsame = 0; break; }
    if (allsame) { out->type = SF_CONST; out->est = 8.0; return; }

    int maxp = (profile >= 7) ? 7 : (profile >= 6 ? 6 : (profile >= 3 ? 4 : 2));

    /* 最佳固定阶 */
    uint64_t best_bits = (uint64_t)n * (uint64_t)bd;
    int best_type = SF_VERBATIM, best_order = 0, best_shift = 0, best_porder = 0;
    int best_ks[256];
    int32_t best_q[32];
    memset(best_q, 0, sizeof(best_q));
    memset(best_ks, 0, sizeof(best_ks));

    for (int o = 0; o <= 4; o++) {
        if (o >= n - 1) break;
        residual_fixed(x, n, o, res);
        int ks[256], po = 0;
        uint64_t bits = eval_residual(res + o, n - o, maxp, o, bd, &po, ks);
        if (bits < best_bits) {
            best_bits = bits; best_type = SF_FIXED; best_order = o;
            best_porder = po; memcpy(best_ks, ks, sizeof(int) * (size_t)(1 << po));
        }
    }

    /* LPC */
    int max_order = (profile >= 8) ? 32 : (profile >= 6 ? 16 : (profile >= 3 ? 12 : 6));
    if (max_order > n - 2) max_order = n - 2;
    if (max_order >= 1) {
        /* 多窗：Tukey(0.5) 与不加窗，按真实位耗择优（DC 偏置块上不加窗明显更好） */
        int wins[4] = { 1, 3, 2, 0 };
        int nw = (profile >= 8) ? 4 : ((profile >= 6) ? 3 : ((profile >= 4) ? 2 : 1));
        for (int wi = 0; wi < nw; wi++) {
            cyl_lpc_analyze_win(x, n, max_order, scratch_a, wins[wi]);
            for (int o = 1; o <= max_order; o++) {
                const double *coef = scratch_a + (size_t)(o - 1) * 32;
                int32_t q[32]; int shift = 0;
                double e = cyl_lpc_try(x, n, o, coef, 15, res2, &shift, q);
                if (e <= 0) continue;
                int ks[256], po = 0;
                uint64_t bits = eval_residual(res2 + o, n - o, maxp, o, bd, &po, ks)
                              + (uint64_t)o * 16u;
                if (bits < best_bits) {
                    best_bits = bits; best_type = SF_LPC; best_order = o; best_shift = shift;
                    best_porder = po;
                    memcpy(best_ks, ks, sizeof(int) * (size_t)(1 << po));
                    memcpy(best_q, q, sizeof(int32_t) * (size_t)o);
                }
            }
        }
    }

    out->type = best_type;
    out->order = best_order;
    out->shift = best_shift;
    out->porder = best_porder;
    out->est = (double)best_bits;
    memcpy(out->q, best_q, sizeof(out->q));
    memcpy(out->ks, best_ks, sizeof(out->ks));
}

/* -------------------------------------------------------------- 子帧写出 */

static int bytes_per_sample(int bd) { return (bd + 7) / 8; }

static void put_sample_le(uint8_t *p, int32_t v, int bps) {
    uint32_t u = (uint32_t)v;
    for (int i = 0; i < bps; i++) p[i] = (uint8_t)(u >> (8 * i));
}

static int32_t get_sample_le(const uint8_t *p, int bps, int bd) {
    uint32_t u = 0;
    for (int i = 0; i < bps; i++) u |= (uint32_t)p[i] << (8 * i);
    if (bd < 32 && (u & (1u << (bd - 1)))) return (int32_t)(u | (~0u << bd));
    return (int32_t)u;
}

uint64_t cyl_stat_rice = 0, cyl_stat_rc = 0, cyl_stat_rcwin = 0;

static int cmp_build_payload(const int32_t *x, int n, int bd, Plan *pl, Buf *payload) {
    int bps = bytes_per_sample(bd);
    int order = (pl->type == SF_CONST || pl->type == SF_VERBATIM) ? 0 : pl->order;

    if (pl->type == SF_CONST) {
        uint8_t t[4]; put_u32(t, (uint32_t)x[0]); buf_put(payload, t, 4);
        pl->ent = ENT_RICE;
        return 0;
    }
    if (pl->type == SF_VERBATIM) {
        uint8_t t[4];
        for (int i = 0; i < n; i++) { put_sample_le(t, x[i], bps); buf_put(payload, t, (size_t)bps); }
        pl->ent = ENT_RICE;
        return 0;
    }

    int32_t *res = (int32_t *)malloc(sizeof(int32_t) * (size_t)n);
    if (!res) return -1;
    if (pl->type == SF_FIXED) residual_fixed(x, n, order, res);
    else residual_lpc(x, n, pl->q, order, pl->shift, res);

    uint8_t t[4];
    for (int i = 0; i < order; i++) { put_sample_le(t, x[i], bps); buf_put(payload, t, (size_t)bps); }

    Buf rice; buf_init(&rice);
    BitW rw; bw_init(&rw, &rice);
    cyl_rice_write_block(&rw, res + order, n - order, pl->porder, pl->ks);
    bw_align(&rw);

    Buf rc; buf_init(&rc);
    size_t rc_len = cyl_rc_encode_residual(res + order, n - order, &rc);

    cyl_stat_rice += rice.n; cyl_stat_rc += rc.n;
    if (!getenv("CYL_NORC") && rc_len != (size_t)-1 && rc.n < rice.n) {
        cyl_stat_rcwin++;
        pl->ent = ENT_RC;
        buf_put(payload, rc.p, rc.n);
    } else {
        pl->ent = ENT_RICE;
        buf_put(payload, rice.p, rice.n);
    }
    buf_free(&rice);
    buf_free(&rc);
    free(res);
    return 0;
}

static int emit_subframe(Buf *out, const int32_t *x, int n, int bd, int profile,
                         double *sa, int32_t *r1, int32_t *r2) {
    Plan pl;
    plan_subframe(x, n, bd, profile, &pl, sa, r1, r2);
    Buf payload; buf_init(&payload);
    if (cmp_build_payload(x, n, bd, &pl, &payload)) { buf_free(&payload); return -1; }

    uint8_t sf[3] = { (uint8_t)pl.type, (uint8_t)pl.order, (uint8_t)pl.ent };
    buf_put(out, sf, 3);
    if (pl.type == SF_LPC) {
        uint8_t t[2] = { 15, (uint8_t)(int8_t)pl.shift };
        buf_put(out, t, 2);
        for (int i = 0; i < pl.order; i++) {
            uint8_t c[2]; put_u16(c, (uint16_t)(int16_t)pl.q[i]); buf_put(out, c, 2);
        }
    }
    if (pl.ent == ENT_RICE && pl.type != SF_CONST && pl.type != SF_VERBATIM) {
        uint8_t t = (uint8_t)pl.porder; buf_put(out, &t, 1);
        for (int i = 0; i < (1 << pl.porder); i++) { uint8_t k = (uint8_t)pl.ks[i]; buf_put(out, &k, 1); }
    }
    uint8_t lenb[4]; put_u32(lenb, (uint32_t)payload.n);
    buf_put(out, lenb, 4);
    buf_put(out, payload.p, payload.n);
    buf_free(&payload);
    return 0;
}

/* -------------------------------------------------------------- 子帧读出 */

static int decode_subframe(const uint8_t *p, size_t avail, int n, int bd, int32_t *out) {
    if (avail < 3) return -1;
    int type = p[0], order = p[1], ent = p[2];
    size_t at = 3;
    int shift = 0;
    int32_t q[32];
    int porder = 0, ks[256];

    if (type == SF_LPC) {
        if (avail < at + 2) return -1;
        int prec = p[at]; shift = (int8_t)p[at + 1];
        at += 2;
        if (order < 0 || order > 32) return -1;
        if (avail < at + (size_t)order * 2) return -1;
        for (int i = 0; i < order; i++) q[i] = (int16_t)get_u16(p + at + i * 2);
        at += (size_t)order * 2;
        (void)prec;
    }
    if (ent == ENT_RICE && type != SF_CONST && type != SF_VERBATIM) {
        if (avail < at + 1) return -1;
        porder = p[at]; at++;
        if (porder < 0 || porder > 8) return -1;
        if (avail < at + (size_t)(1 << porder)) return -1;
        for (int i = 0; i < (1 << porder); i++) ks[i] = p[at + i];
        at += (size_t)(1 << porder);
    }
    if (avail < at + 4) return -1;
    uint32_t len = get_u32(p + at);
    at += 4;
    if (avail < at + len) return -1;
    const uint8_t *d = p + at;
    int bps = bytes_per_sample(bd);

    if (type == SF_CONST) {
        if (len < 4) return -1;
        int32_t v = (int32_t)get_u32(d);
        for (int i = 0; i < n; i++) out[i] = v;
        return (int)(at + len);
    }
    if (type == SF_VERBATIM) {
        if (len < (uint32_t)n * (uint32_t)bps) return -1;
        for (int i = 0; i < n; i++) out[i] = get_sample_le(d + (size_t)i * bps, bps, bd);
        return (int)(at + len);
    }

    if (order < 0 || order > n) return -1;
    if (len < (uint32_t)order * (uint32_t)bps) return -1;
    for (int i = 0; i < order; i++) out[i] = get_sample_le(d + (size_t)i * bps, bps, bd);
    const uint8_t *res_p = d + (size_t)order * bps;
    size_t res_len = len - (size_t)order * bps;

    int32_t *res = tls_res((size_t)n);
    if (!res) return -1;
    if (ent == ENT_RICE) {
        BitR br; br_init(&br, res_p, res_len);
        cyl_rice_read_block(&br, res + order, n - order, porder, ks);
    } else {
        cyl_rc_decode_residual(res_p, res_len, n - order, res + order);
    }

    if (type == SF_FIXED) {
        if (order == 0) {
            for (int i = 0; i < n; i++) out[i] = res[i];
        } else {
            for (int i = order; i < n; i++) out[i] = cyl_fixed_restore(res[i], out + i, order);
        }
    } else {
        cyl_lpc_restore_block(out, res, n, q, order, shift);
    }
    return (int)(at + len);
}

/* ---------------------------------------------------------- 帧编解码对外 */

int cyl_frame_encode(int frame_no, int32_t **stems, int n, int nstems, int channels,
                     int bd, int profile, Buf *out) {
    size_t start = out->n;
    uint8_t hdr[8];
    put_u32(hdr, (uint32_t)frame_no);
    put_u16(hdr + 4, (uint16_t)n);
    hdr[6] = (uint8_t)nstems;
    hdr[7] = (uint8_t)channels;
    buf_put(out, hdr, 8);

    double *sa = (double *)malloc(sizeof(double) * 32 * 32);
    int32_t *r1 = (int32_t *)malloc(sizeof(int32_t) * (size_t)n);
    int32_t *r2 = (int32_t *)malloc(sizeof(int32_t) * (size_t)n);
    int32_t *ch0 = (int32_t *)malloc(sizeof(int32_t) * (size_t)n);
    int32_t *ch1 = (int32_t *)malloc(sizeof(int32_t) * (size_t)n);
    if (!sa || !r1 || !r2 || !ch0 || !ch1) {
        free(sa); free(r1); free(r2); free(ch0); free(ch1);
        return -1;
    }

    for (int s = 0; s < nstems; s++) {
        const int32_t *src = stems[s];
        if (channels == 1) {
            uint8_t mode = 0; buf_put(out, &mode, 1);
            memcpy(ch0, src, sizeof(int32_t) * (size_t)n);
            emit_subframe(out, ch0, n, bd, profile, sa, r1, r2);
        } else if (channels > 2) {
            /* 多声道模式 6：每个声道一个独立子帧，按声道顺序平面排列。 */
            uint8_t mode = 6; buf_put(out, &mode, 1);
            for (int c = 0; c < channels; c++) {
                for (int i = 0; i < n; i++) ch0[i] = src[i * channels + c];
                emit_subframe(out, ch0, n, bd, profile, sa, r1, r2);
            }
        } else {
            for (int i = 0; i < n; i++) { ch0[i] = src[i * 2]; ch1[i] = src[i * 2 + 1]; }

            double slr = 0, sll = 0;
            for (int i = 0; i < n; i++) { slr += (double)ch0[i] * ch1[i]; sll += (double)ch0[i] * ch0[i]; }
            double alpha = (sll > 1.0) ? (slr / sll) : 1.0;
            if (alpha > 4.0) alpha = 4.0;
            if (alpha < -4.0) alpha = -4.0;
            int32_t aq = (int32_t)(alpha * 4096.0);
            if (aq < -16384) aq = -16384;
            if (aq > 16384) aq = 16384;

            /* 估价 5 种立体声模式：独立 / 中侧 / 自适应 α / 左侧 / 右侧 */
            int32_t *sa0 = (int32_t *)malloc(sizeof(int32_t) * (size_t)n);
            int32_t *sa1 = (int32_t *)malloc(sizeof(int32_t) * (size_t)n);
            int32_t *sa2 = (int32_t *)malloc(sizeof(int32_t) * (size_t)n);
            Plan pL, pR, pS, pM, pA;
            plan_subframe(ch0, n, bd, profile, &pL, sa, r1, r2);
            plan_subframe(ch1, n, bd, profile, &pR, sa, r1, r2);
            for (int i = 0; i < n; i++) sa0[i] = ch0[i] - ch1[i];                 /* side = L - R */
            plan_subframe(sa0, n, bd, profile, &pS, sa, r1, r2);
            for (int i = 0; i < n; i++) sa1[i] = (int32_t)(((int64_t)ch0[i] + ch1[i]) >> 1);
            plan_subframe(sa1, n, bd, profile, &pM, sa, r1, r2);
            for (int i = 0; i < n; i++) sa2[i] = ch1[i] - (int32_t)((int64_t)aq * ch0[i] >> 12);
            plan_subframe(sa2, n, bd, profile, &pA, sa, r1, r2);
            double c_lr = pL.est + pR.est;
            double c_ms = pM.est + pS.est;
            double c_ls = pL.est + pS.est;
            double c_rs = pR.est + pS.est;
            double c_ad = pL.est + pA.est;
            free(sa0); free(sa1); free(sa2);

            uint8_t mode = 1;
            double best = c_lr;
            if (c_ms < best) { best = c_ms; mode = 2; }
            if (c_ad < best) { best = c_ad; mode = 3; }
            if (c_ls < best) { best = c_ls; mode = 4; }
            if (c_rs < best) { best = c_rs; mode = 5; }

            buf_put(out, &mode, 1);
            if (mode == 3) {
                uint8_t t[2]; put_u16(t, (uint16_t)(int16_t)aq); buf_put(out, t, 2);
                int32_t *sd = ch1;
                for (int i = 0; i < n; i++) sd[i] = ch1[i] - (int32_t)((int64_t)aq * ch0[i] >> 12);
                emit_subframe(out, ch0, n, bd, profile, sa, r1, r2);
                emit_subframe(out, sd, n, bd + 3, profile, sa, r1, r2);
            } else if (mode == 2) {
                int32_t *m = ch0, *sd = ch1;
                for (int i = 0; i < n; i++) {
                    int32_t lv = ch0[i], rv = ch1[i];
                    m[i] = (int32_t)(((int64_t)lv + rv) >> 1);
                    sd[i] = lv - rv;
                }
                emit_subframe(out, m, n, bd, profile, sa, r1, r2);
                emit_subframe(out, sd, n, bd + 1, profile, sa, r1, r2);
            } else if (mode == 4) {
                int32_t *sd = ch1;
                for (int i = 0; i < n; i++) sd[i] = ch0[i] - ch1[i];
                emit_subframe(out, ch0, n, bd, profile, sa, r1, r2);
                emit_subframe(out, sd, n, bd + 1, profile, sa, r1, r2);
            } else if (mode == 5) {
                int32_t *sd = ch0;
                for (int i = 0; i < n; i++) sd[i] = ch0[i] - ch1[i];
                emit_subframe(out, ch1, n, bd, profile, sa, r1, r2);
                emit_subframe(out, sd, n, bd + 1, profile, sa, r1, r2);
            } else {
                emit_subframe(out, ch0, n, bd, profile, sa, r1, r2);
                emit_subframe(out, ch1, n, bd, profile, sa, r1, r2);
            }
        }
    }

    free(sa); free(r1); free(r2); free(ch0); free(ch1);
    uint32_t crc = cyl_crc32(out->p + start, out->n - start, 0);
    uint8_t c[4]; put_u32(c, crc); buf_put(out, c, 4);
    return 0;
}

int cyl_frame_decode(const uint8_t *p, size_t len, int32_t **stems, int nstems, int channels,
                     int bd, int *n_out) {
    if (len < 8 + 4) return -1;
    int n = (int)get_u16(p + 4);
    int nst = p[6];
    if (nst != nstems) return -1;
    size_t at = 8;
    for (int s = 0; s < nstems; s++) {
        if (at >= len) return -1;
        int mode = p[at++];
        int32_t *dst = stems[s];

        if (mode == 0) {
            if (channels != 1) return -1;
            int used = decode_subframe(p + at, len - at, n, bd, dst);
            if (used < 0) return -1;
            at += (size_t)used;
        } else if (mode == 6) {
            if (channels < 1 || channels > CYL_MAX_CH) return -1;
            int32_t *tmp = tls_ab((size_t)n);
            if (!tmp) return -1;
            for (int c = 0; c < channels; c++) {
                int used = decode_subframe(p + at, len - at, n, bd, tmp);
                if (used < 0) return -1;
                at += (size_t)used;
                for (int i = 0; i < n; i++) dst[i * channels + c] = tmp[i];
            }
        } else {
            if (channels != 2) return -1;
            int32_t aq = 0;
            if (mode == 3) { aq = (int16_t)get_u16(p + at); at += 2; }
            int32_t *ab = tls_ab((size_t)n * 2);
            if (!ab) return -1;
            int32_t *a = ab, *b = ab + n;

            int used1 = decode_subframe(p + at, len - at, n, bd, a);
            if (used1 < 0) return -1;
            at += (size_t)used1;
            int bd2 = (mode == 1) ? bd : (bd + ((mode == 3) ? 3 : 1));
            int used2 = decode_subframe(p + at, len - at, n, bd2, b);
            if (used2 < 0) return -1;
            at += (size_t)used2;

            if (mode == 1) {
                for (int i = 0; i < n; i++) { dst[i * 2] = a[i]; dst[i * 2 + 1] = b[i]; }
            } else if (mode == 4) {
                for (int i = 0; i < n; i++) { dst[i * 2] = a[i]; dst[i * 2 + 1] = a[i] - b[i]; }
            } else if (mode == 5) {
                for (int i = 0; i < n; i++) { dst[i * 2 + 1] = a[i]; dst[i * 2] = a[i] + b[i]; }
            } else if (mode == 2) {
                for (int i = 0; i < n; i++) {
                    int64_t l = (int64_t)a[i] + ((b[i] & 1) + (int64_t)(b[i] >> 1));
                    dst[i * 2] = (int32_t)l;
                    dst[i * 2 + 1] = (int32_t)(l - b[i]);
                }
            } else {
                for (int i = 0; i < n; i++) {
                    int32_t l = a[i];
                    dst[i * 2] = l;
                    dst[i * 2 + 1] = b[i] + (int32_t)((int64_t)aq * l >> 12);
                }
            }
        }
    }
    if (at != len - 4) return -1;
    uint32_t crc = get_u32(p + len - 4);
    if (crc != cyl_crc32(p, len - 4, 0)) return -1;
    *n_out = n;
    return 0;
}
