/* JNI 层：把 CYL 无损内核接进 CyrilCodec。
 *
 * 设计要点：
 *  - 编码走文件级流式轨源：Java 侧把每条音频解成 16 bit WAV 落盘，
 *    native 按块 fseek 读取，Java 堆里不驻留整首 PCM（避免长歌 OOM）；
 *  - 解码直接流式写 WAV（可带每轨 Q15 增益），不把整首歌读回 Java 堆；
 *  - 每条轨可带自己的时间线起止采样（start / length），区间外为静音。
 */
#include <jni.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include "cyl.h"

#define JNI_FN(name) Java_com_cyril_codec_CylCodec_##name

static char g_err[512];
/* 0 = 自动（按核数，最多 4）；1 = 单线程（导出校验失败时保底重编） */
static int g_threads_override = 0;
static int write_wav_header(FILE *f, int rate, int ch, int bits, uint64_t frames);

/* ------------------------------------------------------------ 文件流式轨源 */

typedef struct {
    FILE *f;
    long data_off;       /* PCM 在 WAV 中的偏移 */
    uint16_t channels;   /* 源声道：1 或 2 */
    uint16_t bps;        /* 每采样字节数（16 bit = 2） */
    uint64_t frames;     /* 本地有效帧数 */
} FileSrc;

static uint16_t rd_u16(const uint8_t *b) { return (uint16_t)(b[0] | (b[1] << 8)); }
static uint32_t rd_u32(const uint8_t *b) {
    return (uint32_t)b[0] | ((uint32_t)b[1] << 8) | ((uint32_t)b[2] << 16) | ((uint32_t)b[3] << 24);
}

static int16_t rd16(FILE *f) {
    uint8_t b[2];
    if (fread(b, 1, 2, f) != 2) return 0;
    return (int16_t)(b[0] | (b[1] << 8));
}

/* 打开 16 bit PCM WAV，定位 data 块并读出帧数。 */
static int wav_open(const char *path, FileSrc *c, char *err, int errsz) {
    memset(c, 0, sizeof(*c));
    FILE *f = fopen(path, "rb");
    if (!f) { snprintf(err, errsz, "打不开临时 WAV"); return -1; }

    uint8_t riff[12];
    if (fread(riff, 1, 12, f) != 12 || memcmp(riff, "RIFF", 4) != 0 || memcmp(riff + 8, "WAVE", 4) != 0) {
        fclose(f); snprintf(err, errsz, "不是 WAV 文件"); return -2;
    }

    uint16_t ch = 0, bps = 0;
    long data_off = -1;
    uint32_t data_len = 0;

    for (;;) {
        uint8_t tag[4], szb[4];
        if (fread(tag, 1, 4, f) != 4) break;
        if (fread(szb, 1, 4, f) != 4) break;
        uint32_t sz = rd_u32(szb);
        long pos = ftell(f);
        (void)pos;
        if (memcmp(tag, "fmt ", 4) == 0) {
            uint8_t fmt[16];
            if (fread(fmt, 1, 16, f) == 16) {
                ch = rd_u16(fmt + 2);
                bps = (uint16_t)(rd_u16(fmt + 14) / 8);
            }
            if (sz > 16) fseek(f, (long)(sz - 16), SEEK_CUR);
        } else if (memcmp(tag, "data", 4) == 0) {
            data_off = ftell(f);
            data_len = sz;
            fseek(f, (long)sz, SEEK_CUR);
        } else {
            fseek(f, (long)sz, SEEK_CUR);
        }
        if (sz & 1) fseek(f, 1, SEEK_CUR);
    }

    if (data_off < 0 || ch < 1 || ch > 2) { fclose(f); snprintf(err, errsz, "WAV 声道非法"); return -3; }
    if (bps != 2) { fclose(f); snprintf(err, errsz, "临时 WAV 必须是 16 bit"); return -4; }

    uint64_t frames;
    if (data_len > 0) {
        frames = (uint64_t)data_len / (uint32_t)(ch * bps);
    } else {
        fseek(f, 0, SEEK_END);
        long end = ftell(f);
        frames = (uint64_t)(end - data_off) / (uint32_t)(ch * bps);
    }

    c->f = f; c->data_off = data_off; c->channels = ch; c->bps = bps; c->frames = frames;
    return 0;
}

/* 读本地局部起点 local_start 起 n 帧，写成交错 int32；单声道源按左右复制。 */
static int file_src_read(void *ctx, uint64_t local_start, int n, int32_t *dst) {
    FileSrc *c = (FileSrc *)ctx;
    if (fseek(c->f, c->data_off + (long)local_start * c->channels * c->bps, SEEK_SET) != 0) return -1;
    for (int i = 0; i < n; i++) {
        int32_t l, r;
        if (c->channels == 1) {
            l = rd16(c->f);
            r = l;
        } else {
            l = rd16(c->f);
            r = rd16(c->f);
        }
        dst[i * 2] = l;
        dst[i * 2 + 1] = r;
    }
    return 0;
}

