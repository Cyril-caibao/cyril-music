#include "cyl_internal.h"

/* ------------------------------------------------------------------ CRC32 */

static uint32_t crc_table[256];
static int crc_table_ready = 0;

static void crc_init_table(void) {
    for (uint32_t i = 0; i < 256; i++) {
        uint32_t c = i;
        for (int k = 0; k < 8; k++) c = (c & 1) ? (0xEDB88320u ^ (c >> 1)) : (c >> 1);
        crc_table[i] = c;
    }
    crc_table_ready = 1;
}

uint32_t cyl_crc32_update(uint32_t crc, const void *data, size_t n) {
    if (!crc_table_ready) crc_init_table();
    const uint8_t *p = (const uint8_t *)data;
    for (size_t i = 0; i < n; i++) crc = crc_table[(crc ^ p[i]) & 0xFF] ^ (crc >> 8);
    return crc;
}

uint32_t cyl_crc32(const void *data, size_t n, uint32_t prev) {
    return cyl_crc32_update(prev ^ 0xFFFFFFFFu, data, n) ^ 0xFFFFFFFFu;
}

/* -------------------------------------------------------------------- MD5 */

#define MD5_F(x, y, z) (((x) & (y)) | (~(x) & (z)))
#define MD5_G(x, y, z) (((x) & (z)) | ((y) & ~(z)))
#define MD5_H(x, y, z) ((x) ^ (y) ^ (z))
#define MD5_I(x, y, z) ((y) ^ ((x) | ~(z)))
#define ROTL(x, n) (((x) << (n)) | ((x) >> (32 - (n))))

static const uint32_t md5_K[64] = {
    0xd76aa478,0xe8c7b756,0x242070db,0xc1bdceee,0xf57c0faf,0x4787c62a,0xa8304613,0xfd469501,
    0x698098d8,0x8b44f7af,0xffff5bb1,0x895cd7be,0x6b901122,0xfd987193,0xa679438e,0x49b40821,
    0xf61e2562,0xc040b340,0x265e5a51,0xe9b6c7aa,0xd62f105d,0x02441453,0xd8a1e681,0xe7d3fbc8,
    0x21e1cde6,0xc33707d6,0xf4d50d87,0x455a14ed,0xa9e3e905,0xfcefa3f8,0x676f02d9,0x8d2a4c8a,
    0xfffa3942,0x8771f681,0x6d9d6122,0xfde5380c,0xa4beea44,0x4bdecfa9,0xf6bb4b60,0xbebfbc70,
    0x289b7ec6,0xeaa127fa,0xd4ef3085,0x04881d05,0xd9d4d039,0xe6db99e5,0x1fa27cf8,0xc4ac5665,
    0xf4292244,0x432aff97,0xab9423a7,0xfc93a039,0x655b59c3,0x8f0ccc92,0xffeff47d,0x85845dd1,
    0x6fa87e4f,0xfe2ce6e0,0xa3014314,0x4e0811a1,0xf7537e82,0xbd3af235,0x2ad7d2bb,0xeb86d391
};
static const uint8_t md5_S[64] = {
    7,12,17,22,7,12,17,22,7,12,17,22,7,12,17,22,
    5,9,14,20,5,9,14,20,5,9,14,20,5,9,14,20,
    4,11,16,23,4,11,16,23,4,11,16,23,4,11,16,23,
    6,10,15,21,6,10,15,21,6,10,15,21,6,10,15,21
};

void md5_init(Md5 *m) {
    m->h[0] = 0x67452301; m->h[1] = 0xefcdab89; m->h[2] = 0x98badcfe; m->h[3] = 0x10325476;
    m->len = 0; m->used = 0;
}

static void md5_block(Md5 *m, const uint8_t *blk) {
    uint32_t w[16];
    for (int i = 0; i < 16; i++)
        w[i] = (uint32_t)blk[i*4] | ((uint32_t)blk[i*4+1] << 8) | ((uint32_t)blk[i*4+2] << 16) | ((uint32_t)blk[i*4+3] << 24);
    uint32_t a = m->h[0], b = m->h[1], c = m->h[2], d = m->h[3];
    for (int i = 0; i < 64; i++) {
        uint32_t f; int g;
        if (i < 16) { f = MD5_F(b,c,d); g = i; }
        else if (i < 32) { f = MD5_G(b,c,d); g = (5*i+1) & 15; }
        else if (i < 48) { f = MD5_H(b,c,d); g = (3*i+5) & 15; }
        else { f = MD5_I(b,c,d); g = (7*i) & 15; }
        uint32_t t = d; d = c; c = b;
        b = b + ROTL(a + f + md5_K[i] + w[g], md5_S[i]);
        a = t;
    }
    m->h[0] += a; m->h[1] += b; m->h[2] += c; m->h[3] += d;
}

void md5_update(Md5 *m, const void *data, size_t n) {
    const uint8_t *p = (const uint8_t *)data;
    m->len += n;
    if (m->used) {
        size_t need = 64 - m->used;
        if (n >= need) {
            memcpy(m->buf + m->used, p, need);
            md5_block(m, m->buf);
            m->used = 0; p += need; n -= need;
        } else {
            memcpy(m->buf + m->used, p, n);
            m->used += n;
            return;
        }
    }
    while (n >= 64) { md5_block(m, p); p += 64; n -= 64; }
    if (n) { memcpy(m->buf, p, n); m->used = n; }
}

