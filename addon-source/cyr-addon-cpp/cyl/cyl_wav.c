#include "cyl_internal.h"
#include <stdio.h>

typedef struct { uint16_t tag; uint32_t size; } Chunk;

static int read_exact(FILE *f, void *p, size_t n) { return fread(p, 1, n, f) == n ? 0 : -1; }

int cyl_wav_read(const char *path, CylWav *w, char *err, size_t errlen) {
    FILE *f = fopen(path, "rb");
    if (!f) { snprintf(err, errlen, "打不开 %s", path); return -1; }
    uint8_t hdr[12];
    if (read_exact(f, hdr, 12) || memcmp(hdr, "RIFF", 4) || memcmp(hdr + 8, "WAVE", 4)) {
        snprintf(err, errlen, "不是 WAV 文件"); fclose(f); return -1;
    }
    uint16_t fmt_tag = 0, channels = 0, bits = 0;
    uint32_t rate = 0;
    uint8_t *data = NULL; uint32_t data_len = 0;
    int have_fmt = 0;

    while (1) {
        uint8_t ck[8];
        if (read_exact(f, ck, 8)) break;
        uint32_t size = get_u32(ck + 4);
        if (!memcmp(ck, "fmt ", 4)) {
            uint8_t *b = (uint8_t *)malloc(size);
            if (!b || read_exact(f, b, size)) { free(b); break; }
            fmt_tag = get_u16(b);
            channels = get_u16(b + 2);
            rate = get_u32(b + 4);
            bits = get_u16(b + 14);
            if (fmt_tag == 0xFFFE && size >= 40) fmt_tag = get_u16(b + 24);
            free(b);
            have_fmt = 1;
        } else if (!memcmp(ck, "data", 4)) {
            data_len = size;
            data = (uint8_t *)malloc(data_len ? data_len : 1);
            if (!data || read_exact(f, data, data_len)) { free(data); data = NULL; break; }
        } else {
            fseek(f, (long)size + (size & 1), SEEK_CUR);
        }
    }
    fclose(f);
    if (!have_fmt || !data || !channels || !rate) { free(data); snprintf(err, errlen, "WAV 结构不完整"); return -1; }
    if (fmt_tag != 1 && fmt_tag != 3) { free(data); snprintf(err, errlen, "只支持 PCM/浮点 WAV（tag=%u）", fmt_tag); return -1; }

    uint32_t bps = (bits + 7) / 8;
    uint64_t frames = data_len / (bps * channels);
    w->sample_rate = rate;
    w->channels = channels;
    w->bit_depth = bits;
    w->frames = frames;
    w->pcm = (int32_t *)malloc(sizeof(int32_t) * (size_t)frames * channels);
    if (!w->pcm) { free(data); return -1; }

    for (uint64_t i = 0; i < frames * channels; i++) {
        int32_t v = 0;
        if (bits == 8) {
            v = ((int32_t)data[i] - 128) * 256;      /* 8bit 无符号 → 16bit 量级 */
        } else if (bits == 16) {
            v = (int16_t)get_u16(data + i * 2);
        } else if (bits == 24) {
            uint32_t u = (uint32_t)data[i * 3] | ((uint32_t)data[i * 3 + 1] << 8) | ((uint32_t)data[i * 3 + 2] << 16);
            if (u & 0x800000u) u |= 0xFF000000u;
            v = (int32_t)u;
        } else if (bits == 32) {
            v = (int32_t)get_u32(data + i * 4);
        }
        w->pcm[i] = v;
    }
    free(data);
    return 0;
}

int cyl_wav_write(const char *path, const CylWav *w, char *err, size_t errlen) {
    FILE *f = fopen(path, "wb");
    if (!f) { snprintf(err, errlen, "写不了 %s", path); return -1; }
    uint32_t bps = (w->bit_depth + 7) / 8;
    uint64_t data_bytes = w->frames * w->channels * bps;
    uint8_t h[44];
    memset(h, 0, sizeof(h));
    memcpy(h, "RIFF", 4);
    put_u32(h + 4, (uint32_t)(36 + data_bytes));
    memcpy(h + 8, "WAVE", 4);
    memcpy(h + 12, "fmt ", 4);
    put_u32(h + 16, 16);
    put_u16(h + 20, 1);
    put_u16(h + 22, w->channels);
    put_u32(h + 24, w->sample_rate);
    put_u32(h + 28, w->sample_rate * w->channels * bps);
    put_u16(h + 32, (uint16_t)(w->channels * bps));
    put_u16(h + 34, w->bit_depth);
    memcpy(h + 36, "data", 4);
    put_u32(h + 40, (uint32_t)data_bytes);
    fwrite(h, 1, 44, f);

    uint8_t *buf = (uint8_t *)malloc((size_t)data_bytes);
    if (!buf) { fclose(f); return -1; }
    for (uint64_t i = 0; i < w->frames * w->channels; i++) {
        int32_t v = w->pcm[i];
        if (w->bit_depth == 8) {
            buf[i] = (uint8_t)((v >> 8) + 128);
        } else if (w->bit_depth == 16) {
            put_u16(buf + i * 2, (uint16_t)(int16_t)v);
        } else if (w->bit_depth == 24) {
            buf[i * 3] = (uint8_t)v;
            buf[i * 3 + 1] = (uint8_t)(v >> 8);
            buf[i * 3 + 2] = (uint8_t)(v >> 16);
        } else {
            put_u32(buf + i * 4, (uint32_t)v);
        }
    }
    fwrite(buf, 1, data_bytes, f);
    free(buf);
    fclose(f);
    return 0;
}

void cyl_wav_free(CylWav *w) { if (w) { free(w->pcm); w->pcm = NULL; } }

/* --------------------------------------------------------- FLAC 元数据解析 */

int cyl_flac_meta_scan(const char *path,
                       int (*cb)(void *ud, uint32_t type, const uint8_t *data, uint32_t len),
                       void *ud, char *err, size_t errlen) {
    FILE *f = fopen(path, "rb");
    if (!f) { snprintf(err, errlen, "打不开 %s", path); return -1; }
    uint8_t tag[4];
    if (read_exact(f, tag, 4) || memcmp(tag, "fLaC", 4)) {
        snprintf(err, errlen, "不是 FLAC 文件"); fclose(f); return -1;
    }
    while (1) {
        uint8_t h[4];
        if (read_exact(f, h, 4)) break;
        int last = (h[0] & 0x80) != 0;
        uint32_t type = h[0] & 0x7F;
        uint32_t len = ((uint32_t)h[1] << 16) | ((uint32_t)h[2] << 8) | h[3];
        uint8_t *d = NULL;
        if (len) {
            d = (uint8_t *)malloc(len);
            if (!d || read_exact(f, d, len)) { free(d); break; }
        }
        if (cb) cb(ud, type, d, len);
        free(d);
        if (last) break;
    }
    fclose(f);
    return 0;
}
