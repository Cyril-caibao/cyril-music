#include "cyl_internal.h"
#include <stdio.h>
#include <time.h>
#include <pthread.h>
#include <unistd.h>

#define HDR_BYTES 64
#define FRAME_OFF 36
#define SEEK_OFF 44

int cyl_frame_encode(int frame_no, int32_t **stems, int n, int nstems, int channels,
                     int bd, int profile, Buf *out);
int cyl_frame_decode(const uint8_t *p, size_t len, int32_t **stems, int nstems, int channels,
                     int bd, int *n_out);

/* ---------------------------------------------------------------- 元数据 */

static void meta_add(Buf *b, uint16_t type, const void *data, uint32_t len) {
    buf_u16le(b, type);
    buf_u32le(b, len);
    buf_put(b, data, len);
}

static void put_name(Buf *b, const char *s) {
    uint16_t n = (uint16_t)(s ? strlen(s) : 0);
    buf_u16le(b, n);
    if (n) buf_put(b, s, n);
}

/* --------------------------------------------------------------- 编码主流程 */


/* ---------------------------------------------------------------- 编码并行 */
/* 帧与帧之间完全独立（解码可从任意帧起跳），因此可以多线程编码、按序落盘。
   取 PCM 的读回调只在主线程调用，工作线程只做 framing，避免共享 FILE*。 */

static volatile uint64_t g_enc_done;
static volatile uint64_t g_enc_total;
static volatile int g_enc_active;
static volatile int g_enc_cancel;
static volatile uint64_t g_ver_done = 0, g_ver_total = 0;

uint64_t cyl_verify_progress(uint64_t *total) { if (total) *total = g_ver_total; return g_ver_done; }

uint64_t cyl_encode_progress(uint64_t *total) { if (total) *total = g_enc_total; return g_enc_done; }
int      cyl_encode_is_running(void) { return g_enc_active; }
void     cyl_encode_request_cancel(void) { g_enc_cancel = 1; }
void     cyl_encode_clear_cancel(void) { g_enc_cancel = 0; }

typedef struct {
    uint64_t b;
    int n;
    int32_t *pcm[CYL_MAX_STEMS];
    Buf out;
    int state;      /* 0 空闲 / 1 排队或执行 / 2 完成 */
    int rc;
} EncJob;

typedef struct {
    const CylEncParams *p;
    EncJob *jobs;
    int cap;
    int *q;
    int qh, qt, qn;
    int stop, fail, nth;
    pthread_t tid[4];
    pthread_mutex_t m;
    pthread_cond_t cv_job, cv_done;
} EncPool;

static void *enc_worker(void *arg) {
    EncPool *P = (EncPool *)arg;
    for (;;) {
        pthread_mutex_lock(&P->m);
        while (P->qn == 0 && !P->stop) pthread_cond_wait(&P->cv_job, &P->m);
        if (P->stop && P->qn == 0) { pthread_mutex_unlock(&P->m); break; }
        int idx = P->q[P->qh];
        P->qh = (P->qh + 1) % P->cap;
        P->qn--;
        pthread_mutex_unlock(&P->m);

        EncJob *j = &P->jobs[idx];
        j->out.n = 0;
        int rc = 0;
        if (!g_enc_cancel) {
            rc = cyl_frame_encode((int)j->b, j->pcm, j->n, P->p->n_stems, P->p->channels,
                                  P->p->bit_depth, P->p->profile, &j->out);
        } else {
            rc = -100;
        }
        __sync_fetch_and_add((uint64_t *)&g_enc_done, 1);

        pthread_mutex_lock(&P->m);
        j->rc = rc;
        j->state = 2;
        if (rc) P->fail = 1;
        pthread_cond_broadcast(&P->cv_done);
        pthread_mutex_unlock(&P->m);
    }
    return NULL;
}