/* --------------------------------------------------------------- 工具 */

static void put_u32le(uint8_t *p, uint32_t v) {
    p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); p[2] = (uint8_t)(v >> 16); p[3] = (uint8_t)(v >> 24);
}
static void put_u16le(uint8_t *p, uint16_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); }

/* 生成 Vorbis Comment payload（与 FLAC 同构，CYL 直接复用） */
static int build_vorbis(JNIEnv *env, jobjectArray keys, jobjectArray vals, uint8_t **out, uint32_t *out_len) {
    *out = NULL; *out_len = 0;
    if (!keys) return 0;
    int n = (*env)->GetArrayLength(env, keys);
    if (n <= 0 || n > 64) return 0;

    size_t cap = 128;
    uint8_t *buf = (uint8_t *)malloc(cap);
    if (!buf) return -1;
    const char *vendor = "CyrilCodec CYL1";
    size_t vlen = strlen(vendor);
    size_t need = 4 + vlen + 4;
    if (need > cap) { cap = need * 2; buf = (uint8_t *)realloc(buf, cap); if (!buf) return -1; }
    put_u32le(buf, (uint32_t)vlen);
    memcpy(buf + 4, vendor, vlen);
    size_t at = 4 + vlen;
    put_u32le(buf + at, (uint32_t)n);
    at += 4;
    for (int i = 0; i < n; i++) {
        jstring k = (jstring)(*env)->GetObjectArrayElement(env, keys, i);
        jstring v = (jstring)(*env)->GetObjectArrayElement(env, vals, i);
        if (!k || !v) continue;
        const char *ks = (*env)->GetStringUTFChars(env, k, NULL);
        const char *vs = (*env)->GetStringUTFChars(env, v, NULL);
        if (ks && vs && *ks && *vs) {
            size_t klen = strlen(ks), vlen2 = strlen(vs);
            size_t total = klen + 1 + vlen2;
            if (at + 4 + total > cap) { cap = (at + 4 + total) * 2; buf = (uint8_t *)realloc(buf, cap); if (!buf) return -1; }
            put_u32le(buf + at, (uint32_t)total);
            at += 4;
            memcpy(buf + at, ks, klen); at += klen;
            buf[at++] = '=';
            memcpy(buf + at, vs, vlen2); at += vlen2;
        }
        if (ks) (*env)->ReleaseStringUTFChars(env, k, ks);
        if (vs) (*env)->ReleaseStringUTFChars(env, v, vs);
        (*env)->DeleteLocalRef(env, k);
        (*env)->DeleteLocalRef(env, v);
    }
    *out = buf;
    *out_len = (uint32_t)at;
    return 0;
}

/* --------------------------------------------------------------- 编码 */

