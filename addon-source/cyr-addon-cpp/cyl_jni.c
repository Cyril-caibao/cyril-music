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
#include "cyl/cyl_dsp.h"

#define JNI_FN(name) Java_com_cyril_codec_CylCodec_##name

static char g_err[512];
/* 0 = 自动（按核数，最多 4）；1 = 单线程（导出校验失败时保底重编） */
static int g_threads_override = 0;
static int write_wav_header(FILE *f, int rate, int ch, int bits, uint64_t frames);

/* ------------------------------------------------------------ 文件流式轨源 */

typedef struct {
    FILE *f;
    long data_off;       /* PCM 在 WAV 中的偏移 */
    uint16_t channels;   /* 源声道：1~8 */
    uint16_t bits;       /* 源 WAV 位深：8 / 16 / 24 / 32 */
    uint16_t bps;        /* 每采样字节数 */
    uint16_t out_ch;     /* 输出容器声道数：1~8 */
    int shift;           /* 容器位深 - 源位深（>0 左移对齐，<0 右移） */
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

/* 打开 PCM WAV（8/16/24/32 bit，1~8 声道，含 WAVE_FORMAT_EXTENSIBLE），定位 data 块。 */
static int wav_open(const char *path, FileSrc *c, char *err, int errsz) {
    memset(c, 0, sizeof(*c));
    FILE *f = fopen(path, "rb");
    if (!f) { snprintf(err, errsz, "打不开临时 WAV"); return -1; }

    uint8_t riff[12];
    if (fread(riff, 1, 12, f) != 12 || memcmp(riff, "RIFF", 4) != 0 || memcmp(riff + 8, "WAVE", 4) != 0) {
        fclose(f); snprintf(err, errsz, "不是 WAV 文件"); return -2;
    }

    uint16_t ch = 0, bits = 0, fmt_tag = 0;
    long data_off = -1;
    uint32_t data_len = 0;

    for (;;) {
        uint8_t tag[4], szb[4];
        if (fread(tag, 1, 4, f) != 4) break;
        if (fread(szb, 1, 4, f) != 4) break;
        uint32_t sz = rd_u32(szb);
        if (memcmp(tag, "fmt ", 4) == 0) {
            uint8_t fmt[40];
            uint32_t want = sz < sizeof(fmt) ? sz : (uint32_t)sizeof(fmt);
            if (fread(fmt, 1, want, f) == want && want >= 16) {
                fmt_tag = rd_u16(fmt);
                ch = rd_u16(fmt + 2);
                bits = rd_u16(fmt + 14);
                if (fmt_tag == 0xFFFE && want >= 40) {
                    uint16_t sub = rd_u16(fmt + 24);
                    if (sub == 1) fmt_tag = 1;
                    /* wValidBitsPerSample（fmt+18）只在容器宽度大于有效位深时用，
                       这里保留容器宽度，避免 PCM 左对齐造成的错位。 */
                }
            }
            if (sz > want) fseek(f, (long)(sz - want), SEEK_CUR);
        } else if (memcmp(tag, "data", 4) == 0) {
            data_off = ftell(f);
            data_len = sz;
            if (sz == 0xFFFFFFFFu) {
                fseek(f, 0, SEEK_END);
                long e = ftell(f);
                if (e > data_off) data_len = (uint32_t)(e - data_off);
                fseek(f, (long)data_off, SEEK_SET);
            } else {
                fseek(f, (long)sz, SEEK_CUR);
            }
            break;
        } else {
            fseek(f, (long)sz, SEEK_CUR);
        }
        if (sz & 1) fseek(f, 1, SEEK_CUR);
    }

    if (data_off < 0 || ch < 1 || ch > CYL_MAX_CH) { fclose(f); snprintf(err, errsz, "WAV 声道非法（仅支持 1~8 声道）"); return -3; }
    if (fmt_tag != 1) { fclose(f); snprintf(err, errsz, "临时 WAV 必须是 PCM（不支持浮点/压缩）"); return -4; }
    if (bits != 8 && bits != 16 && bits != 24 && bits != 32) {
        fclose(f); snprintf(err, errsz, "临时 WAV 位深只支持 8/16/24/32 bit（当前 %u）", (unsigned)bits); return -4;
    }
    uint16_t bps = (uint16_t)(bits / 8);
    uint64_t frames;
    if (data_len > 0) {
        frames = (uint64_t)data_len / (uint32_t)(ch * bps);
    } else {
        fseek(f, 0, SEEK_END);
        long end = ftell(f);
        frames = end > data_off ? (uint64_t)(end - data_off) / (uint32_t)(ch * bps) : 0;
    }

    c->f = f; c->data_off = data_off; c->channels = ch; c->bits = bits; c->bps = bps; c->frames = frames;
    return 0;
}

static int32_t wav_sample_at(const uint8_t *p, int bits) {
    if (bits == 8) return (int32_t)p[0] - 128;
    if (bits == 16) return (int32_t)(int16_t)((uint16_t)p[0] | ((uint16_t)p[1] << 8));
    if (bits == 24) {
        uint32_t u = (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16);
        if (u & 0x800000u) u |= 0xFF000000u;
        return (int32_t)u;
    }
    uint32_t u = (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
    return (int32_t)u;
}

/* 读本地局部起点 local_start 起 n 帧，写成交错 int32（最多 8 声道，8/16/24/32 bit WAV）。
 * 单声道源在 >=2 声道容器中复制到 L/R，其余声道补零；立体声源在 >2 声道容器中
 * L/R 照抄、其余声道补零；多声道源按 1:1 拷贝；位深不同时按 shift 对齐到容器位深。 */
static int file_src_read(void *ctx, uint64_t local_start, int n, int32_t *dst) {
    FileSrc *c = (FileSrc *)ctx;
    int in_ch = c->channels;
    int out_ch = c->out_ch ? c->out_ch : in_ch;
    if (out_ch < 1 || out_ch > CYL_MAX_CH || in_ch < 1 || in_ch > CYL_MAX_CH) return -1;
    if (c->bps < 1 || c->bps > 4) return -1;
    if (fseek(c->f, c->data_off + (long)local_start * in_ch * c->bps, SEEK_SET) != 0) return -1;
    uint8_t buf[16384];
    int cap = (int)(sizeof(buf) / (size_t)(in_ch * c->bps));
    if (cap < 1) cap = 1;
    int done = 0;
    while (done < n) {
        int want = n - done < cap ? n - done : cap;
        size_t need = (size_t)want * in_ch * c->bps;
        if (fread(buf, 1, need, c->f) != need) return -1;
        for (int i = 0; i < want; i++) {
            int32_t s[8];
            const uint8_t *p = buf + (size_t)i * in_ch * c->bps;
            for (int k = 0; k < in_ch; k++) {
                int32_t v = wav_sample_at(p + (size_t)k * c->bps, c->bits);
                if (c->shift > 0) v = (int32_t)((uint32_t)v << c->shift);
                else if (c->shift < 0) v = (int32_t)((int64_t)v >> (-c->shift));
                s[k] = v;
            }
            int32_t *d = dst + (size_t)(done + i) * out_ch;
            if (out_ch == 1) {
                d[0] = s[0];
            } else if (in_ch == 1) {
                d[0] = s[0]; d[1] = s[0];
                for (int k = 2; k < out_ch; k++) d[k] = 0;
            } else {
                for (int k = 0; k < out_ch; k++) d[k] = k < in_ch ? s[k] : 0;
            }
        }
        done += want;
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
    if (n <= 0 || n > 512) return 0;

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

static uint8_t *copy_byte_array(JNIEnv *env, jbyteArray arr, uint32_t *len) {
    *len = 0;
    if (!arr) return NULL;
    jsize n = (*env)->GetArrayLength(env, arr);
    if (n <= 0) return NULL;
    uint8_t *b = (uint8_t *)malloc((size_t)n);
    if (!b) return NULL;
    (*env)->GetByteArrayRegion(env, arr, 0, n, (jbyte *)b);
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionClear(env);
        free(b);
        return NULL;
    }
    *len = (uint32_t)n;
    return b;
}

static jint encode_impl(JNIEnv *env, jstring outPath,
        jobjectArray wavPaths, jobjectArray names,
        jlongArray starts, jlongArray lens,
        jint sampleRate, jint bitDepth, jint blockSize, jint profile,
        jobjectArray tagKeys, jobjectArray tagVals, jstring lyrics, jfloatArray mixGains,
        jbyteArray pictureArr, jbyteArray cuesheetArr, jbyteArray applicationArr,
        jintArray eqArr, jshortArray shapingArr, jint shapingShift, jint paddingBytes) {
    g_err[0] = 0;
    if (!outPath || !wavPaths) { snprintf(g_err, sizeof g_err, "参数为空"); return -1; }
    int nstem = (*env)->GetArrayLength(env, wavPaths);
    if (nstem <= 0 || nstem > CYL_MAX_STEMS) { snprintf(g_err, sizeof g_err, "轨数非法"); return -2; }
    if (bitDepth != 0 && (bitDepth < 4 || bitDepth > 32)) { snprintf(g_err, sizeof g_err, "位深非法（4~32 bit）"); return -2; }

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
        if ((int)ctx[i].channels > channels) channels = (int)ctx[i].channels;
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

    /* 有效位深 = max(指定值, 各轨 WAV 实际位深)；低位深源左移对齐，保证无损。
       好处：24bit CYL 重封装时即使旧界面仍传 16 也不会降位深。 */
    int max_src_bits = 0;
    for (int i = 0; i < nstem; i++) if ((int)ctx[i].bits > max_src_bits) max_src_bits = (int)ctx[i].bits;
    int eff_bd = bitDepth > 0 ? (int)bitDepth : 0;
    if (max_src_bits > eff_bd) eff_bd = max_src_bits;
    if (eff_bd < 4 || eff_bd > 32) { snprintf(g_err, sizeof g_err, "无法确定有效位深"); rc = -4; goto done; }
    for (int i = 0; i < nstem; i++) {
        ctx[i].out_ch = (uint16_t)channels;
        ctx[i].shift = eff_bd - (int)ctx[i].bits;
    }

    int32_t *mixmat = (int32_t *)malloc(sizeof(int32_t) * (size_t)nstem * (size_t)channels);
    if (mixmat) {
        float *gm = NULL; jfloatArray ga = NULL;
        int glen = 0;
        if (mixGains) { ga = mixGains; glen = (*env)->GetArrayLength(env, ga); gm = (*env)->GetFloatArrayElements(env, ga, NULL); }
        for (int i = 0; i < nstem * channels; i++) mixmat[i] = 32768;
        if (gm) {
            for (int c = 0; c < channels; c++) {
                for (int i = 0; i < nstem; i++) {
                    float v = (i < glen) ? gm[i] : 1.0f;
                    if (v < 0) v = 0; if (v > 4) v = 4;
                    int32_t q = (int32_t)(v * 32768.0f + 0.5f);
                    mixmat[c * nstem + i] = q;     /* 行 = 输出声道，列 = 轨 */
                }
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

    uint32_t picture_len = 0, cuesheet_len = 0, application_len = 0;
    uint8_t *picture = copy_byte_array(env, pictureArr, &picture_len);
    uint8_t *cuesheet = copy_byte_array(env, cuesheetArr, &cuesheet_len);
    uint8_t *application = copy_byte_array(env, applicationArr, &application_len);
    if (application && application_len < 4) {
        free(application); application = NULL; application_len = 0;
    }

    int32_t *eq = NULL; jsize eq_len = 0; jintArray eqRef = NULL;
    if (eqArr) {
        eqRef = eqArr;
        eq_len = (*env)->GetArrayLength(env, eqRef);
        if (eq_len > 0) eq = (*env)->GetIntArrayElements(env, eqRef, NULL);
    }
    int16_t *shaping = NULL; jsize shaping_len = 0; jshortArray shRef = NULL;
    if (shapingArr) {
        shRef = shapingArr;
        shaping_len = (*env)->GetArrayLength(env, shRef);
        if (shaping_len > 0) {
            jshort *tmp = (*env)->GetShortArrayElements(env, shRef, NULL);
            if (tmp) {
                shaping = (int16_t *)malloc(sizeof(int16_t) * (size_t)shaping_len);
                if (shaping) memcpy(shaping, tmp, sizeof(int16_t) * (size_t)shaping_len);
                (*env)->ReleaseShortArrayElements(env, shRef, tmp, JNI_ABORT);
            }
        }
    }
    uint8_t *padding = NULL; uint32_t padding_len = 0;
    int pad_bytes = paddingBytes < 0 ? 4096 : paddingBytes;
    if (pad_bytes > 0 && pad_bytes <= (64 << 20)) {
        padding = (uint8_t *)calloc(1, (size_t)pad_bytes);
        if (padding) padding_len = (uint32_t)pad_bytes;
    }

    CylEncParams p;
    memset(&p, 0, sizeof(p));
    p.sample_rate = (uint32_t)(sampleRate > 0 ? sampleRate : 48000);
    p.bit_depth = (uint8_t)eff_bd;
    p.channels = (uint8_t)channels;
    p.total_samples = frames;
    p.threads = g_threads_override;
    p.block_size = (uint32_t)(blockSize > 0 ? blockSize : 4096);
    p.profile = (uint8_t)((profile >= 0 && profile <= 8) ? profile : 6);
    p.tags = tags; p.tags_len = tags_len;
    p.lyrics = lyr; p.lyrics_len = lyr_len;
    p.picture = picture; p.picture_len = picture_len;
    p.cuesheet = cuesheet; p.cuesheet_len = cuesheet_len;
    p.application = application; p.application_len = application_len;
    p.padding = padding; p.padding_len = padding_len;
    p.eq = eq; p.eq_count = (uint32_t)(eq_len > 0 ? eq_len / 5 : 0);
    p.shaping = shaping; p.shaping_count = (uint32_t)shaping_len; p.shaping_shift = shapingShift;
    p.n_stems = (uint16_t)nstem;
    p.stems = sin;
    p.mix_rows = (uint16_t)channels; p.mix_cols = (uint16_t)nstem; p.mix = mixmat;
    p.src = src;

    const char *out = (*env)->GetStringUTFChars(env, outPath, NULL);
    CylStats st;
    memset(&st, 0, sizeof(st));
    int r = out ? cyl_encode(&p, out, &st, g_err, sizeof g_err) : -1;
    if (!out) snprintf(g_err, sizeof g_err, "输出路径为空");
    if (out) (*env)->ReleaseStringUTFChars(env, outPath, out);
    if (r) rc = -10;

    if (eq) (*env)->ReleaseIntArrayElements(env, eqRef, eq, JNI_ABORT);
    free(shaping);
    free(padding);
    free(picture);
    free(cuesheet);
    free(application);
    if (lyr) free(lyr);
    if (tags) free(tags);
    if (mixmat) free(mixmat);
    if (ltext) (*env)->ReleaseStringUTFChars(env, lyrics, ltext);

done:
    if (rc != 0 && ltext) {
        /* 上面的错误分支可能已释放，这里避免重复释放；正常路径在 done 前清零 */
    }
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

JNIEXPORT jint JNICALL JNI_FN(nativeEncode)(
        JNIEnv *env, jclass cl, jstring outPath,
        jobjectArray wavPaths, jobjectArray names,
        jlongArray starts, jlongArray lens,
        jint sampleRate, jint bitDepth, jint blockSize, jint profile,
        jobjectArray tagKeys, jobjectArray tagVals, jstring lyrics, jfloatArray mixGains) {
    (void)cl;
    return encode_impl(env, outPath, wavPaths, names, starts, lens,
            sampleRate, bitDepth, blockSize, profile, tagKeys, tagVals, lyrics, mixGains,
            NULL, NULL, NULL, NULL, NULL, 0, -1);
}

JNIEXPORT jint JNICALL JNI_FN(nativeEncodeEx)(
        JNIEnv *env, jclass cl, jstring outPath,
        jobjectArray wavPaths, jobjectArray names,
        jlongArray starts, jlongArray lens,
        jint sampleRate, jint bitDepth, jint blockSize, jint profile,
        jobjectArray tagKeys, jobjectArray tagVals, jstring lyrics, jfloatArray mixGains,
        jbyteArray picture, jbyteArray cuesheet, jbyteArray application,
        jintArray eq, jshortArray shaping, jint shapingShift, jint paddingBytes) {
    (void)cl;
    return encode_impl(env, outPath, wavPaths, names, starts, lens,
            sampleRate, bitDepth, blockSize, profile, tagKeys, tagVals, lyrics, mixGains,
            picture, cuesheet, application, eq, shaping, shapingShift, paddingBytes);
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


/* 把混好的 int32 采样按位深钳位并打包成 WAV 字节（小端）。
 * 支持 4~32 bit 容器位深：非整字节位深左对齐到 WAV 字节宽度；
 * 8 bit WAV 按规范写无符号（+128），16/24/32 bit 写有符号小端。 */
static void pack_samples(uint8_t *ob, const int32_t *acc, size_t count, uint32_t bits, int64_t lo, int64_t hi) {
    uint32_t bps = (bits + 7) / 8;
    uint32_t wav_bits = bps * 8;
    int shift = (int)wav_bits - (int)bits;
    for (size_t i = 0; i < count; i++) {
        int64_t v = acc[i];
        if (v < lo) v = lo; else if (v > hi) v = hi;
        if (shift > 0) v <<= shift;
        uint8_t *q = ob + i * bps;
        if (bps == 1) {
            q[0] = (uint8_t)(v + 128);
        } else {
            for (uint32_t b = 0; b < bps; b++) q[b] = (uint8_t)(((uint64_t)v >> (8 * b)) & 0xFF);
        }
    }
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
    uint32_t wav_bits = (uint32_t)(((info.bit_depth + 7) / 8) * 8);
    if (write_wav_header(f, (int)info.sample_rate, ch, (int)wav_bits, n_out)) {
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
            uint64_t got = 0;
            if (cyl_read_mix(r, (uint64_t)off + st, (uint64_t)n, gq, acc, &got, g_err, sizeof g_err) || (int)got != n) {
                snprintf(g_err, sizeof g_err, "混音读取失败"); rc = -7; break;
            }
        }
        pack_samples(ob, acc, (size_t)n * ch, info.bit_depth, lo, hi);
        if (fwrite(ob, bps, (size_t)n * ch, f) != (size_t)n * ch) { rc = -8; snprintf(g_err, sizeof g_err, "写 WAV 失败"); break; }
    }
    fclose(f);
    if (op) (*env)->ReleaseStringUTFChars(env, outPath, op);
    free(acc); free(tmp); free(ob);
    if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
    return rc;
}

/* 4.0.61：SEEKTABLE 直接寻址解码（CUE 分轨/区间播放用）。
   从 type=12 SEEKTABLE 选最后一个 sample<=off 的定位点 fseek 到其帧偏移，
   顺序解码丢弃 off 之前样本；输出恒为 16bit/2 声道 WAV（多声道自动折成立体声）。 */
JNIEXPORT jint JNICALL JNI_FN(nativeDecodeSeekToWav)(JNIEnv *env, jclass cl, jlong h,
                                                     jstring outPath, jfloatArray gains,
                                                     jlong off, jlong len) {
    (void)cl;
    g_err[0] = 0;
    CylReader *r = (CylReader *)(intptr_t)h;
    if (!r || !outPath) return -1;
    CylInfo info;
    if (cyl_info(r, &info) != 0) { snprintf(g_err, sizeof g_err, "读取容器信息失败"); return -2; }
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
    for (int i = 0; i < (int)info.n_stems && i < 64; i++) {
        float v = 1.0f;
        if (g && i < glen) v = g[i];
        if (v < 0) v = 0;
        if (v > 4) v = 4;
        gq[i] = (int32_t)(v * 32768.0f + 0.5f);
    }

    int ch = info.channels;
    int blk = (int)info.block_size;
    if (blk <= 0) blk = 4096;
    int32_t *acc = (int32_t *)calloc((size_t)blk * (size_t)ch, sizeof(int32_t));
    int16_t *ob = (int16_t *)malloc(sizeof(int16_t) * (size_t)blk * 2);
    if (!acc || !ob) {
        free(acc); free(ob);
        if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
        snprintf(g_err, sizeof g_err, "内存不足");
        return -4;
    }
    const char *op = (*env)->GetStringUTFChars(env, outPath, NULL);
    FILE *f = fopen(op, "wb");
    if (!f) {
        snprintf(g_err, sizeof g_err, "无法写入 WAV");
        if (op) (*env)->ReleaseStringUTFChars(env, outPath, op);
        free(acc); free(ob);
        if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
        return -5;
    }
    if (write_wav_header(f, (int)info.sample_rate, 2, 16, n_out)) {
        fclose(f); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op);
        free(acc); free(ob);
        if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
        snprintf(g_err, sizeof g_err, "写 WAV 头失败");
        return -6;
    }

    int rc = 0;
    int shift = (int)info.bit_depth - 16;
    for (uint64_t st = 0; st < n_out; st += (uint64_t)blk) {
        int n = (int)((n_out - st) < (uint64_t)blk ? (n_out - st) : (uint64_t)blk);
        memset(acc, 0, sizeof(int32_t) * (size_t)n * (size_t)ch);
        uint64_t got = 0;
        if (cyl_read_mix_seek(r, (uint64_t)off + st, (uint64_t)n, gq, acc, &got,
                              g_err, sizeof g_err) || (int)got != n) {
            rc = -7;
            if (!g_err[0]) snprintf(g_err, sizeof g_err, "SEEKTABLE 定位解码失败");
            break;
        }
        for (int i = 0; i < n; i++) {
            int64_t l, rr;
            if (ch == 1) {
                l = rr = acc[i];
            } else if (ch == 2) {
                l = acc[i * 2];
                rr = acc[i * 2 + 1];
            } else {
                int64_t extra = 0;
                for (int c = 2; c < ch; c++) extra += acc[i * ch + c];
                extra /= (ch - 2);
                l = (int64_t)acc[i * ch] + extra;
                rr = (int64_t)acc[i * ch + 1] + extra;
            }
            if (shift > 0) { l >>= shift; rr >>= shift; }
            else if (shift < 0) { l <<= (-shift); rr <<= (-shift); }
            if (l > 32767) l = 32767; else if (l < -32768) l = -32768;
            if (rr > 32767) rr = 32767; else if (rr < -32768) rr = -32768;
            ob[i * 2] = (int16_t)l;
            ob[i * 2 + 1] = (int16_t)rr;
        }
        if (fwrite(ob, sizeof(int16_t), (size_t)n * 2, f) != (size_t)n * 2) {
            rc = -8;
            snprintf(g_err, sizeof g_err, "写 WAV 失败");
            break;
        }
    }
    fclose(f);
    if (op) (*env)->ReleaseStringUTFChars(env, outPath, op);
    free(acc); free(ob);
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
    uint32_t wav_bits2 = (uint32_t)(((info.bit_depth + 7) / 8) * 8);
    if (write_wav_header(f, (int)info.sample_rate, ch, (int)wav_bits2, info.total_samples)) {
        fclose(f); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op); free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT);
        snprintf(g_err, sizeof g_err, "写 WAV 头失败"); return -6;
    }
    fflush(f);

    int64_t lo = -(1LL << (info.bit_depth - 1));
    int64_t hi = (1LL << (info.bit_depth - 1)) - 1;
    uint32_t bps = (uint32_t)((info.bit_depth + 7) / 8);
    uint8_t *ob = (uint8_t *)malloc((size_t)blk * ch * bps);
    if (!ob) { fclose(f); if (op) (*env)->ReleaseStringUTFChars(env, outPath, op); free(acc); free(tmp); if (g) (*env)->ReleaseFloatArrayElements(env, ga, g, JNI_ABORT); return -4; }

    int rc = 0;
    for (uint64_t st = 0; st < info.total_samples; st += (uint64_t)blk) {
        int n = (int)((info.total_samples - st) < (uint64_t)blk ? (info.total_samples - st) : (uint64_t)blk);
        if (stem_idx >= 0) {
            uint64_t got = 0;
            if (cyl_read_stem(r, (uint16_t)stem_idx, st, (uint64_t)n, tmp, &got, g_err, sizeof g_err) || (int)got != n) {
                snprintf(g_err, sizeof g_err, "读第 %d 轨失败", (int)stem_idx); rc = -7; break;
            }
            int32_t gv = gq[stem_idx];
            for (int i = 0; i < n * ch; i++) {
                int64_t v = ((int64_t)tmp[i] * gv) >> 15;
                if (v < lo) v = lo; else if (v > hi) v = hi;
                acc[i] = (int32_t)v;
            }
        } else {
            /* 一次遍历帧解出所有轨并在 native 侧直接混音：每帧只解一次，不再逐轨重复解码 */
            uint64_t got = 0;
            if (cyl_read_mix(r, st, (uint64_t)n, gq, acc, &got, g_err, sizeof g_err) || (int)got != n) {
                snprintf(g_err, sizeof g_err, "混音解码失败"); rc = -7; break;
            }
        }
        pack_samples(ob, acc, (size_t)n * ch, info.bit_depth, lo, hi);
        if (fwrite(ob, bps, (size_t)n * ch, f) != (size_t)n * ch) { snprintf(g_err, sizeof g_err, "写 WAV 失败"); rc = -8; break; }
        fflush(f);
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
    int has_cue = 0, has_app = 0, has_seek = 0;
    long lyr = 0, pad = 0;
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
        else if (t == CYL_META_CUESHEET) has_cue = 1;
        else if (t == CYL_META_APPLICATION) has_app = 1;
        else if (t == CYL_META_SEEKTABLE) has_seek = 1;
        else if (t == CYL_META_PADDING) pad += (long)l;
        else if (t == CYL_META_LYRICS && l >= 4)
            lyr = (long)((uint32_t)d[0] | ((uint32_t)d[1] << 8) | ((uint32_t)d[2] << 16) | ((uint32_t)d[3] << 24));
    }
    char buf[384];
    snprintf(buf, sizeof buf, "标签 %d · 歌词 %ld B · EQ %d 段 · 封面 %d · 提示表 %s · CUE %s · APP %s · 填充 %ld B%s%s",
             n_tags, lyr, n_eq, n_pic, has_seek ? "有" : "无", has_cue ? "有" : "无",
             has_app ? "有" : "无", pad, has_mix ? " · 混音矩阵" : "", has_shape ? " · 整形" : "");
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
    if (cnt > 512) cnt = 512;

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

static CylReader *open_path_jni(JNIEnv *env, jstring path, const char **held) {
    *held = NULL;
    if (!path) return NULL;
    *held = (*env)->GetStringUTFChars(env, path, NULL);
    if (!*held) return NULL;
    return cyl_open(*held, g_err, sizeof g_err);
}

static void close_path_jni(JNIEnv *env, jstring path, CylReader *r, const char *held) {
    if (r) cyl_close(r);
    if (held) (*env)->ReleaseStringUTFChars(env, path, held);
}

static jbyteArray meta_type_bytes(JNIEnv *env, CylReader *r, uint16_t want) {
    uint32_t len = 0;
    const uint8_t *d = meta_find(r, want, &len);
    if (!d || len == 0 || len > (1u << 29)) return NULL;
    jbyteArray arr = (*env)->NewByteArray(env, (jsize)len);
    if (!arr) return NULL;
    (*env)->SetByteArrayRegion(env, arr, 0, (jsize)len, (const jbyte *)d);
    return arr;
}

JNIEXPORT jint JNICALL JNI_FN(nativeMetaBlockCount)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *held = NULL;
    CylReader *r = open_path_jni(env, path, &held);
    if (!r) { close_path_jni(env, path, r, held); return -1; }
    jint n = (jint)cyl_meta_count(r);
    close_path_jni(env, path, r, held);
    return n;
}

JNIEXPORT jint JNICALL JNI_FN(nativeMetaBlockType)(JNIEnv *env, jclass cl, jstring path, jint idx) {
    (void)cl;
    if (idx < 0) return -1;
    const char *held = NULL;
    CylReader *r = open_path_jni(env, path, &held);
    if (!r) { close_path_jni(env, path, r, held); return -1; }
    uint16_t t = 0; const uint8_t *d = NULL; uint32_t l = 0;
    int rc = cyl_meta(r, (uint32_t)idx, &t, &d, &l);
    close_path_jni(env, path, r, held);
    return rc == 0 ? (jint)t : -1;
}

JNIEXPORT jbyteArray JNICALL JNI_FN(nativeMetaBlockData)(JNIEnv *env, jclass cl, jstring path, jint idx) {
    (void)cl;
    if (idx < 0) return NULL;
    const char *held = NULL;
    CylReader *r = open_path_jni(env, path, &held);
    if (!r) { close_path_jni(env, path, r, held); return NULL; }
    uint16_t t = 0; const uint8_t *d = NULL; uint32_t l = 0;
    jbyteArray arr = NULL;
    if (cyl_meta(r, (uint32_t)idx, &t, &d, &l) == 0 && l > 0 && l <= (1u << 29)) {
        arr = (*env)->NewByteArray(env, (jsize)l);
        if (arr) (*env)->SetByteArrayRegion(env, arr, 0, (jsize)l, (const jbyte *)d);
    }
    close_path_jni(env, path, r, held);
    return arr;
}

JNIEXPORT jbyteArray JNICALL JNI_FN(nativeMetaPicture)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *held = NULL;
    CylReader *r = open_path_jni(env, path, &held);
    jbyteArray arr = r ? meta_type_bytes(env, r, CYL_META_PICTURE) : NULL;
    close_path_jni(env, path, r, held);
    return arr;
}

JNIEXPORT jbyteArray JNICALL JNI_FN(nativeMetaCuesheet)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *held = NULL;
    CylReader *r = open_path_jni(env, path, &held);
    jbyteArray arr = r ? meta_type_bytes(env, r, CYL_META_CUESHEET) : NULL;
    close_path_jni(env, path, r, held);
    return arr;
}

JNIEXPORT jbyteArray JNICALL JNI_FN(nativeMetaApplication)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *held = NULL;
    CylReader *r = open_path_jni(env, path, &held);
    jbyteArray arr = r ? meta_type_bytes(env, r, CYL_META_APPLICATION) : NULL;
    close_path_jni(env, path, r, held);
    return arr;
}

JNIEXPORT jint JNICALL JNI_FN(nativeMetaPadding)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *held = NULL;
    CylReader *r = open_path_jni(env, path, &held);
    if (!r) { close_path_jni(env, path, r, held); return -1; }
    uint32_t len = 0;
    const uint8_t *d = meta_find(r, CYL_META_PADDING, &len);
    close_path_jni(env, path, r, held);
    return d ? (jint)len : -1;
}

