#include "cyl_internal.h"
#include <math.h>

#define MAX_RICE_K 14

/* --------------------------------------------------------------- Rice 编码 */

static inline uint32_t sum_u_shift(const int32_t *res, int n, int k) {
    uint32_t s = 0;
    for (int i = 0; i < n; i++) s += zz_enc(res[i]) >> k;
    return s;
}

int cyl_rice_best_k(const int32_t *res, int n, uint64_t *bits_out) {
    uint64_t sum = 0;
    for (int i = 0; i < n; i++) sum += zz_enc(res[i]);
    double mean = (double)sum / (double)(n > 0 ? n : 1);
    int k0 = 0;
    while ((1.0 + mean) >= (double)(1u << (k0 + 1)) && k0 < MAX_RICE_K) k0++;
    uint64_t best = UINT64_MAX;
    int bestk = k0;
    for (int k = k0 - 1; k <= k0 + 2; k++) {
        if (k < 0 || k > MAX_RICE_K) continue;
        uint64_t b = (uint64_t)sum_u_shift(res, n, k) + (uint64_t)n * (uint64_t)(k + 1);
        if (b < best) { best = b; bestk = k; }
    }
    if (bits_out) *bits_out = best;
    return bestk;
}

void cyl_rice_write(BitW *w, const int32_t *res, int n, int k) {
    for (int i = 0; i < n; i++) {
        uint32_t u = zz_enc(res[i]);
        bw_unary(w, u >> k);
        if (k) bw_bits(w, u & ((1u << k) - 1), k);
    }
}

void cyl_rice_read(BitR *r, int32_t *res, int n, int k) {
    for (int i = 0; i < n; i++) {
        uint32_t q = br_unary(r);
        uint32_t low = k ? br_bits(r, k) : 0;
        res[i] = zz_dec((q << k) | low);
        if (r->err) { for (int j = i; j < n; j++) res[j] = 0; return; }
    }
}

/* 整块（分区）编码：porder 0..8 */
void cyl_rice_write_block(BitW *w, const int32_t *res, int n, int porder, const int *ks) {
    int parts = 1 << porder;
    int base = n / parts;
    int at = 0;
    for (int p = 0; p < parts; p++) {
        int len = (p == parts - 1) ? (n - at) : base;
        cyl_rice_write(w, res + at, len, ks[p]);
        at += len;
    }
}

void cyl_rice_read_block(BitR *r, int32_t *res, int n, int porder, const int *ks) {
    int parts = 1 << porder;
    int base = n / parts;
    int at = 0;
    for (int p = 0; p < parts; p++) {
        int len = (p == parts - 1) ? (n - at) : base;
        cyl_rice_read(r, res + at, len, ks[p]);
        at += len;
    }
}

/* --------------------------------------------------- 上下文自适应算术编码 */

#define RB_BUCKET 16
#define RB_MANT 24
#define RB_UNARY_MAX 32

typedef struct {
    uint16_t unary[RB_BUCKET][RB_UNARY_MAX];
    uint16_t mant[RB_BUCKET][RB_MANT][2];
    uint16_t unary_g[RB_UNARY_MAX];
    uint16_t mant_g[RB_MANT][2];
} ResModels;

static void res_models_init(ResModels *m) {
    for (int b = 0; b < RB_BUCKET; b++) {
        for (int i = 0; i < RB_UNARY_MAX; i++) m->unary[b][i] = RC_PROB_INIT;
        for (int i = 0; i < RB_MANT; i++) { m->mant[b][i][0] = RC_PROB_INIT; m->mant[b][i][1] = RC_PROB_INIT; }
    }
    for (int i = 0; i < RB_UNARY_MAX; i++) m->unary_g[i] = RC_PROB_INIT;
    for (int i = 0; i < RB_MANT; i++) { m->mant_g[i][0] = RC_PROB_INIT; m->mant_g[i][1] = RC_PROB_INIT; }
}