JNIEXPORT jint JNICALL JNI_FN(nativeEncode)(
        JNIEnv *env, jclass cl, jstring outPath,
        jobjectArray wavPaths, jobjectArray names,
        jlongArray starts, jlongArray lens,
        jint sampleRate, jint bitDepth, jint blockSize, jint profile,
        jobjectArray tagKeys, jobjectArray tagVals, jstring lyrics, jfloatArray mixGains) {
    (void)cl;
    g_err[0] = 0;
    if (!outPath || !wavPaths) { snprintf(g_err, sizeof g_err, "参数为空"); return -1; }
    int nstem = (*env)->GetArrayLength(env, wavPaths);
    if (nstem <= 0 || nstem > CYL_MAX_STEMS) { snprintf(g_err, sizeof g_err, "轨数非法"); return -2; }

    FileSrc ctx[CYL_MAX_STEMS];
    CylStemSource src[CYL_MAX_STEMS];
    CylStemIn sin[CYL_MAX_STEMS];
    const char *nm[CYL_MAX_STEMS] = {0};
    jstring nameRef[CYL_MAX_STEMS] = {0};
    char pathBuf[CYL_MAX_STEMS][512];
    uint64_t frames = 0;
    int channels = 1;
    int rc = 0;

    memset(ctx, 0, sizeof(ctx));
    memset(src, 0, sizeof(src));
    memset(sin, 0, sizeof(sin));

    jlong *startsArr = NULL, *lensArr = NULL;
    if (starts) startsArr = (*env)->GetLongArrayElements(env, starts, NULL);
    if (lens)   lensArr   = (*env)->GetLongArrayElements(env, lens, NULL);

    for (int i = 0; i < nstem; i++) {
        jstring wp = (jstring)(*env)->GetObjectArrayElement(env, wavPaths, i);
        if (!wp) { snprintf(g_err, sizeof g_err, "第 %d 轨路径为空", i); rc = -3; goto done; }
        const char *wp_s = (*env)->GetStringUTFChars(env, wp, NULL);
        if (!wp_s) { snprintf(g_err, sizeof g_err, "取路径失败"); rc = -3; goto done; }
        snprintf(pathBuf[i], sizeof(pathBuf[i]), "%s", wp_s);
        (*env)->ReleaseStringUTFChars(env, wp, wp_s);
        (*env)->DeleteLocalRef(env, wp);

        if (wav_open(pathBuf[i], &ctx[i], g_err, sizeof g_err)) { rc = -4; goto done; }
        if (ctx[i].channels == 2) channels = 2;
        src[i].ctx = &ctx[i];
        src[i].read = file_src_read;

        sin[i].name = "stem";
        sin[i].pcm = NULL;
        sin[i].channels = (uint8_t)ctx[i].channels;
        sin[i].start = startsArr ? (uint64_t)startsArr[i] : 0;
        sin[i].length = lensArr && lensArr[i] > 0 ? (uint64_t)lensArr[i] : ctx[i].frames;
        if (sin[i].length > ctx[i].frames) sin[i].length = ctx[i].frames;

        uint64_t end = sin[i].start + sin[i].length;
        if (end > frames) frames = end;

        if (names) {
            nameRef[i] = (jstring)(*env)->GetObjectArrayElement(env, names, i);
            if (nameRef[i]) nm[i] = (*env)->GetStringUTFChars(env, nameRef[i], NULL);
        }
        sin[i].name = nm[i] ? nm[i] : "stem";
    }

    int32_t *mixmat = (int32_t *)malloc(sizeof(int32_t) * (size_t)nstem * 2);
    if (mixmat) {
        float *gm = NULL; jfloatArray ga = NULL;
        int glen = 0;
        if (mixGains) { ga = mixGains; glen = (*env)->GetArrayLength(env, ga); gm = (*env)->GetFloatArrayElements(env, ga, NULL); }
        for (int i = 0; i < nstem * 2; i++) mixmat[i] = 32768;
        if (gm) {
            for (int i = 0; i < nstem; i++) {
                float v = (i < glen) ? gm[i] : 1.0f;
                if (v < 0) v = 0; if (v > 4) v = 4;
                int32_t q = (int32_t)(v * 32768.0f + 0.5f);
                mixmat[i] = q;                 /* 行 0 = 左声道，列 = 轨 */
                mixmat[nstem + i] = q;         /* 行 1 = 右声道 */
            }
            (*env)->ReleaseFloatArrayElements(env, ga, gm, JNI_ABORT);
        }
    }

    uint8_t *tags = NULL; uint32_t tags_len = 0;
    build_vorbis(env, tagKeys, tagVals, &tags, &tags_len);

    uint8_t *lyr = NULL; uint32_t lyr_len = 0;
    const char *ltext = NULL;
    if (lyrics) {
        ltext = (*env)->GetStringUTFChars(env, lyrics, NULL);
        if (ltext && *ltext) { lyr_len = (uint32_t)strlen(ltext); lyr = (uint8_t *)malloc(lyr_len); if (lyr) memcpy(lyr, ltext, lyr_len); }
    }

    CylEncParams p;
    memset(&p, 0, sizeof(p));
    p.sample_rate = (uint32_t)(sampleRate > 0 ? sampleRate : 48000);
    p.bit_depth = (uint8_t)(bitDepth > 0 ? bitDepth : 16);
    p.channels = (uint8_t)channels;
    p.total_samples = frames;
    p.threads = g_threads_override;
    p.block_size = (uint32_t)(blockSize > 0 ? blockSize : 4096);
    p.profile = (uint8_t)(profile > 0 ? profile : 6);
    p.tags = tags; p.tags_len = tags_len;
    p.lyrics = lyr; p.lyrics_len = lyr_len;
    p.n_stems = (uint16_t)nstem;
    p.stems = sin;
    p.mix_rows = 2; p.mix_cols = (uint16_t)nstem; p.mix = mixmat;
    p.src = src;

    const char *out = (*env)->GetStringUTFChars(env, outPath, NULL);
    CylStats st;
    memset(&st, 0, sizeof(st));
    int r = cyl_encode(&p, out, &st, g_err, sizeof g_err);
    if (out) (*env)->ReleaseStringUTFChars(env, outPath, out);
    if (r) rc = -10;

    if (lyr) free(lyr);
    if (tags) free(tags);
    if (mixmat) free(mixmat);
    if (ltext) (*env)->ReleaseStringUTFChars(env, lyrics, ltext);

done:
    for (int i = 0; i < nstem; i++) {
        if (ctx[i].f) fclose(ctx[i].f);
        if (nameRef[i]) {
            if (nm[i]) (*env)->ReleaseStringUTFChars(env, nameRef[i], nm[i]);
            (*env)->DeleteLocalRef(env, nameRef[i]);
        }
    }
    if (startsArr) (*env)->ReleaseLongArrayElements(env, starts, startsArr, JNI_ABORT);
    if (lensArr)   (*env)->ReleaseLongArrayElements(env, lens, lensArr, JNI_ABORT);
    return rc;
}