static int enc_pool_init(EncPool *P, const CylEncParams *p, uint32_t block, int nth, char *err, size_t errlen) {
    memset(P, 0, sizeof(*P));
    P->p = p;
    P->nth = nth;
    P->cap = nth * 2;
    if (P->cap < 2) P->cap = 2;
    if (P->cap > 8) P->cap = 8;
    P->jobs = (EncJob *)calloc((size_t)P->cap, sizeof(EncJob));
    P->q = (int *)calloc((size_t)P->cap, sizeof(int));
    if (!P->jobs || !P->q) { snprintf(err, errlen, "内存不足"); free(P->jobs); free(P->q); return -1; }
    for (int i = 0; i < P->cap; i++) {
        for (int s = 0; s < p->n_stems; s++) {
            P->jobs[i].pcm[s] = (int32_t *)malloc(sizeof(int32_t) * (size_t)block * p->channels);
            if (!P->jobs[i].pcm[s]) { snprintf(err, errlen, "内存不足"); return -1; }
            memset(P->jobs[i].pcm[s], 0, sizeof(int32_t) * (size_t)block * p->channels);
        }
        buf_init(&P->jobs[i].out);
    }
    pthread_mutex_init(&P->m, NULL);
    pthread_cond_init(&P->cv_job, NULL);
    pthread_cond_init(&P->cv_done, NULL);
    for (int i = 0; i < nth; i++) {
        if (pthread_create(&P->tid[i], NULL, enc_worker, P)) {
            snprintf(err, errlen, "创建工作线程失败");
            P->nth = i;
            return -1;
        }
    }
    return 0;
}

static void enc_pool_free(EncPool *P) {
    if (P->jobs) {
        pthread_mutex_lock(&P->m);
        P->stop = 1;
        pthread_cond_broadcast(&P->cv_job);
        pthread_mutex_unlock(&P->m);
        for (int i = 0; i < P->nth; i++) pthread_join(P->tid[i], NULL);
        for (int i = 0; i < P->cap; i++) {
            for (int s = 0; s < CYL_MAX_STEMS; s++) free(P->jobs[i].pcm[s]);
            buf_free(&P->jobs[i].out);
        }
    }
    free(P->jobs);
    free(P->q);
    pthread_mutex_destroy(&P->m);
    pthread_cond_destroy(&P->cv_job);
    pthread_cond_destroy(&P->cv_done);
}

static void enc_submit(EncPool *P, int idx) {
    pthread_mutex_lock(&P->m);
    P->q[P->qt] = idx;
    P->qt = (P->qt + 1) % P->cap;
    P->qn++;
    P->jobs[idx].state = 1;
    pthread_cond_signal(&P->cv_job);
    pthread_mutex_unlock(&P->m);
}

static void enc_wait(EncPool *P, int idx) {
    pthread_mutex_lock(&P->m);
    while (P->jobs[idx].state != 2) pthread_cond_wait(&P->cv_done, &P->m);
    pthread_mutex_unlock(&P->m);
}