/* 返回 FLAC SEEKTABLE 语义的定位点：每 3 个 long 一组 = {sample, offset, frames} */
JNIEXPORT jlongArray JNICALL JNI_FN(nativeMetaSeekPoints)(JNIEnv *env, jclass cl, jstring path) {
    (void)cl;
    const char *held = NULL;
    CylReader *r = open_path_jni(env, path, &held);
    if (!r) { close_path_jni(env, path, r, held); return NULL; }
    int cnt = cyl_seek_count(r);
    jlongArray arr = (*env)->NewLongArray(env, (jsize)(cnt > 0 ? cnt * 3 : 0));
    if (arr && cnt > 0) {
        jlong *v = (jlong *)malloc(sizeof(jlong) * (size_t)cnt * 3);
        if (v) {
            for (int i = 0; i < cnt; i++) {
                uint64_t samp = 0, off = 0; uint32_t frames = 0;
                if (cyl_seek_get(r, (uint32_t)i, &samp, &off, &frames) != 0) {
                    samp = 0; off = 0; frames = 0;
                }
                v[i * 3] = (jlong)samp;
                v[i * 3 + 1] = (jlong)off;
                v[i * 3 + 2] = (jlong)frames;
            }
            (*env)->SetLongArrayRegion(env, arr, 0, (jsize)(cnt * 3), v);
            free(v);
        }
    }
    close_path_jni(env, path, r, held);
    return arr;
}