/* --------------------------------------------------------------- 读取 */

JNIEXPORT jlong JNICALL JNI_FN(nativeOpen)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    g_err[0] = 0;
    if (!path) return 0;
    const char *p = (*env)->GetStringUTFChars(env, path, NULL);
    CylReader *r = cyl_open(p, g_err, sizeof g_err);
    if (p) (*env)->ReleaseStringUTFChars(env, path, p);
    return (jlong)(intptr_t)r;
}

JNIEXPORT jint JNICALL JNI_FN(nativeInfo)(JNIEnv *env, jclass cl, jlong h, jintArray out) {
    (void)cl;
    CylReader *r = (CylReader *)(intptr_t)h;
    if (!r || !out) return -1;
    CylInfo info;
    if (cyl_info(r, &info) != 0) { snprintf(g_err, sizeof g_err, "读取容器信息失败"); return -2; }
    jint v[6];
    v[0] = (jint)info.sample_rate;
    v[1] = (jint)info.channels;
    v[2] = (jint)info.bit_depth;
    v[3] = (jint)info.n_stems;
    v[4] = (jint)info.block_size;
    v[5] = (jint)info.profile;
    (*env)->SetIntArrayRegion(env, out, 0, 6, v);
    return 0;
}

/* 只解某一轨在 [off, off+len) 窗口内的样本，写短 WAV（导入 .cyl 工程时按 start/length 还原轨） */
JNIEXPORT jint JNICALL JNI_FN(nativeDecodeRangeToWav)(JNIEnv *env, jclass cl, jlong h,
                                                     jstring outPath, jfloatArray gains, jint stem_idx,
                                                     jlong off, jlong len) {
    (void)cl;
    g_err[0] = 0;
    CylReader *r = (CylReader *)(intptr_t)h;
    if (!r || !outPath) return -1;
    CylInfo info;
    if (cyl_info(r, &info) != 0) { snprintf(g_err, sizeof g_err, "读取容器信息失败"); return -2; }

    int nstem = (int)info.n_stems;
    if (stem_idx >= nstem) return -3;
    if (off < 0) off = 0;
    if ((uint64_t)off > info.total_samples) off = (jlong)info.total_samples;
    uint64_t n_out = len > 0 ? (uint64_t)len : info.total_samples;
    if ((uint64_t)off + n_out > info.total_samples) n_out = info.total_samples - (uint64_t)off;

    float *g = NULL; jfloatArray ga = NULL; jint glen = 0;
    if (gains) {
        ga = gains;
        glen = (*env)->GetArrayLength(env, ga);
        g = (*env)->GetFloatArrayElements(env, ga, NULL);
    }
    int32_t gq[64];
    for (int i = 0; i < nstem; i++) {
        float v = 1.0f;
        if (g && i < glen) v = g[i];
        if (v < 0) v = 0;
        if (v > 4) v = 4;
        gq[i] = (int32_t)(v * 32768.0f + 0.5f);
    }

    int ch = info.channels;
    int blk = (int)info.block_size;
    if (blk <= 0) blk = 4096;
    int32_t *acc = (int32_t *)calloc((size_t)blk * ch, sizeof(int32_t));
    int32_t *tmp = (int32_t *)malloc(sizeof(int32_t) * (size_t)blk * ch);
    if (!acc || !tmp) { free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT); return -4; }

    const char *op = (*env)->GetStringUTFChars(env, outPath, NULL);
    FILE *f = fopen(op, "wb");
    if (!f) { snprintf(g_err, sizeof g_err, "无法写入 WAV"); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op); free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT); return -5; }
    if (write_wav_header(f, (int)info.sample_rate, ch, info.bit_depth, n_out)) {
        fclose(f); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op); free(acc); free(tmp);
        if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
        snprintf(g_err, sizeof g_err, "写 WAV 头失败"); return -6;
    }

    int64_t lo = -(1LL << (info.bit_depth - 1));
    int64_t hi = (1LL << (info.bit_depth - 1)) - 1;
    uint32_t bps = (uint32_t)((info.bit_depth + 7) / 8);
    uint8_t *ob = (uint8_t *)malloc((size_t)blk * ch * bps);
    if (!ob) { fclose(f); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op); free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT); return -4; }

    int rc = 0;
    for (uint64_t st = 0; st < n_out; st += (uint64_t)blk) {
        int n = (int)((n_out - st) < (uint64_t)blk ? (n_out - st) : (uint64_t)blk);
        memset(acc, 0, sizeof(int32_t) * (size_t)n * ch);
        if (stem_idx >= 0) {
            uint64_t got = 0;
            if (cyl_read_stem(r, (uint16_t)stem_idx, (uint64_t)off + st, (uint64_t)n, tmp, &got, g_err, sizeof g_err) || (int)got != n) {
                snprintf(g_err, sizeof g_err, "读第 %d 轨失败", (int)stem_idx); rc = -7; break;
            }
            for (int i = 0; i < n * ch; i++) {
                int64_t v = (int64_t)tmp[i] * gq[stem_idx] >> 15;
                if (v < lo) v = lo; if (v > hi) v = hi;
                acc[i] = (int32_t)v;
            }
        } else {
            for (int s2 = 0; s2 < nstem; s2++) {
                uint64_t got = 0;
                if (cyl_read_stem(r, (uint16_t)s2, (uint64_t)off + st, (uint64_t)n, tmp, &got, g_err, sizeof g_err) || (int)got != n) {
                    snprintf(g_err, sizeof g_err, "读第 %d 轨失败", s2); rc = -7; break;
                }
                int32_t gv = gq[s2];
                for (int i = 0; i < n * ch; i++) acc[i] += (int32_t)(((int64_t)tmp[i] * gv) >> 15);
            }
            if (rc) break;
            for (int i = 0; i < n * ch; i++) {
                int64_t v = acc[i];
                if (v < lo) v = lo; if (v > hi) v = hi;
                acc[i] = (int32_t)v;
            }
        }
        for (int i = 0; i < n * ch; i++) {
            int64_t v = acc[i];
            uint8_t *q = ob + (size_t)i * bps;
            for (uint32_t b = 0; b < bps; b++) q[b] = (uint8_t)((v >> (8 * b)) & 0xFF);
        }
        if (fwrite(ob, bps, (size_t)n * ch, f) != (size_t)n * ch) { rc = -8; snprintf(g_err, sizeof g_err, "写 WAV 失败"); break; }
    }
    fclose(f);
    if (op) (*env)->ReleaseStringUTFChars(env, outPath, op);
    free(acc); free(tmp); free(ob);
    if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
    return rc;
}