int cyl_encode(const CylEncParams *p, const char *path, CylStats *st, char *err, size_t errlen) {
    if (!p || !path) return -1;
    if (p->channels != 1 && p->channels != 2) { snprintf(err, errlen, "只支持 1/2 声道"); return -1; }
    if (p->n_stems < 1 || p->n_stems > CYL_MAX_STEMS) { snprintf(err, errlen, "轨数不合法"); return -1; }
    uint32_t block = p->block_size ? p->block_size : 4096;
    if (block < 256) block = 256;
    if (block > 32768) block = 32768;

    /* 时间线总长 = 各轨 (start + length) 的最大者；短轨在区间外补静音 */
    uint64_t total = p->total_samples;
    for (int i = 0; i < p->n_stems; i++) {
        uint64_t ln = p->stems[i].length ? p->stems[i].length : total;
        uint64_t end = p->stems[i].start + ln;
        if (end > total) total = end;
    }

    uint16_t flags = 0;
    if (p->n_stems > 1) flags |= CYL_F_MULTISTEM;
    if (p->eq && p->eq_count) flags |= CYL_F_EQ;
    if (p->lyrics && p->lyrics_len) flags |= CYL_F_LYRICS;
    if (p->tags && p->tags_len) flags |= CYL_F_TAGS;
    if (p->picture && p->picture_len) flags |= CYL_F_PICTURE;

    /* 元数据段 */
    Buf meta; buf_init(&meta);
    {
        uint8_t si[24];
        put_u32(si, block);
        put_u32(si + 4, block);
        put_u64(si + 8, total * p->channels * (uint64_t)p->n_stems * 4);
        put_u32(si + 16, 0x01000000u);        /* 编码器版本 1.0.0 */
        put_u32(si + 20, 0);
        meta_add(&meta, CYL_META_STREAMINFO, si, sizeof(si));

        uint8_t bd[3] = { p->bit_depth, p->channels, 1 };
        meta_add(&meta, CYL_META_BITDEPTH, bd, 3);
    }
    {
        Buf sb; buf_init(&sb);
        buf_u16le(&sb, 1);            /* 轨表记录格式 1：带起止采样 */
        buf_u16le(&sb, p->n_stems);
        for (int i = 0; i < p->n_stems; i++) {
            buf_u16le(&sb, (uint16_t)i);
            buf_u8(&sb, p->stems[i].channels);
            buf_u8(&sb, 0);            /* role，留给上层填 */
            buf_u64le(&sb, p->stems[i].start);
            buf_u64le(&sb, p->stems[i].length);
            put_name(&sb, p->stems[i].name);
        }
        meta_add(&meta, CYL_META_STEMS, sb.p, (uint32_t)sb.n);
        buf_free(&sb);
    }
    if (p->mix && p->mix_rows && p->mix_cols) {
        Buf mb; buf_init(&mb);
        buf_u16le(&mb, p->mix_rows);
        buf_u16le(&mb, p->mix_cols);
        for (int i = 0; i < p->mix_rows * p->mix_cols; i++) buf_u32le(&mb, (uint32_t)p->mix[i]);
        meta_add(&meta, CYL_META_MIXMATRIX, mb.p, (uint32_t)mb.n);
        buf_free(&mb);
    }
    if (p->eq && p->eq_count) {
        Buf eb; buf_init(&eb);
        buf_u32le(&eb, p->eq_count);
        for (uint32_t i = 0; i < p->eq_count * 5; i++) buf_u32le(&eb, (uint32_t)p->eq[i]);
        meta_add(&meta, CYL_META_EQ, eb.p, (uint32_t)eb.n);
        buf_free(&eb);
    }
    if (p->shaping && p->shaping_count) {
        Buf sb2; buf_init(&sb2);
        buf_u32le(&sb2, p->shaping_shift);
        buf_u32le(&sb2, p->shaping_count);
        for (uint32_t i = 0; i < p->shaping_count; i++) buf_u16le(&sb2, (uint16_t)p->shaping[i]);
        meta_add(&meta, CYL_META_SHAPING, sb2.p, (uint32_t)sb2.n);
        buf_free(&sb2);
    }
    if (p->tags && p->tags_len) meta_add(&meta, CYL_META_VORBIS_COMMENT, p->tags, p->tags_len);
    if (p->lyrics && p->lyrics_len) {
        Buf lb; buf_init(&lb);
        buf_u32le(&lb, p->lyrics_len);
        buf_put(&lb, p->lyrics, p->lyrics_len);
        meta_add(&meta, CYL_META_LYRICS, lb.p, (uint32_t)lb.n);
        buf_free(&lb);
    }
    if (p->picture && p->picture_len) meta_add(&meta, CYL_META_PICTURE, p->picture, p->picture_len);
    if (p->cuesheet && p->cuesheet_len) meta_add(&meta, CYL_META_CUESHEET, p->cuesheet, p->cuesheet_len);
    if (p->padding && p->padding_len) meta_add(&meta, CYL_META_PADDING, p->padding, p->padding_len);

    FILE *f = fopen(path, "wb+");
    if (!f) { snprintf(err, errlen, "无法写入 %s", path); buf_free(&meta); return -1; }

    Buf hdr; buf_init(&hdr);
    buf_put(&hdr, NULL, HDR_BYTES);
    fwrite(hdr.p, 1, hdr.n, f);
    buf_free(&hdr);

    uint64_t meta_at = HDR_BYTES;
    fwrite(meta.p, 1, meta.n, f);
    uint64_t frame_off = meta_at + meta.n;

    /* 帧编码：并行流水——主线程按块取 PCM 并算 MD5，工作线程做 framing，主线程按序写盘 */
    uint64_t blocks = (total + block - 1) / block;
    uint64_t *offs = (uint64_t *)calloc((size_t)blocks + 1, sizeof(uint64_t));
    uint32_t *lens = (uint32_t *)calloc((size_t)blocks + 1, sizeof(uint32_t));
    if (!offs || !lens) { free(offs); free(lens); fclose(f); buf_free(&meta); snprintf(err, errlen, "内存不足"); return -1; }

    int nth = p->threads;
    if (nth <= 0) {
        const char *tv = getenv("CYL_THREADS");   /* 测试与调参：CYL_THREADS=1 强制单线程 */
        if (tv) { int v = atoi(tv); if (v > 0) nth = v; }
    }
    if (nth <= 0) {
        long cores = sysconf(_SC_NPROCESSORS_ONLN);
        nth = (int)(cores > 0 ? cores : 1);
        if (nth > 4) nth = 4;
    }
    if (nth < 1) nth = 1;
    if ((uint64_t)nth > blocks) nth = (int)blocks;
    if (nth < 1) nth = 1;

    EncPool pool;
    if (enc_pool_init(&pool, p, block, nth, err, errlen)) {
        free(offs); free(lens); fclose(f); buf_free(&meta);
        return -1;
    }

    Md5 md5; md5_init(&md5);
    uint64_t written = 0;
    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC, &t0);

    g_enc_done = 0;
    g_enc_total = blocks;
    g_enc_cancel = 0;
    g_enc_active = 1;

    uint64_t submitted = 0, done_blocks = 0;
    int rc = 0;
    while (done_blocks < blocks) {
        while (submitted < blocks && (int)(submitted - done_blocks) < pool.cap) {
            int idx = (int)(submitted % pool.cap);
            EncJob *j = &pool.jobs[idx];
            uint64_t start = submitted * block;
            int n = (int)((start + block <= total) ? block : (total - start));
            j->b = submitted;
            j->n = n;
            for (int s = 0; s < p->n_stems; s++) {
                uint64_t st0 = p->stems[s].start;
                uint64_t ln0 = p->stems[s].length ? p->stems[s].length : total;
                uint64_t ov_lo = start > st0 ? start : st0;
                uint64_t ov_hi = start + (uint64_t)n < st0 + ln0 ? start + n : st0 + ln0;
                int32_t *bb = j->pcm[s];
                memset(bb, 0, sizeof(int32_t) * (size_t)n * p->channels);
                if (ov_hi > ov_lo) {
                    int off = (int)(ov_lo - start);
                    int oc = (int)(ov_hi - ov_lo);
                    uint64_t local = ov_lo - st0;
                    if (p->src && p->src[s].read) {
                        if (p->src[s].read(p->src[s].ctx, local, oc, bb + (size_t)off * p->channels)) {
                            snprintf(err, errlen, "第 %d 轨读取失败", s);
                            rc = -1;
                            break;
                        }
                    } else {
                        const int32_t *srcp = p->stems[s].pcm + (size_t)local * p->channels;
                        memcpy(bb + (size_t)off * p->channels, srcp,
                               sizeof(int32_t) * (size_t)oc * p->channels);
                    }
                }
                /* MD5 覆盖原始 PCM（小端 int32）；轨外区间为确定性静音，一并纳入校验 */
                for (int i = 0; i < n * p->channels; i++) {
                    uint8_t t[4]; put_u32(t, (uint32_t)bb[i]);
                    md5_update(&md5, t, 4);
                }
            }
            if (rc) break;
            enc_submit(&pool, idx);
            submitted++;
        }
        if (rc) break;
        if (g_enc_cancel) { rc = -100; snprintf(err, errlen, "已取消编码"); break; }

        int idx = (int)(done_blocks % pool.cap);
        enc_wait(&pool, idx);
        EncJob *j = &pool.jobs[idx];
        if (j->rc) {
            rc = j->rc;
            snprintf(err, errlen, "第 %llu 帧编码失败", (unsigned long long)j->b);
            break;
        }
        offs[done_blocks] = frame_off + written;
        lens[done_blocks] = (uint32_t)j->out.n;
        uint8_t lb[4]; put_u32(lb, (uint32_t)j->out.n);
        fwrite(lb, 1, 4, f);
        fwrite(j->out.p, 1, j->out.n, f);
        written += 4 + j->out.n;
        j->state = 0;
        done_blocks++;
    }

    g_enc_active = 0;
    enc_pool_free(&pool);

    if (rc) {
        free(offs); free(lens); buf_free(&meta); fclose(f);
        remove(path);
        return rc;
    }

    uint64_t frame_end = frame_off + written;

    /* 索引表 */
    uint64_t seek_off = frame_end;
    for (uint64_t b = 0; b < blocks; b++) {
        uint8_t e[16];
        put_u64(e, b * block);
        put_u32(e + 8, (uint32_t)(offs[b] - frame_off));
        put_u32(e + 12, lens[b]);
        fwrite(e, 1, 16, f);
    }
    fflush(f);
    uint64_t total_before_footer = seek_off + blocks * 16;

    /* 先把头写好（CRC 要覆盖真实文件内容，不能带着占位零头算） */
    uint8_t h[HDR_BYTES];
    memset(h, 0, sizeof(h));
    memcpy(h, CYL_MAGIC, 4);
    put_u16(h + 4, CYL_VERSION);
    put_u16(h + 6, flags);
    h[8] = p->bit_depth;
    h[9] = p->channels;
    put_u32(h + 12, p->sample_rate);
    put_u64(h + 16, total);
    put_u32(h + 24, block);
    h[28] = p->profile;
    put_u16(h + 30, p->n_stems);
    put_u32(h + 32, (uint32_t)meta.n);
    put_u64(h + FRAME_OFF, frame_off);
    put_u64(h + SEEK_OFF, seek_off);
    put_u32(h + 52, (uint32_t)blocks);
    put_u32(h + 56, cyl_crc32(h, 56, 0));
    fseek(f, 0, SEEK_SET);
    fwrite(h, 1, HDR_BYTES, f);
    fflush(f);

    /* 流 CRC 必须分块算：整文件 malloc 在手机上会 OOM/长时间卡住 */
    uint32_t stream_crc = 0;
    {
        fseek(f, 0, SEEK_SET);
        uint8_t *chunk = (uint8_t *)malloc(1u << 20);
        if (chunk) {
            uint64_t left = total_before_footer;
            while (left > 0) {
                size_t want = (size_t)(left > (1u << 20) ? (1u << 20) : left);
                size_t rd = fread(chunk, 1, want, f);
                if (rd == 0) break;
                stream_crc = cyl_crc32(chunk, rd, stream_crc);
                left -= rd;
            }
            free(chunk);
        }
    }
    uint32_t mdd[4];
    md5_final(&md5, mdd);
    fseek(f, 0, SEEK_END);
    for (int i = 0; i < 4; i++) { uint8_t t[4]; put_u32(t, mdd[i]); fwrite(t, 1, 4, f); }
    { uint8_t t[4]; put_u32(t, stream_crc); fwrite(t, 1, 4, f); }
    fclose(f);

    if (st) {
        st->cyl_bytes = total_before_footer + 20;
        st->pcm_bytes = total * p->channels * (uint64_t)p->n_stems * 4;
        st->blocks = (uint32_t)blocks;
        clock_gettime(CLOCK_MONOTONIC, &t1);
        st->encode_seconds = (double)(t1.tv_sec - t0.tv_sec) + (double)(t1.tv_nsec - t0.tv_nsec) / 1e9;
        memcpy(st->md5, mdd, sizeof(mdd));
    }
    free(offs); free(lens); buf_free(&meta);
    return 0;
}

