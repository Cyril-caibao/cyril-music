#ifndef CYL_H
#define CYL_H

#include <stdint.h>
#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

/* ------------------------------------------------------------------ 容器 */

#define CYL_MAGIC "CYL1"
#define CYL_VERSION 1
#define CYL_HEADER_BYTES 64

/* 流级标志 */
#define CYL_F_MULTISTEM 0x0001u
#define CYL_F_EQ        0x0002u
#define CYL_F_LYRICS    0x0004u
#define CYL_F_TAGS      0x0008u
#define CYL_F_PICTURE   0x0010u
#define CYL_F_FLOAT     0x0020u
#define CYL_F_CUESHEET  0x0040u
#define CYL_F_SEEKTABLE 0x0080u
#define CYL_F_PADDING   0x0100u
#define CYL_F_APPLICATION 0x0200u

/* 元数据 TLV 类型（与 FLAC 语义对齐） */
#define CYL_META_STREAMINFO    0x0001u
#define CYL_META_BITDEPTH      0x0002u
#define CYL_META_EQ            0x0003u
#define CYL_META_SHAPING       0x0004u
#define CYL_META_STEMS         0x0005u
#define CYL_META_MIXMATRIX     0x0006u
#define CYL_META_LOUDNESS      0x0007u
#define CYL_META_VORBIS_COMMENT 0x0008u
#define CYL_META_LYRICS        0x0009u
#define CYL_META_PICTURE       0x000Au
#define CYL_META_CUESHEET      0x000Bu
#define CYL_META_SEEKTABLE     0x000Cu
#define CYL_META_PADDING       0x000Du
#define CYL_META_APPLICATION   0x000Eu

#define CYL_MAX_STEMS 16
#define CYL_MAX_CH 8

typedef struct {
    uint32_t sample_rate;
    uint8_t  bit_depth;
    uint8_t  channels;      /* 每条 stem 的声道数 */
    uint16_t n_stems;
    uint64_t total_samples; /* 每声道采样数 */
    uint32_t block_size;
    uint8_t  profile;
    uint16_t flags;
} CylInfo;

/* 编码输入的一条轨 */
typedef struct {
    const char *name;
    const int32_t *pcm;     /* 交错，channels*total_samples 个采样（有效位深内的整数值） */
    uint8_t channels;
    uint64_t start;        /* 时间线起始采样（0 = 从 0 开始） */
    uint64_t length;       /* 有效采样数；0 = 全长（由 pcm/src 决定） */
} CylStemIn;

/* 流式轨源：编码时按块回调，避免在内存里铺满整条 PCM */
typedef struct {
    void *ctx;
    /* 读 start 起 n 帧，写成交错 int32（channels*n）；成功返回 0 */
    int (*read)(void *ctx, uint64_t start, int n, int32_t *dst);
} CylStemSource;

typedef struct {
    uint32_t sample_rate;
    uint8_t  bit_depth;     /* 4..32（WAV 常见 8 / 16 / 24 / 32） */
    uint8_t  channels;
    uint64_t total_samples;
    uint32_t block_size;    /* 0 = 4096；支持 16..65535 */
    uint8_t  profile;       /* 0..8；默认 6 */

    const uint8_t *tags; uint32_t tags_len;        /* Vorbis Comment 原始 payload */
    const uint8_t *lyrics; uint32_t lyrics_len;    /* LRC 文本或 SYLT 语义字节串 */
    const uint8_t *picture; uint32_t picture_len;  /* FLAC PICTURE 块同构 */
    const uint8_t *cuesheet; uint32_t cuesheet_len;
    const uint8_t *padding; uint32_t padding_len;
    const uint8_t *application; uint32_t application_len; /* FLAC APPLICATION 块：前 4 字节为 app id */

    /* 播放 EQ：每段 5 个 int32 = type, freq(Q16 整数 Hz), gain(dB * 100), Q(*100), reserved */
    const int32_t *eq; uint32_t eq_count;
    /* 可逆整形：整数单尖 FIR 系数（Q(shift)），v1 只存不用 */
    const int16_t *shaping; uint32_t shaping_count; int32_t shaping_shift;

    uint16_t n_stems;
    const CylStemIn *stems;

    /* 混音矩阵：n_out x n_in，Q15 */
    uint16_t mix_rows, mix_cols;
    const int32_t *mix;

    /* 可选：非空时按块回调取 PCM（此时 stems[].pcm 可留空） */
    const CylStemSource *src;

    /* 并行编码线程数：0 = 自动（按 CPU 核数，最多 4），1 = 单线程 */
    int threads;
} CylEncParams;