JNIEXPORT jlong JNICALL JNI_FN(nativeFrames)(JNIEnv *env, jclass cl, jlong h) {
    (void)env; (void)cl;
    CylReader *r = (CylReader *)(intptr_t)h;
    if (!r) return 0;
    CylInfo info;
    if (cyl_info(r, &info) != 0) return 0;
    return (jlong)info.total_samples;
}

JNIEXPORT jstring JNICALL JNI_FN(nativeStemName)(JNIEnv *env, jclass cl, jlong h, jint idx) {
    (void)cl;
    CylReader *r = (CylReader *)(intptr_t)h;
    if (!r) return NULL;
    char buf[128];
    if (cyl_stem_name(r, (uint16_t)idx, buf, sizeof buf) != 0) return NULL;
    return (*env)->NewStringUTF(env, buf);
}

/* 读回第 idx 轨的时间线起止：out[0]=start，out[1]=length（采样）。 */
JNIEXPORT jint JNICALL JNI_FN(nativeStemRange)(JNIEnv *env, jclass cl, jlong h, jint idx, jlongArray out) {
    (void)cl;
    CylReader *r = (CylReader *)(intptr_t)h;
    if (!r || !out) return -1;
    uint64_t s = 0, l = 0;
    if (cyl_stem_range(r, (uint16_t)idx, &s, &l) != 0) return -2;
    jlong v[2] = { (jlong)s, (jlong)l };
    (*env)->SetLongArrayRegion(env, out, 0, 2, v);
    return 0;
}

JNIEXPORT jint JNICALL JNI_FN(nativeVerify)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    g_err[0] = 0;
    if (!path) return -1;
    const char *p = (*env)->GetStringUTFChars(env, path, NULL);
    CylReader *r = cyl_open(p, g_err, sizeof g_err);
    if (p) (*env)->ReleaseStringUTFChars(env, path, p);
    if (!r) return -2;
    int rc = cyl_verify(r, g_err, sizeof g_err);
    cyl_close(r);
    return rc;
}

JNIEXPORT jlongArray JNICALL JNI_FN(nativeVerifyProgress)(JNIEnv *env, jclass cl) {
    (void)cl;
    uint64_t total = 0;
    uint64_t done = cyl_verify_progress(&total);
    jlong v[2] = { (jlong)done, (jlong)total };
    jlongArray a = (*env)->NewLongArray(env, 2);
    if (a) (*env)->SetLongArrayRegion(env, a, 0, 2, v);
    return a;
}