/* ------------------------------------------------- 流式 DSP（CyrDspNative） */

JNIEXPORT jlong JNICALL Java_com_cyril_app_CyrDspNative_nativeCreate(
        JNIEnv *env, jclass cl, jint rate, jfloat mix, jint spatial, jint width, jfloatArray bandParams) {
    (void)cl;
    jsize n = bandParams ? (*env)->GetArrayLength(env, bandParams) : 0;
    float *p = NULL;
    if (n > 0) p = (*env)->GetFloatArrayElements(env, bandParams, NULL);
    int nb = (int)(n / 6);
    CylDsp *d = cyl_dsp_create((int)rate, (float)mix, (int)spatial, (int)width, p, nb);
    if (p) (*env)->ReleaseFloatArrayElements(env, bandParams, p, JNI_ABORT);
    return (jlong)(intptr_t)d;
}

JNIEXPORT jint JNICALL Java_com_cyril_app_CyrDspNative_nativeSetParams(
        JNIEnv *env, jclass cl, jlong h, jfloat mix, jint spatial, jint width, jfloatArray bandParams) {
    (void)cl;
    CylDsp *d = (CylDsp *)(intptr_t)h;
    if (!d) return -1;
    jsize n = bandParams ? (*env)->GetArrayLength(env, bandParams) : 0;
    float *p = NULL;
    if (n > 0) p = (*env)->GetFloatArrayElements(env, bandParams, NULL);
    int nb = (int)(n / 6);
    int rc = cyl_dsp_set_params(d, (float)mix, (int)spatial, (int)width, p, nb);
    if (p) (*env)->ReleaseFloatArrayElements(env, bandParams, p, JNI_ABORT);
    return rc;
}

JNIEXPORT void JNICALL Java_com_cyril_app_CyrDspNative_nativeProcess(
        JNIEnv *env, jclass cl, jlong h, jbyteArray pcm, jint offset, jint byteLen) {
    (void)cl;
    CylDsp *d = (CylDsp *)(intptr_t)h;
    if (!d || !pcm) return;
    if (offset < 0) offset = 0;
    jsize len = (*env)->GetArrayLength(env, pcm);
    if (offset >= len) return;
    if (byteLen > len - offset) byteLen = len - offset;
    if (byteLen < 4) return;
    jbyte *b = (*env)->GetByteArrayElements(env, pcm, NULL);
    if (!b) return;
    cyl_dsp_process(d, (uint8_t *)(b + offset), (size_t)(byteLen / 4));
    (*env)->ReleaseByteArrayElements(env, pcm, b, 0);
}

JNIEXPORT void JNICALL Java_com_cyril_app_CyrDspNative_nativeDestroy(
        JNIEnv *env, jclass cl, jlong h) {
    (void)env; (void)cl;
    cyl_dsp_destroy((CylDsp *)(intptr_t)h);
}