/* ----------------------------------------------------------------- 读取器 */

struct CylReader {
    FILE *f;
    uint8_t hdr[HDR_BYTES];
    CylInfo info;
    uint64_t frame_off, seek_off;
    uint32_t n_frames;
    uint32_t meta_bytes;
    uint8_t *meta;         /* 元数据段整块 */
    uint32_t meta_len;
    uint16_t *stem_off;    /* 每条 stem 名称在 meta 中的偏移 */
    char **stem_names;
    uint64_t *stem_start;  /* 每条轨时间线起始采样 */
    uint64_t *stem_len;    /* 每条轨有效长度（0 = 整曲） */
    uint32_t *frame_rel;   /* 相对 frame_off */
    uint32_t *frame_len;
    uint64_t *frame_sample;
    uint32_t md5[4];
};

static int parse_stems(CylReader *r) {
    r->stem_names = (char **)calloc(r->info.n_stems ? r->info.n_stems : 1, sizeof(char *));
    r->stem_start = (uint64_t *)calloc(r->info.n_stems ? r->info.n_stems : 1, sizeof(uint64_t));
    r->stem_len = (uint64_t *)calloc(r->info.n_stems ? r->info.n_stems : 1, sizeof(uint64_t));
    if (!r->stem_names || !r->stem_start || !r->stem_len) return -1;
    uint32_t at = 0;
    while (at + 6 <= r->meta_len) {
        uint16_t type = get_u16(r->meta + at);
        uint32_t len = get_u32(r->meta + at + 2);
        at += 6;
        if (at + len > r->meta_len) return -1;
        if (type == CYL_META_STEMS) {
            const uint8_t *d = r->meta + at;
            int fmt = 0;
            uint16_t n;
            uint32_t q;
            if (len >= 4 && get_u16(d) == 1) { fmt = 1; n = get_u16(d + 2); q = 4; }
            else { n = get_u16(d); q = 2; }
            for (uint16_t i = 0; i < n && i < r->info.n_stems; i++) {
                if (q + 4 > len) break;
                q += 2; /* id */
                q += 1; /* channels */
                q += 1; /* role */
                if (fmt == 1) {
                    if (q + 16 > len) break;
                    r->stem_start[i] = get_u64(d + q); q += 8;
                    r->stem_len[i] = get_u64(d + q); q += 8;
                }
                uint16_t nl = get_u16(d + q); q += 2;
                if (q + nl > len) break;
                r->stem_names[i] = (char *)malloc(nl + 1);
                if (r->stem_names[i]) { memcpy(r->stem_names[i], d + q, nl); r->stem_names[i][nl] = 0; }
                q += nl;
            }
        }
        at += len;
    }
    return 0;
}