JNIEXPORT void JNICALL JNI_FN(nativeClose)(JNIEnv *env, jclass cl, jlong h) {
    (void)env; (void)cl;
    CylReader *r = (CylReader *)(intptr_t)h;
    if (r) cyl_close(r);
}

/* ------------------------------------------------------- 解码为 WAV（流式） */

static int write_wav_header(FILE *f, int rate, int ch, int bits, uint64_t frames) {
    uint8_t h[44];
    uint32_t bps = (uint32_t)((bits + 7) / 8);
    uint32_t data_bytes = (uint32_t)(frames * ch * bps);
    memset(h, 0, sizeof h);
    memcpy(h, "RIFF", 4);
    put_u32le(h + 4, 36 + data_bytes);
    memcpy(h + 8, "WAVEfmt ", 8);
    put_u32le(h + 16, 16);
    put_u16le(h + 20, 1);
    put_u16le(h + 22, (uint16_t)ch);
    put_u32le(h + 24, (uint32_t)rate);
    put_u32le(h + 28, (uint32_t)(rate * (int)ch * (int)bps));
    put_u16le(h + 32, (uint16_t)(ch * bps));
    put_u16le(h + 34, (uint16_t)bits);
    memcpy(h + 36, "data", 4);
    put_u32le(h + 40, data_bytes);
    return fwrite(h, 1, 44, f) == 44 ? 0 : -1;
}

/* stem_idx < 0 表示混音；gains 可为空（默认 1.0） */
/* 编码进度：返回 {已完成帧, 总帧, 是否在跑}，供 UI 轮询（编码本身是阻塞调用） */
JNIEXPORT void JNICALL JNI_FN(nativeSetThreads)(JNIEnv *env, jclass cl, jint t) {
    (void)env; (void)cl;
    g_threads_override = (t > 0 && t <= 16) ? (int)t : 0;
}

JNIEXPORT jlongArray JNICALL JNI_FN(nativeEncodeProgress)(JNIEnv *env, jclass cl) {
    (void)cl;
    uint64_t total = 0;
    uint64_t done = cyl_encode_progress(&total);
    jlong v[3];
    v[0] = (jlong)done;
    v[1] = (jlong)total;
    v[2] = (jlong)cyl_encode_is_running();
    jlongArray a = (*env)->NewLongArray(env, 3);
    if (a) (*env)->SetLongArrayRegion(env, a, 0, 3, v);
    return a;
}

JNIEXPORT void JNICALL JNI_FN(nativeEncodeCancel)(JNIEnv *env, jclass cl) {
    (void)env; (void)cl;
    cyl_encode_request_cancel();
    snprintf(g_err, sizeof g_err, "已请求取消编码");
}