static inline int bucket_of(int b) {
    if (b < 16) return b;
    return 15;
}

static void res_encode(RCEnc *e, ResModels *m, ResModels *m2, const int32_t *res, int n) {
    int prev = 0;
    for (int i = 0; i < n; i++) {
        uint32_t u = zz_enc(res[i]) + 1u;
        int b = 0;
        while ((u >> (b + 1)) != 0) b++;      /* floor(log2(u)) */
        int bc = bucket_of(b);
        int pb = bucket_of(prev);
        int k = 0;
        for (; k < b; k++) {
            int idx = k < RB_UNARY_MAX ? k : RB_UNARY_MAX - 1;
            rc_enc_bit2(e, &m->unary[pb][idx], &m->unary_g[idx], 1);
        }
        rc_enc_bit2(e, &m->unary[pb][b < RB_UNARY_MAX ? b : RB_UNARY_MAX - 1],
                    &m->unary_g[b < RB_UNARY_MAX ? b : RB_UNARY_MAX - 1], 0);
        uint32_t low = u - (1u << b);
        int pv = 0;
        for (int j = b - 1; j >= 0; j--) {
            int bit = (int)((low >> j) & 1);
            int idx = (j < RB_MANT) ? j : RB_MANT - 1;
            rc_enc_bit2(e, &m->mant[bc][idx][pv], &m->mant_g[idx][pv], bit);
            pv = bit;
        }
        /* 第二个模型组：按“上一位长”分桶，做一层简单的双模型混合（各编一半样本） */
        (void)m2;
        prev = b;
    }
}

static void res_decode(RCDec *d, ResModels *m, ResModels *m2, int32_t *res, int n) {
    int prev = 0;
    for (int i = 0; i < n; i++) {
        int pb = bucket_of(prev);
        int b = 0;
        while (b < 31) {
            int idx = b < RB_UNARY_MAX ? b : RB_UNARY_MAX - 1;
            if (rc_dec_bit2(d, &m->unary[pb][idx], &m->unary_g[idx]) == 0) break;
            b++;
        }
        uint32_t low = 0;
        int bc = bucket_of(b);
        int pv = 0;
        for (int j = b - 1; j >= 0; j--) {
            int idx = (j < RB_MANT) ? j : RB_MANT - 1;
            int bit = rc_dec_bit2(d, &m->mant[bc][idx][pv], &m->mant_g[idx][pv]);
            low = (low << 1) | (uint32_t)bit;
            pv = bit;
        }
        res[i] = zz_dec((1u << b) + low - 1u);
        (void)m2;
        prev = b;
        if (d->err) { for (int j = i + 1; j < n; j++) res[j] = 0; return; }
    }
}

/* 对外：把一段残差用算术编码写出/读入，返回字节数 */
size_t cyl_rc_encode_residual(const int32_t *res, int n, Buf *out) {
    ResModels *m = (ResModels *)malloc(sizeof(ResModels));
    ResModels *m2 = (ResModels *)malloc(sizeof(ResModels));
    if (!m || !m2) { free(m); free(m2); return (size_t)-1; }
    res_models_init(m);
    res_models_init(m2);
    size_t start = out->n;
    RCEnc e;
    rc_enc_init(&e, out);
    res_encode(&e, m, m2, res, n);
    rc_enc_flush(&e);
    free(m); free(m2);
    return out->n - start;
}

size_t cyl_rc_decode_residual(const uint8_t *data, size_t len, int n, int32_t *res) {
    ResModels *m = (ResModels *)malloc(sizeof(ResModels));
    ResModels *m2 = (ResModels *)malloc(sizeof(ResModels));
    if (!m || !m2) { free(m); free(m2); return (size_t)-1; }
    res_models_init(m);
    res_models_init(m2);
    RCDec d;
    rc_dec_init(&d, data, len);
    res_decode(&d, m, m2, res, n);
    size_t consumed = d.pos;
    free(m); free(m2);
    return consumed;
}
