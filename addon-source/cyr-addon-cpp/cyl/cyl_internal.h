#ifndef CYL_INTERNAL_H
#define CYL_INTERNAL_H

#include "cyl.h"
#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include <stdlib.h>

/* ------------------------------------------------------------ 小端写入 */

static inline void put_u16(uint8_t *p, uint16_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); }
static inline void put_u32(uint8_t *p, uint32_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); p[2] = (uint8_t)(v >> 16); p[3] = (uint8_t)(v >> 24); }
static inline void put_u64(uint8_t *p, uint64_t v) { put_u32(p, (uint32_t)v); put_u32(p + 4, (uint32_t)(v >> 32)); }
static inline uint16_t get_u16(const uint8_t *p) { return (uint16_t)(p[0] | (p[1] << 8)); }
static inline uint32_t get_u32(const uint8_t *p) { return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24); }
static inline uint64_t get_u64(const uint8_t *p) { return (uint64_t)get_u32(p) | ((uint64_t)get_u32(p + 4) << 32); }

/* --------------------------------------------------------------- 动态数组 */

typedef struct { uint8_t *p; size_t n, cap; } Buf;

static inline void buf_init(Buf *b) { b->p = NULL; b->n = b->cap = 0; }
static inline void buf_free(Buf *b) { free(b->p); b->p = NULL; b->n = b->cap = 0; }

static inline int buf_reserve(Buf *b, size_t extra) {
    if (b->n + extra <= b->cap) return 0;
    size_t cap = b->cap ? b->cap : 1024;
    while (cap < b->n + extra) cap *= 2;
    uint8_t *np = (uint8_t *)realloc(b->p, cap);
    if (!np) return -1;
    b->p = np; b->cap = cap;
    return 0;
}
static inline int buf_put(Buf *b, const void *d, size_t n) {
    if (buf_reserve(b, n)) return -1;
    if (d) memcpy(b->p + b->n, d, n);
    else memset(b->p + b->n, 0, n);
    b->n += n;
    return 0;
}
static inline int buf_u8(Buf *b, uint8_t v) { return buf_put(b, &v, 1); }
static inline int buf_u16le(Buf *b, uint16_t v) { uint8_t t[2]; put_u16(t, v); return buf_put(b, t, 2); }
static inline int buf_u32le(Buf *b, uint32_t v) { uint8_t t[4]; put_u32(t, v); return buf_put(b, t, 4); }
static inline int buf_u64le(Buf *b, uint64_t v) { uint8_t t[8]; put_u64(t, v); return buf_put(b, t, 8); }

/* ----------------------------------------------------------------- 位输出 */

typedef struct {
    Buf *out;
    uint64_t acc;      /* 位缓冲，高位先出 */
    int nbits;
    int err;
} BitW;

static inline void bw_init(BitW *w, Buf *out) { w->out = out; w->acc = 0; w->nbits = 0; w->err = 0; }

static inline void bw_bit(BitW *w, int b) {
    w->acc = (w->acc << 1) | (uint64_t)(b & 1);
    if (++w->nbits == 8) {
        uint8_t byte = (uint8_t)w->acc;
        if (buf_put(w->out, &byte, 1)) w->err = 1;
        w->acc = 0; w->nbits = 0;
    }
}

static inline void bw_bits(BitW *w, uint32_t v, int n) {
    for (int i = n - 1; i >= 0; i--) bw_bit(w, (int)((v >> i) & 1));
}

static inline void bw_u8(BitW *w, uint8_t v) {
    if (w->nbits == 0) { if (buf_put(w->out, &v, 1)) w->err = 1; }
    else bw_bits(w, v, 8);
}

static inline void bw_u16(BitW *w, uint16_t v) { bw_u8(w, (uint8_t)(v >> 8)); bw_u8(w, (uint8_t)v); }
static inline void bw_u32(BitW *w, uint32_t v) {
    for (int i = 3; i >= 0; i--) bw_u8(w, (uint8_t)(v >> (i * 8)));
}
static inline void bw_unary(BitW *w, uint32_t q) {
    for (uint32_t i = 0; i < q; i++) bw_bit(w, 0);
    bw_bit(w, 1);
}
static inline void bw_align(BitW *w) {
    while (w->nbits) bw_bit(w, 0);
}

/* ----------------------------------------------------------------- 位输入 */
/* 64 位缓冲、MSB 优先：一次装 8 字节，unary 用 clz 直接数 0，避免逐位函数调用。 */

typedef struct {
    const uint8_t *p;
    size_t n;      /* 字节数 */
    size_t pos;    /* 字节位置 */
    uint64_t acc;  /* 左对齐位缓冲：高 nbits 位有效，其余位恒为 0 */
    int nbits;
    int err;
} BitR;

static inline void br_init(BitR *r, const uint8_t *p, size_t n) {
    r->p = p; r->n = n; r->pos = 0; r->acc = 0; r->nbits = 0; r->err = 0;
}