JNIEXPORT jint JNICALL JNI_FN(nativeDecodeToWav)(JNIEnv *env, jclass cl, jlong h,
                                                 jstring outPath, jfloatArray gains, jint stem_idx) {
    (void)cl;
    g_err[0] = 0;
    CylReader *r = (CylReader *)(intptr_t)h;
    if (!r || !outPath) return -1;
    CylInfo info;
    if (cyl_info(r, &info) != 0) { snprintf(g_err, sizeof g_err, "读取容器信息失败"); return -2; }

    int nstem = (int)info.n_stems;
    if (stem_idx >= nstem) return -3;

    float *g = NULL; jfloatArray ga = NULL;
    jint glen = 0;
    if (gains) {
        ga = gains;
        glen = (*env)->GetArrayLength(env, ga);
        g = (*env)->GetFloatArrayElements(env, ga, NULL);
    }
    int32_t gq[64];
    for (int i = 0; i < nstem; i++) {
        float v = 1.0f;
        if (g && i < glen) v = g[i];
        if (v < 0) v = 0;
        if (v > 4) v = 4;
        gq[i] = (int32_t)(v * 32768.0f + 0.5f);
    }

    int ch = info.channels;
    int blk = (int)info.block_size;
    if (blk <= 0) blk = 4096;
    int32_t *acc = (int32_t *)calloc((size_t)blk * ch, sizeof(int32_t));
    int32_t *tmp = (int32_t *)malloc(sizeof(int32_t) * (size_t)blk * ch);
    if (!acc || !tmp) { free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT); return -4; }

    const char *op = (*env)->GetStringUTFChars(env, outPath, NULL);
    FILE *f = fopen(op, "wb");
    if (!f) { snprintf(g_err, sizeof g_err, "无法写入 WAV"); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op); free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT); return -5; }
    if (write_wav_header(f, (int)info.sample_rate, ch, info.bit_depth, info.total_samples)) {
        fclose(f); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op); free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
        snprintf(g_err, sizeof g_err, "写 WAV 头失败"); return -6;
    }

    int64_t lo = -(1LL << (info.bit_depth - 1));
    int64_t hi = (1LL << (info.bit_depth - 1)) - 1;
    uint32_t bps = (uint32_t)((info.bit_depth + 7) / 8);
    uint8_t *ob = (uint8_t *)malloc((size_t)blk * ch * bps);
    if (!ob) { fclose(f); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op); free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT); return -4; }

    int rc = 0;
    for (uint64_t st = 0; st < info.total_samples; st += (uint64_t)blk) {
        int n = (int)((info.total_samples - st) < (uint64_t)blk ? (info.total_samples - st) : (uint64_t)blk);
        memset(acc, 0, sizeof(int32_t) * (size_t)n * ch);
        if (stem_idx >= 0) {
            uint64_t got = 0;
            if (cyl_read_stem(r, (uint16_t)stem_idx, st, (uint64_t)n, tmp, &got, g_err, sizeof g_err) || (int)got != n) {
                snprintf(g_err, sizeof g_err, "读第 %d 轨失败", (int)stem_idx); rc = -7; break;
            }
            for (int i = 0; i < n * ch; i++) {
                int64_t v = (int64_t)tmp[i] * gq[stem_idx] >> 15;
                if (v < lo) v = lo; if (v > hi) v = hi;
                acc[i] = (int32_t)v;
            }
        } else {
            for (int s = 0; s < nstem; s++) {
                uint64_t got = 0;
                if (cyl_read_stem(r, (uint16_t)s, st, (uint64_t)n, tmp, &got, g_err, sizeof g_err) || (int)got != n) {
                    snprintf(g_err, sizeof g_err, "读第 %d 轨失败", s); rc = -7; break;
                }
                int32_t gv = gq[s];
                for (int i = 0; i < n * ch; i++) {
                    int64_t v = (int64_t)acc[i] + ((int64_t)tmp[i] * gv >> 15);
                    if (v > (1LL << 31) - 1) v = (1LL << 31) - 1;
                    if (v < -((1LL << 31))) v = -((1LL << 31));
                    acc[i] = (int32_t)v;
                }
            }
            for (int i = 0; i < n * ch; i++) {
                int64_t v = acc[i];
                if (v < lo) v = lo; if (v > hi) v = hi;
                acc[i] = (int32_t)v;
            }
        }
        if (rc) break;
        for (int i = 0; i < n * ch; i++) {
            uint32_t u = (uint32_t)acc[i];
            for (uint32_t k = 0; k < bps; k++) ob[i * bps + k] = (uint8_t)(u >> (8 * k));
        }
        if (fwrite(ob, 1, (size_t)n * ch * bps, f) != (size_t)n * ch * bps) { snprintf(g_err, sizeof g_err, "写 WAV 失败"); rc = -8; break; }
    }

    fclose(f);
    if (op) (*env)->ReleaseStringUTFChars(env, outPath, op);
    free(acc); free(tmp); free(ob);
    if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
    return rc;
}

JNIEXPORT jstring JNICALL JNI_FN(lastError)(JNIEnv *env, jclass cl) {
    (void)cl;
    return (*env)->NewStringUTF(env, g_err);
}

/* ------------------------------------------------- 元数据读取（CYL 专属） */

static const uint8_t *meta_find(CylReader *r, uint16_t want, uint32_t *len) {
    uint32_t n = cyl_meta_count(r);
    for (uint32_t i = 0; i < n; i++) {
        uint16_t t = 0; const uint8_t *d = NULL; uint32_t l = 0;
        if (cyl_meta(r, i, &t, &d, &l)) continue;
        if (t == want) { *len = l; return d; }
    }
    *len = 0; return NULL;
}