CylReader *cyl_open(const char *path, char *err, size_t errlen) {
    FILE *f = fopen(path, "rb");
    if (!f) { snprintf(err, errlen, "打不开 %s", path); return NULL; }
    CylReader *r = (CylReader *)calloc(1, sizeof(CylReader));
    if (!r) { fclose(f); return NULL; }
    r->f = f;
    if (fread(r->hdr, 1, HDR_BYTES, f) != HDR_BYTES) { snprintf(err, errlen, "文件过短"); goto fail; }
    if (memcmp(r->hdr, CYL_MAGIC, 4) != 0) { snprintf(err, errlen, "不是 CYL 文件"); goto fail; }
    if (get_u16(r->hdr + 4) != CYL_VERSION) { snprintf(err, errlen, "版本不支持"); goto fail; }
    if (cyl_crc32(r->hdr, 56, 0) != get_u32(r->hdr + 56)) { snprintf(err, errlen, "头部校验失败"); goto fail; }

    r->info.bit_depth = r->hdr[8];
    r->info.channels = r->hdr[9];
    r->info.sample_rate = get_u32(r->hdr + 12);
    r->info.total_samples = get_u64(r->hdr + 16);
    r->info.block_size = get_u32(r->hdr + 24);
    r->info.profile = r->hdr[28];
    r->info.n_stems = get_u16(r->hdr + 30);
    r->info.flags = get_u16(r->hdr + 6);
    r->meta_bytes = get_u32(r->hdr + 32);
    r->frame_off = get_u64(r->hdr + FRAME_OFF);
    r->seek_off = get_u64(r->hdr + SEEK_OFF);
    r->n_frames = get_u32(r->hdr + 52);

    r->meta_len = r->meta_bytes;
    r->meta = (uint8_t *)malloc(r->meta_len ? r->meta_len : 1);
    if (!r->meta) goto fail;
    if (fread(r->meta, 1, r->meta_len, f) != r->meta_len) { snprintf(err, errlen, "元数据截断"); goto fail; }
    if (parse_stems(r)) { snprintf(err, errlen, "轨表损坏"); goto fail; }

    r->frame_rel = (uint32_t *)calloc(r->n_frames ? r->n_frames : 1, sizeof(uint32_t));
    r->frame_len = (uint32_t *)calloc(r->n_frames ? r->n_frames : 1, sizeof(uint32_t));
    r->frame_sample = (uint64_t *)calloc(r->n_frames ? r->n_frames : 1, sizeof(uint64_t));
    if (!r->frame_rel || !r->frame_len || !r->frame_sample) goto fail;
    fseek(f, (long)r->seek_off, SEEK_SET);
    for (uint32_t i = 0; i < r->n_frames; i++) {
        uint8_t e[16];
        if (fread(e, 1, 16, f) != 16) { snprintf(err, errlen, "索引截断"); goto fail; }
        r->frame_sample[i] = get_u64(e);
        r->frame_rel[i] = get_u32(e + 8);
        r->frame_len[i] = get_u32(e + 12);
    }
    return r;
fail:
    cyl_close(r);
    return NULL;
}