static inline void br_refill(BitR *r) {
    if (r->nbits > 56) return;
    if (r->pos + 8 <= r->n) {
        uint64_t v;
        memcpy(&v, r->p + r->pos, 8);
        v = __builtin_bswap64(v);
        int avail = 64 - r->nbits;
        int bytes = avail >> 3;                 /* 可追加的整字节数 1..8 */
        uint64_t w = v >> (64 - bytes * 8);     /* 取 v 的高 bytes 字节 */
        r->acc |= w << (avail & 7);
        r->nbits += bytes * 8;
        r->pos += (size_t)bytes;
    } else {
        while (r->nbits <= 56 && r->pos < r->n) {
            r->acc |= (uint64_t)r->p[r->pos++] << (56 - r->nbits);
            r->nbits += 8;
        }
    }
}

static inline uint32_t br_bits(BitR *r, int k) {
    if (k <= 0) return 0;
    if (r->nbits < k) {
        br_refill(r);
        if (r->nbits < k) {
            uint32_t v = r->nbits > 0 ? (uint32_t)(r->acc >> (64 - k)) : 0;
            r->acc = 0; r->nbits = 0; r->err = 1;
            return v;
        }
    }
    uint32_t v = (uint32_t)(r->acc >> (64 - k));
    r->acc <<= k;
    r->nbits -= k;
    return v;
}

static inline int br_bit(BitR *r) { return (int)br_bits(r, 1); }
static inline uint8_t br_u8(BitR *r) { return (uint8_t)br_bits(r, 8); }
static inline uint16_t br_u16(BitR *r) { return (uint16_t)br_bits(r, 16); }
static inline uint32_t br_u32(BitR *r) { return br_bits(r, 32); }

static inline uint32_t br_unary(BitR *r) {
    uint32_t q = 0;
    for (;;) {
        if (r->nbits < 32) br_refill(r);
        if (r->nbits == 0) { r->err = 1; return q; }
        uint64_t x = r->acc;
        int lz = x ? __builtin_clzll(x) : 64;
        if (lz < r->nbits) {
            q += (uint32_t)lz;
            int used = lz + 1;
            r->acc <<= used;
            r->nbits -= used;
            return q;
        }
        q += (uint32_t)r->nbits;
        r->acc = 0; r->nbits = 0;
        if (q > (1u << 30)) { r->err = 1; return q; }
    }
}
static inline void br_align(BitR *r) { r->acc = 0; r->nbits = 0; }

/* -------------------------------------------------------------- 算术编码 */

#define RC_PROB_BITS 11
#define RC_PROB_INIT 1024
#define RC_PROB_TOTAL (1u << RC_PROB_BITS)
#define RC_MOVE_BITS 4

typedef struct { Buf *out; uint64_t low; uint32_t range; uint8_t cache; int64_t cache_size; } RCEnc;

void rc_enc_init(RCEnc *e, Buf *out);
void rc_enc_bit(RCEnc *e, uint16_t *prob, int bit);
void rc_enc_bit2(RCEnc *e, uint16_t *pc, uint16_t *pg, int bit);
void rc_enc_flush(RCEnc *e);

typedef struct { const uint8_t *p; size_t n, pos; uint32_t range; uint32_t code; int err; } RCDec;

void rc_dec_init(RCDec *d, const uint8_t *p, size_t n);
int  rc_dec_bit(RCDec *d, uint16_t *prob);
int  rc_dec_bit2(RCDec *d, uint16_t *pc, uint16_t *pg);

/* ------------------------------------------------------------------ 校验 */

uint32_t cyl_crc32(const void *data, size_t n, uint32_t prev);
uint32_t cyl_crc32_update(uint32_t crc, const void *data, size_t n);

typedef struct { uint32_t h[4]; uint64_t len; uint8_t buf[64]; size_t used; } Md5;
void md5_init(Md5 *m);
void md5_update(Md5 *m, const void *data, size_t n);
void md5_final(Md5 *m, uint32_t out[4]);

/* 模块间接口 */
int  cyl_rice_best_k(const int32_t *res, int n, uint64_t *bits_out);
void cyl_lpc_restore_block(int32_t * restrict out, const int32_t * restrict res, int n, const int32_t * restrict q, int order, int shift);
void cyl_rice_write(BitW *w, const int32_t *res, int n, int k);
void cyl_rice_read(BitR *r, int32_t *res, int n, int k);
void cyl_rice_write_block(BitW *w, const int32_t *res, int n, int porder, const int *ks);
void cyl_rice_read_block(BitR *r, int32_t *res, int n, int porder, const int *ks);
size_t cyl_rc_encode_residual(const int32_t *res, int n, Buf *out);
size_t cyl_rc_decode_residual(const uint8_t *data, size_t len, int n, int32_t *res);

int32_t cyl_fixed_residual(const int32_t *x, int i, int order);
int32_t cyl_fixed_restore(int32_t resid, const int32_t *x, int order);
int  cyl_lpc_analyze(const int32_t *x, int n, int max_order, double *a_out);
int  cyl_lpc_analyze_win(const int32_t *x, int n, int max_order, double *a_out, int win);
double cyl_lpc_try(const int32_t *x, int n, int order, const double *coef, int precision,
                   int32_t *res, int *shift_out, int32_t *q_out);
int  cyl_lpc_quantize(const double *a, int order, int precision, int32_t *q, int *shift);

/* zigzag */
static inline uint32_t zz_enc(int32_t v) { return ((uint32_t)v << 1) ^ (uint32_t)(v >> 31); }
static inline int32_t zz_dec(uint32_t v) { return (int32_t)((v >> 1) ^ (uint32_t)(-(int32_t)(v & 1))); }

#endif