JNIEXPORT jstring JNICALL JNI_FN(nativeMetaSummary)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *p = (*env)->GetStringUTFChars(env, path, NULL);
    CylReader *r = cyl_open(p, g_err, sizeof g_err);
    if (!r) { (*env)->ReleaseStringUTFChars(env, path, p); return (*env)->NewStringUTF(env, ""); }
    int n_tags = 0, n_eq = 0, n_pic = 0, has_mix = 0, has_shape = 0;
    long lyr = 0;
    uint32_t n = cyl_meta_count(r);
    for (uint32_t i = 0; i < n; i++) {
        uint16_t t = 0; const uint8_t *d = NULL; uint32_t l = 0;
        if (cyl_meta(r, i, &t, &d, &l)) continue;
        if (t == CYL_META_VORBIS_COMMENT && l >= 8) {
            uint32_t vlen = (uint32_t)d[0] | ((uint32_t)d[1] << 8) | ((uint32_t)d[2] << 16) | ((uint32_t)d[3] << 24);
            if (4 + vlen + 4 <= l) n_tags = (int)((uint32_t)d[4 + vlen] | ((uint32_t)d[4 + vlen + 1] << 8) |
                                                  ((uint32_t)d[4 + vlen + 2] << 16) | ((uint32_t)d[4 + vlen + 3] << 24));
        } else if (t == CYL_META_EQ) n_eq = (int)(l / 20);
        else if (t == CYL_META_PICTURE) n_pic++;
        else if (t == CYL_META_MIXMATRIX) has_mix = 1;
        else if (t == CYL_META_SHAPING) has_shape = 1;
        else if (t == CYL_META_LYRICS && l >= 4)
            lyr = (long)((uint32_t)d[0] | ((uint32_t)d[1] << 8) | ((uint32_t)d[2] << 16) | ((uint32_t)d[3] << 24));
    }
    char buf[256];
    snprintf(buf, sizeof buf, "标签 %d · 歌词 %ld B · EQ %d 段 · 封面 %d%s%s",
             n_tags, lyr, n_eq, n_pic, has_mix ? " · 混音矩阵" : "", has_shape ? " · 整形" : "");
    cyl_close(r);
    (*env)->ReleaseStringUTFChars(env, path, p);
    return (*env)->NewStringUTF(env, buf);
}

JNIEXPORT jobjectArray JNICALL JNI_FN(nativeMetaTags)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *p = (*env)->GetStringUTFChars(env, path, NULL);
    CylReader *r = cyl_open(p, g_err, sizeof g_err);
    if (!r) { (*env)->ReleaseStringUTFChars(env, path, p); return NULL; }
    uint32_t len = 0;
    const uint8_t *d = meta_find(r, CYL_META_VORBIS_COMMENT, &len);
    if (!d || len < 8) { cyl_close(r); (*env)->ReleaseStringUTFChars(env, path, p); return NULL; }
    uint32_t vlen = (uint32_t)d[0] | ((uint32_t)d[1] << 8) | ((uint32_t)d[2] << 16) | ((uint32_t)d[3] << 24);
    if (4 + vlen + 4 > len) { cyl_close(r); (*env)->ReleaseStringUTFChars(env, path, p); return NULL; }
    uint32_t at = 4 + vlen;
    uint32_t cnt = (uint32_t)d[at] | ((uint32_t)d[at + 1] << 8) | ((uint32_t)d[at + 2] << 16) | ((uint32_t)d[at + 3] << 24);
    at += 4;
    if (cnt > 64) cnt = 64;

    jclass scls = (*env)->FindClass(env, "java/lang/String");
    jobjectArray arr = (*env)->NewObjectArray(env, (jsize)cnt, scls, NULL);
    for (uint32_t i = 0; i < cnt && at + 4 <= len; i++) {
        uint32_t clen = (uint32_t)d[at] | ((uint32_t)d[at + 1] << 8) | ((uint32_t)d[at + 2] << 16) | ((uint32_t)d[at + 3] << 24);
        at += 4;
        if (at + clen > len) break;
        char *tmp = (char *)malloc(clen + 1);
        if (!tmp) break;
        memcpy(tmp, d + at, clen); tmp[clen] = 0;
        jstring s = (*env)->NewStringUTF(env, tmp);
        (*env)->SetObjectArrayElement(env, arr, (jsize)i, s);
        (*env)->DeleteLocalRef(env, s);
        free(tmp);
        at += clen;
    }
    cyl_close(r);
    (*env)->ReleaseStringUTFChars(env, path, p);
    return arr;
}

JNIEXPORT jstring JNICALL JNI_FN(nativeMetaLyrics)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *p = (*env)->GetStringUTFChars(env, path, NULL);
    CylReader *r = cyl_open(p, g_err, sizeof g_err);
    if (!r) { (*env)->ReleaseStringUTFChars(env, path, p); return NULL; }
    uint32_t len = 0;
    const uint8_t *d = meta_find(r, CYL_META_LYRICS, &len);
    jstring out = NULL;
    /* 歌词 payload 是 [u32 字节数][UTF-8 文本] */
    if (d && len > 4) {
        uint32_t tl = (uint32_t)d[0] | ((uint32_t)d[1] << 8) | ((uint32_t)d[2] << 16) | ((uint32_t)d[3] << 24);
        if (tl > 0 && tl <= len - 4 && tl < (1u << 20)) {
            char *tmp = (char *)malloc(tl + 1);
            if (tmp) { memcpy(tmp, d + 4, tl); tmp[tl] = 0; out = (*env)->NewStringUTF(env, tmp); free(tmp); }
        }
    }
    cyl_close(r);
    (*env)->ReleaseStringUTFChars(env, path, p);
    return out;
}