int cyl_info(CylReader *r, CylInfo *out) { if (!r) return -1; *out = r->info; return 0; }

uint32_t cyl_meta_count(CylReader *r) {
    uint32_t at = 0, cnt = 0;
    while (at + 6 <= r->meta_len) {
        uint32_t len = get_u32(r->meta + at + 2);
        at += 6 + len;
        cnt++;
    }
    return cnt;
}

int cyl_meta(CylReader *r, uint32_t idx, uint16_t *type, const uint8_t **data, uint32_t *len) {
    uint32_t at = 0, i = 0;
    while (at + 6 <= r->meta_len) {
        uint32_t l = get_u32(r->meta + at + 2);
        if (i == idx) {
            if (type) *type = get_u16(r->meta + at);
            if (data) *data = r->meta + at + 6;
            if (len) *len = l;
            return 0;
        }
        at += 6 + l;
        i++;
    }
    return -1;
}

int cyl_stem_name(CylReader *r, uint16_t stem, char *name, size_t namelen) {
    if (!r || stem >= r->info.n_stems) return -1;
    const char *s = r->stem_names[stem] ? r->stem_names[stem] : "";
    snprintf(name, namelen, "%s", s);
    return 0;
}

int cyl_stem_range(CylReader *r, uint16_t stem, uint64_t *start, uint64_t *length) {
    if (!r || stem >= r->info.n_stems) return -1;
    if (start) *start = r->stem_start[stem];
    if (length) {
        uint64_t ln = r->stem_len[stem];
        if (ln == 0) ln = r->info.total_samples;
        *length = ln;
    }
    return 0;
}