void md5_final(Md5 *m, uint32_t out[4]) {
    uint64_t bits = m->len * 8;
    uint8_t pad[72];
    size_t padlen = (m->used < 56) ? (64 - m->used) : (128 - m->used);
    memset(pad, 0, sizeof(pad));
    pad[0] = 0x80;
    for (int i = 0; i < 8; i++) pad[padlen - 8 + i] = (uint8_t)(bits >> (8 * i));
    md5_update(m, pad, padlen);
    for (int i = 0; i < 4; i++) out[i] = m->h[i];
}

/* ------------------------------------------------------------ 二进制算术编码 */

void rc_enc_init(RCEnc *e, Buf *out) {
    e->out = out; e->low = 0; e->range = 0xFFFFFFFFu; e->cache = 0; e->cache_size = 1;
}

static void rc_shift_low(RCEnc *e) {
    if ((uint32_t)e->low < 0xFF000000u || (int)(e->low >> 32) != 0) {
        uint8_t temp = e->cache;
        do {
            uint8_t b = (uint8_t)(temp + (uint8_t)(e->low >> 32));
            if (buf_put(e->out, &b, 1)) return;
            temp = 0xFF;
        } while (--e->cache_size != 0);
        e->cache = (uint8_t)(e->low >> 24);
    }
    e->cache_size++;
    e->low = (uint32_t)e->low << 8;
}

void rc_enc_bit(RCEnc *e, uint16_t *prob, int bit) {
    uint32_t bound = (e->range >> RC_PROB_BITS) * (*prob);
    if (!bit) {
        e->range = bound;
        *prob = (uint16_t)(*prob + ((RC_PROB_TOTAL - *prob) >> RC_MOVE_BITS));
    } else {
        e->low += bound;
        e->range -= bound;
        *prob = (uint16_t)(*prob - (*prob >> RC_MOVE_BITS));
    }
    while (e->range < 0x01000000u) { e->range <<= 8; rc_shift_low(e); }
}

/* 双模型混合：细上下文 ×3 + 全局模型 ×1，缓解冷启动代价 */
static inline uint16_t mix_prob(uint16_t pc, uint16_t pg) {
    uint32_t p = ((uint32_t)pc * 3u + (uint32_t)pg) >> 2;
    if (p < 24u) p = 24u;
    if (p > RC_PROB_TOTAL - 24u) p = RC_PROB_TOTAL - 24u;
    return (uint16_t)p;
}

void rc_enc_bit2(RCEnc *e, uint16_t *pc, uint16_t *pg, int bit) {
    uint16_t p = mix_prob(*pc, *pg);
    uint32_t bound = (e->range >> RC_PROB_BITS) * p;
    if (!bit) {
        e->range = bound;
        *pc = (uint16_t)(*pc + ((RC_PROB_TOTAL - *pc) >> RC_MOVE_BITS));
        *pg = (uint16_t)(*pg + ((RC_PROB_TOTAL - *pg) >> (RC_MOVE_BITS + 2)));
    } else {
        e->low += bound;
        e->range -= bound;
        *pc = (uint16_t)(*pc - (*pc >> RC_MOVE_BITS));
        *pg = (uint16_t)(*pg - (*pg >> (RC_MOVE_BITS + 2)));
    }
    while (e->range < 0x01000000u) { e->range <<= 8; rc_shift_low(e); }
}

void rc_enc_flush(RCEnc *e) {
    for (int i = 0; i < 5; i++) rc_shift_low(e);
}

void rc_dec_init(RCDec *d, const uint8_t *p, size_t n) {
    d->p = p; d->n = n; d->pos = 0; d->range = 0xFFFFFFFFu; d->code = 0; d->err = 0;
    if (d->pos < d->n) d->pos++;            /* 首字节是进位占位，丢弃 */
    for (int i = 0; i < 4; i++) {
        d->code = (d->code << 8);
        if (d->pos < d->n) d->code |= d->p[d->pos++];
        else d->err = 1;
    }
}

int rc_dec_bit2(RCDec *d, uint16_t *pc, uint16_t *pg) {
    uint16_t p = mix_prob(*pc, *pg);
    uint32_t bound = (d->range >> RC_PROB_BITS) * p;
    int bit;
    if (d->code < bound) {
        d->range = bound; bit = 0;
        *pc = (uint16_t)(*pc + ((RC_PROB_TOTAL - *pc) >> RC_MOVE_BITS));
        *pg = (uint16_t)(*pg + ((RC_PROB_TOTAL - *pg) >> (RC_MOVE_BITS + 2)));
    } else {
        d->code -= bound; d->range -= bound; bit = 1;
        *pc = (uint16_t)(*pc - (*pc >> RC_MOVE_BITS));
        *pg = (uint16_t)(*pg - (*pg >> (RC_MOVE_BITS + 2)));
    }
    while (d->range < 0x01000000u) {
        d->range <<= 8;
        d->code = (d->code << 8) | (d->pos < d->n ? d->p[d->pos] : 0);
        d->pos++;
        if (d->pos > d->n + 8) d->err = 1;
    }
    return bit;
}

int rc_dec_bit(RCDec *d, uint16_t *prob) {
    uint32_t bound = (d->range >> RC_PROB_BITS) * (*prob);
    int bit;
    if (d->code < bound) {
        d->range = bound;
        *prob = (uint16_t)(*prob + ((RC_PROB_TOTAL - *prob) >> RC_MOVE_BITS));
        bit = 0;
    } else {
        d->code -= bound;
        d->range -= bound;
        *prob = (uint16_t)(*prob - (*prob >> RC_MOVE_BITS));
        bit = 1;
    }
    while (d->range < 0x01000000u) {
        d->range <<= 8;
        d->code <<= 8;
        if (d->pos < d->n) d->code |= d->p[d->pos++];
        else d->err = 1;
    }
    return bit;
}