typedef struct {
    uint64_t cyl_bytes;
    uint64_t pcm_bytes;
    uint32_t blocks;
    double   encode_seconds;
    uint32_t md5[4];
} CylStats;

/* 编码：成功返回 0；-100 = 用户取消 */
int cyl_encode(const CylEncParams *p, const char *out_path, CylStats *st, char *err, size_t errlen);

/* 编码进度（跨线程只读）：返回已编码帧数，*total 写总帧数 */
uint64_t cyl_encode_progress(uint64_t *total);
int      cyl_encode_is_running(void);
void     cyl_encode_request_cancel(void);
void     cyl_encode_clear_cancel(void);

/* --------------------------------------------------------------- 读取器 */

typedef struct CylReader CylReader;

CylReader *cyl_open(const char *path, char *err, size_t errlen);
int  cyl_info(CylReader *r, CylInfo *out);
uint32_t cyl_meta_count(CylReader *r);
int  cyl_meta(CylReader *r, uint32_t idx, uint16_t *type, const uint8_t **data, uint32_t *len);
/* 读整条 stem（或从 start 开始的 n 个采样，n=0 表示到结尾）。pcm 为 int32 交错。 */
int  cyl_read_stem(CylReader *r, uint16_t stem, uint64_t start, uint64_t n,
                   int32_t *pcm, uint64_t *got, char *err, size_t errlen);
/* 一次遍历帧、把所有轨按 Q15 增益混成一条 PCM（gains=NULL 表示全 1.0）。与逐轨读取后混合的结果逐位一致。 */
int  cyl_read_mix(CylReader *r, uint64_t start, uint64_t n, const int32_t *gains_q15,
                  int32_t *pcm, uint64_t *got, char *err, size_t errlen);
/* 4.0.61：按 CYL 的 FLAC 语义 SEEKTABLE 定位点直接 fseek 后顺序解码并混音；
   没有 SEEKTABLE 或定位点与帧表不一致时自动回退 cyl_read_mix。 */
int  cyl_read_mix_seek(CylReader *r, uint64_t start, uint64_t n, const int32_t *gains_q15,
                       int32_t *pcm, uint64_t *got, char *err, size_t errlen);
int  cyl_stem_name(CylReader *r, uint16_t stem, char *name, size_t namelen);
/* 读回每条轨在时间线上的起止采样：start 为偏移，length 为有效长度（0 = 整曲）。 */
int  cyl_stem_range(CylReader *r, uint16_t stem, uint64_t *start, uint64_t *length);

/* FLAC SEEKTABLE 语义的定位点枚举（sample 为每声道采样号，offset 相对 frame_off，frames 为该帧样本数） */
int cyl_seek_count(CylReader *r);
int cyl_seek_get(CylReader *r, uint32_t idx, uint64_t *sample, uint64_t *offset, uint32_t *frames);
int  cyl_verify(CylReader *r, char *err, size_t errlen);
/* 校验（逐帧解码重算 MD5）的进度：done / total，便于 UI 显示真实进度 */
uint64_t cyl_verify_progress(uint64_t *total);
void cyl_close(CylReader *r);

/* ------------------------------------------------------------------ WAV */

typedef struct {
    uint32_t sample_rate;
    uint16_t channels;
    uint16_t bit_depth;
    uint64_t frames;
    int32_t *pcm;   /* 交错 int32，长度 = frames*channels */
} CylWav;

int cyl_wav_read(const char *path, CylWav *w, char *err, size_t errlen);
int cyl_wav_write(const char *path, const CylWav *w, char *err, size_t errlen);
void cyl_wav_free(CylWav *w);

/* 从 FLAC 文件头解析元数据块（不解码音频）。回调返回 0 表示继续。 */
int cyl_flac_meta_scan(const char *path,
                       int (*cb)(void *ud, uint32_t type, const uint8_t *data, uint32_t len),
                       void *ud, char *err, size_t errlen);

#ifdef __cplusplus
}
#endif
#endif