int cyl_read_stem(CylReader *r, uint16_t stem, uint64_t start, uint64_t n,
                  int32_t *pcm, uint64_t *got, char *err, size_t errlen) {
    if (!r || stem >= r->info.n_stems) { snprintf(err, errlen, "轨号越界"); return -1; }
    if (n == 0) n = r->info.total_samples;
    if (start + n > r->info.total_samples) n = r->info.total_samples - start;
    uint32_t ch = r->info.channels;

    int32_t *tmp[CYL_MAX_STEMS];
    for (int i = 0; i < r->info.n_stems; i++) {
        tmp[i] = (int32_t *)malloc(sizeof(int32_t) * (size_t)r->info.block_size * ch);
        if (!tmp[i]) { for (int j = 0; j < i; j++) free(tmp[j]); return -1; }
    }
    uint64_t done = 0;
    /* 二分找到覆盖 start 的帧，直接从该帧开始读，避免每次调用都从第 0 帧解码 */
    uint32_t lo = 0, hi = r->n_frames;
    while (lo < hi) {
        uint32_t mid = lo + (hi - lo) / 2;
        if (r->frame_sample[mid] <= start) lo = mid + 1;
        else hi = mid;
    }
    uint32_t f0 = lo ? lo - 1 : 0;
    fseek(r->f, (long)(r->frame_off + r->frame_rel[f0]), SEEK_SET);
    Buf fb; buf_init(&fb);
    for (uint32_t i = f0; i < r->n_frames && done < start + n; i++) {
        if (r->frame_sample[i] >= start + n) break;
        uint8_t lb[4];
        if (fread(lb, 1, 4, r->f) != 4) break;
        uint32_t len = get_u32(lb);
        if (i < r->n_frames && r->frame_len[i] && len != r->frame_len[i]) { /* 索引与实际不符，按实际读 */ }
        if (buf_reserve(&fb, len)) break;
        fb.n = len;
        if (fread(fb.p, 1, len, r->f) != len) break;
        int nn = 0;
        if (cyl_frame_decode(fb.p, len, tmp, r->info.n_stems, ch, r->info.bit_depth, &nn)) {
            snprintf(err, errlen, "第 %u 帧解码失败", i);
            buf_free(&fb);
            for (int j = 0; j < r->info.n_stems; j++) free(tmp[j]);
            return -1;
        }
        uint64_t fstart = r->frame_sample[i];
        uint64_t st0 = r->stem_start[stem];
        uint64_t ln0 = r->stem_len[stem] ? r->stem_len[stem] : r->info.total_samples;
        for (int k = 0; k < nn; k++) {
            uint64_t g = fstart + k;
            if (g < start || g >= start + n) continue;
            int32_t v;
            if (g < st0 || g >= st0 + ln0) v = 0;   /* 轨外区间为静音 */
            else v = 1;
            for (uint32_t c = 0; c < ch; c++)
                pcm[(g - start) * ch + c] = v ? tmp[stem][k * ch + c] : 0;
        }
        if (fstart + nn > done) done = fstart + nn;
    }
    buf_free(&fb);
    for (int j = 0; j < r->info.n_stems; j++) free(tmp[j]);
    if (got) *got = done > start ? (done - start < n ? done - start : n) : 0;
    return 0;
}

int cyl_verify(CylReader *r, char *err, size_t errlen) {
    /* 解码全部帧并重算 MD5，与文件尾的 MD5 比对 */
    g_ver_done = 0; g_ver_total = r->n_frames;
    Md5 md5; md5_init(&md5);
    int32_t *tmp[CYL_MAX_STEMS];
    for (int i = 0; i < r->info.n_stems; i++) {
        tmp[i] = (int32_t *)malloc(sizeof(int32_t) * (size_t)r->info.block_size * r->info.channels);
        if (!tmp[i]) return -1;
    }
    fseek(r->f, (long)r->frame_off, SEEK_SET);
    Buf fb; buf_init(&fb);
    for (uint32_t i = 0; i < r->n_frames; i++) {
        uint8_t lb[4];
        if (fread(lb, 1, 4, r->f) != 4) { snprintf(err, errlen, "帧 %u 截断", i); goto bad; }
        uint32_t len = get_u32(lb);
        if (buf_reserve(&fb, len)) goto bad;
        fb.n = len;
        if (fread(fb.p, 1, len, r->f) != len) { snprintf(err, errlen, "帧 %u 截断", i); goto bad; }
        int nn = 0;
        if (cyl_frame_decode(fb.p, len, tmp, r->info.n_stems, r->info.channels, r->info.bit_depth, &nn)) {
            snprintf(err, errlen, "帧 %u 校验失败（CRC）", i);
            goto bad;
        }
        for (int s = 0; s < r->info.n_stems; s++)
            for (int k = 0; k < nn * r->info.channels; k++) {
                uint8_t t[4]; put_u32(t, (uint32_t)tmp[s][k]);
                md5_update(&md5, t, 4);
            }
        g_ver_done = i + 1;
    }
    {
        uint32_t d[4]; md5_final(&md5, d);
        fseek(r->f, -20, SEEK_END);
        uint8_t t[20];
        if (fread(t, 1, 20, r->f) != 20) { snprintf(err, errlen, "文件尾缺失"); goto bad; }
        for (int i = 0; i < 4; i++) r->md5[i] = get_u32(t + i * 4);
        if (memcmp(d, r->md5, 16) != 0) { snprintf(err, errlen, "PCM 校验不一致（文件被改动？）"); goto bad; }
        uint32_t stored_crc = get_u32(t + 16);
        uint32_t calc = 0;
        {
            long fsz = 0;
            fseek(r->f, 0, SEEK_END); fsz = ftell(r->f);
            long span = fsz - 20;
            uint8_t *chunk = (uint8_t *)malloc(1u << 20);
            if (chunk && span > 0) {
                fseek(r->f, 0, SEEK_SET);
                long left = span;
                while (left > 0) {
                    size_t want = (size_t)(left > (1 << 20) ? (1 << 20) : left);
                    size_t rd = fread(chunk, 1, want, r->f);
                    if (rd == 0) break;
                    calc = cyl_crc32(chunk, rd, calc);
                    left -= (long)rd;
                }
            }
            free(chunk);
        }
        if (calc != stored_crc) { snprintf(err, errlen, "流校验失败"); goto bad; }
    }
    buf_free(&fb);
    for (int i = 0; i < r->info.n_stems; i++) free(tmp[i]);
    return 0;
bad:
    buf_free(&fb);
    for (int i = 0; i < r->info.n_stems; i++) free(tmp[i]);
    return -1;
}

void cyl_close(CylReader *r) {
    if (!r) return;
    if (r->f) fclose(r->f);
    if (r->stem_names) {
        for (uint16_t i = 0; i < r->info.n_stems; i++) free(r->stem_names[i]);
        free(r->stem_names);
    }
    free(r->stem_start); free(r->stem_len);
    free(r->meta); free(r->frame_rel); free(r->frame_len); free(r->frame_sample);
    free(r);
}
