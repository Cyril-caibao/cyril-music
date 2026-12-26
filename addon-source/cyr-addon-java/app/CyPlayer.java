package com.cyril.app;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioTrack;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;

import com.cyril.codec.Codec;
import com.cyril.codec.Container;
import com.cyril.codec.AudioImport;
import com.cyril.codec.Gated;
import com.cyril.codec.NeuralCodec;
import com.cyril.codec.NeuralContainer;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.Locale;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.BlockingQueue;

/**
 * 流式播放器：解一窗、播一窗，解码与播放两条线程流水线。
 *
 * 首次播放边解边把 PCM 写进 PcmCache，放完即缓存；下次直接读盘，0 解码延迟。
 * 解码器只在需要的那一刻跑一窗（10 s），内存里从不超过两窗 PCM。
 */
public final class CyPlayer {

    public interface Listener {
        /** state: IDLE/BUFFERING/PLAYING/PAUSED/ENDED/ERROR */
        void onState(int state, String msg);

        void onProgress(long posMs, long totalMs);
    }

    /** 播放电平（RMS），给环形可视化用。 */
    public interface LevelSink {
        void onLevel(float rms);
    }

    public static final int IDLE = 0, BUFFERING = 1, PLAYING = 2, PAUSED = 3, ENDED = 4, ERROR = 5;

    private static final short[] EOF = new short[0];
    private static final int READ_CHUNK = 65536;      // 缓存读取块（采样）
    private static final int WRITE_SLICE = 4096;      // 单次写 AudioTrack（采样）

    private final Context ctx;
    private final NeuralCodec neural;
    private final PcmCache cache;
    private final Listener listener;
    private final Handler ui = new Handler(Looper.getMainLooper());

    private volatile int gen;
    private volatile int state = IDLE;
    private volatile AudioTrack track;
    private volatile boolean paused;
    private volatile long posSamples;
    private volatile long totalSamples;
    private volatile int rate = NeuralCodec.SR;

    private BlockingQueue<short[]> queue;
    private Thread producer, consumer;

    private String title = "";
    private int channels = 1;
    private int[] codesRRef;
    private float[] resPcm;
    private float resGain = 1f;
    private int[] gatedRef;          // 感知门控的精确差值，未保留点为 0
    private String key;
    private int[] codesRef;
    private int codebooksRef;
    private int framesRef;
    private float gainRef = 1f;
    private long lastPost;
    private NeuralContainer.Parsed parsedRef;
    private NeuralContainer.Header headerRef;
    private volatile long startSample;

    private LevelSink levelSink;
    private long lastLevelAt;

    public void setLevelSink(LevelSink l) {
        this.levelSink = l;
    }

    public CyPlayer(Context ctx, NeuralCodec neural, PcmCache cache, Listener listener) {
        this.ctx = ctx.getApplicationContext();
        this.neural = neural;
        this.cache = cache;
        this.listener = listener;
    }

    public int state() {
        return state;
    }

    public String title() {
        return title;
    }

    public String key() {
        return key;
    }

    public boolean hasCache() {
        return key != null && cache.has(key);
    }

    public long totalSamples() {
        return totalSamples;
    }

    public int[] gatedResidual() {
        return gatedRef;
    }

    public boolean isGated() {
        return gatedRef != null;
    }

    public float[] residualPcm() {
        return resPcm;
    }

    public float residualGain() {
        return resGain;
    }

    public int channels() {
        return channels;
    }

    public int sampleRate() {
        return rate;
    }

    /** 当前条目的码流（导出 WAV 时整首解码用），未载入为 null。 */
    public int[] codesRight() {
        return codesRRef;
    }

    public int[] codes() {
        return codesRef;
    }

    public int codebooks() {
        return codebooksRef;
    }

    public int frames() {
        return framesRef;
    }

    public float gain() {
        return gainRef;
    }

    public boolean isBusy() {
        return state == BUFFERING || state == PLAYING || state == PAUSED;
    }

    // ------------------------------------------------------------------ open

    public void open(final Uri uri, final String name) {
        stop();
        setState(BUFFERING, "读取 .cyr…");
        new Thread(() -> {
            try {
                byte[] bytes = readAll(uri);
                int version = bytes.length >= 8 ? ((bytes[4] & 0xFF) | ((bytes[5] & 0xFF) << 8)) : 0;
                title = name;

                if (version == NeuralContainer.VERSION) {
                    NeuralContainer.Parsed p = NeuralContainer.read(bytes);
                    NeuralContainer.Header h = p.header;
                    rate = h.sampleRate;
                    totalSamples = h.pcmSamples;
                    key = PcmCache.key(name, bytes.length, h.crc32);
                    codesRef = p.codes;
                    codebooksRef = h.codebooks;
                    framesRef = h.frameCount;
                    gainRef = h.gain == 0 ? 1f : h.gain;
                    channels = p.codesR != null ? 2 : 1;
                    codesRRef = p.codesR;
                    resPcm = null;
                    resGain = p.resGain == 0 ? 1f : p.resGain;
                    gatedRef = null;
                    if (p.residual != null) {
                        if ((h.flags & NeuralContainer.FLAG_GATED) != 0) {
                            setState(BUFFERING, "解开可听修正层…");
                            gatedRef = Gated.decode(p.residual, h.pcmSamples);
                        } else {
                            setState(BUFFERING, "解开细节层…");
                            resPcm = decodeResidual(p.residual, h.resDelay);
                        }
                    }
                    posSamples = 0;
                    parsedRef = p;
                    headerRef = h;
                    startNeural(p, h, 0);
                } else {
                    // V1 经典变换：算法轻，整首解完再放
                    setState(BUFFERING, "解码经典格式…");
                    Container.Header peek = Container.peek(bytes);
                    rate = peek.sampleRate;
                    Codec.Decoded d = Codec.decode(bytes, null);
                    totalSamples = d.pcm.length;
                    key = null;
                    posSamples = 0;
                    startMemory(d.pcm);
                }
            } catch (Throwable e) {
                setState(ERROR, "解码失败：" + msg(e));
            }
        }, "cyr-open").start();
    }

    // -------------------------------------------------------------- playback

    private void startNeural(final NeuralContainer.Parsed p, final NeuralContainer.Header h,
                             final long fromSample) {
        final int my = ++gen;
        paused = false;
        startSample = fromSample;
        queue = new ArrayBlockingQueue<>(2);

        final boolean cached = cache.has(key);
        createTrack();
        setState(BUFFERING, cached ? "读缓存…" : "解码中…");

        producer = new Thread(() -> produceNeural(my, p, h, cached, fromSample), "cyr-decode");
        producer.setPriority(Thread.NORM_PRIORITY);
        producer.start();

        consumer = new Thread(() -> consume(my), "cyr-write");
        consumer.start();
    }

    private void startMemory(final short[] pcm) {
        final int my = ++gen;
        paused = false;
        queue = new ArrayBlockingQueue<>(4);
        createTrack();
        setState(BUFFERING, "播放…");
        producer = new Thread(() -> {
            try {
                int off = 0;
                while (my == gen && off < pcm.length) {
                    int n = Math.min(READ_CHUNK, pcm.length - off);
                    short[] c = new short[n];
                    System.arraycopy(pcm, off, c, 0, n);
                    off += n;
                    queue.put(c);
                }
            } catch (InterruptedException ignored) {
            } finally {
                queue.offer(EOF);
            }
        }, "cyr-mem");
        producer.start();
        consumer = new Thread(() -> consume(my), "cyr-write");
        consumer.start();
    }

    private void createTrack() {
        int mask = channels == 2 ? AudioFormat.CHANNEL_OUT_STEREO : AudioFormat.CHANNEL_OUT_MONO;
        int min = AudioTrack.getMinBufferSize(rate, mask, AudioFormat.ENCODING_PCM_16BIT);
        AudioTrack t = new AudioTrack.Builder()
                .setAudioAttributes(new AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_MEDIA)
                        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC).build())
                .setAudioFormat(new AudioFormat.Builder()
                        .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                        .setSampleRate(rate)
                        .setChannelMask(mask).build())
                .setBufferSizeInBytes(Math.max(min * 2, 65536))
                .setTransferMode(AudioTrack.MODE_STREAM)
                .build();
        track = t;
        try {
            t.play();
        } catch (Exception ignored) {
        }
    }

    /** 解码线程：逐窗解码 → 写缓存 → 入队（队满自动阻塞，形成背压）。 */
    private void produceNeural(int my, NeuralContainer.Parsed p, NeuralContainer.Header h,
                               boolean cached, long fromSample) {
        DataOutputStream cos = null;
        long written = 0;
        final float inv = 1f / (h.gain == 0 ? 1f : h.gain);
        try {
            boolean announced = false;
            if (cached) {
                File f = cache.file(key);
                try (DataInputStream in = new DataInputStream(
                        new BufferedInputStream(new FileInputStream(f), 1 << 16))) {
                    in.skipBytes(24);
                    long skipB = fromSample * 2L * channels;
                    while (skipB > 0) {                    // skipBytes 不保证一次跳完
                        long n = in.skip(skipB);
                        if (n <= 0) break;
                        skipB -= n;
                    }
                    posSamples = fromSample;
                    while (my == gen) {
                        short[] buf = new short[READ_CHUNK];
                        int n = readShorts(in, buf);
                        if (n <= 0) break;
                        if (n < buf.length) {
                            short[] cut = new short[n];
                            System.arraycopy(buf, 0, cut, 0, n);
                            buf = cut;
                        }
                        queue.put(buf);
                        if (!announced) {
                            announced = true;
                            setState(PLAYING, "播放中（缓存）");
                        }
                    }
                }
            } else {
                final boolean writeCache = fromSample == 0;
                File tmp = writeCache ? cache.tmp(key) : null;
                if (writeCache) {
                    cos = new DataOutputStream(new BufferedOutputStream(new FileOutputStream(tmp), 1 << 16));
                    PcmCache.writeHeader(cos, rate, channels);
                }

                int k = h.codebooks;
                int windows = neural.windowCount(h.frameCount);
                // 输出时间轴每窗前进 STEP（= WIN − OVERLAP），不是整窗长度。
                // 用 WIN 会让残差/门控的绝对采样号每窗多算 9600，17 窗就差 6.8 秒，
                // 叠出来全是错位的补偿脉冲——这就是"一堆杂音"。
                final int ws = NeuralCodec.windowStep();
                final int w0 = (int) Math.min(windows - 1, Math.max(0, fromSample / ws));
                final int skipLead = (int) Math.max(0, fromSample - (long) w0 * ws);
                final float rg = resGain == 0 ? 1f : resGain;

                // 解码分片：N 路并行预取，按序消费。解一窗 0.24s 音频，预取保证不断流。
                final int prefetch = Math.max(1, Math.min(2, neural.parallelWindows()));
                final java.util.ArrayDeque<java.util.concurrent.Future<float[][]>> pipe =
                        new java.util.ArrayDeque<>();
                java.util.concurrent.ExecutorService dpool = prefetch > 1
                        ? java.util.concurrent.Executors.newFixedThreadPool(prefetch) : null;

                long pos = (long) w0 * ws;
                int next = w0;
                posSamples = fromSample;
                final int ov = NeuralCodec.overlapSamples();
                float[] carryL = null, carryR = null;

                // 中途起播：先解上一窗，取尾巴当淡化基准，消掉冷启动的 0.4 s 杂音
                if (w0 > 0) {
                    float[] warm = neural.decodeWindow(p.codes, k, h.frameCount, w0 - 1);
                    if (warm != null && warm.length >= ov) {
                        carryL = new float[ov];
                        System.arraycopy(warm, warm.length - ov, carryL, 0, ov);
                    }
                }

                for (int w = w0; w < windows && my == gen; w++) {
                    float[] segL;
                    float[] segR = null;
                    if (dpool != null) {
                        while (pipe.size() < prefetch && next < windows) {
                            final int idx = next++;
                            pipe.add(dpool.submit(() -> {
                                float[] a = neural.decodeWindow(p.codes, k, h.frameCount, idx);
                                float[] b = (channels == 2 && p.codesR != null)
                                        ? neural.decodeWindow(p.codesR, k, h.frameCount, idx) : null;
                                return new float[][]{a, b};
                            }));
                        }
                        float[][] got = pipe.poll().get();
                        segL = got[0];
                        segR = got[1];
                    } else {
                        segL = neural.decodeWindow(p.codes, k, h.frameCount, w);
                        if (channels == 2 && p.codesR != null)
                            segR = neural.decodeWindow(p.codesR, k, h.frameCount, w);
                    }
                    if (segL == null || segL.length == 0) continue;

                    int len = segL.length;
                    if (segR != null) len = Math.min(len, segR.length);
                    if (len <= 0) continue;
                    pos = (long) w * ws;

                    final boolean gated = gatedRef != null && segR == null;
                    // 残差层叠加（时间轴已和神经波形逐采样对齐）
                    if (resPcm != null && segR == null && !gated) {
                        for (int i = 0; i < len; i++) {
                            long idx = pos + i;
                            if (idx < resPcm.length) segL[i] += resPcm[(int) idx] / rg;
                        }
                    }

                    // 30 帧交叉淡化：消除窗口接缝，也让解码器冷启动的毛刺淡出
                    if (carryL != null && len >= ov) {
                        for (int i = 0; i < ov; i++) {
                            float t = (i + 1) / (float) ov;
                            segL[i] = carryL[i] * (1f - t) + segL[i] * t;
                            if (segR != null && carryR != null)
                                segR[i] = carryR[i] * (1f - t) + segR[i] * t;
                        }
                    }

                    boolean last = (w == windows - 1);
                    int to = last ? len : Math.max(0, len - ov);
                    if (h.pcmSamples > 0) {          // 严格按原始采样数截断
                        long left = h.pcmSamples - pos;
                        if (left <= 0) break;
                        if (to > left) to = (int) left;
                    }

                    short[] sh;
                    if (segR != null) {
                        sh = new short[to * 2];
                        for (int i = 0; i < to; i++) {
                            sh[i * 2] = clip(segL[i] * inv);
                            sh[i * 2 + 1] = clip(segR[i] * inv);
                        }
                    } else if (gated) {
                        // 门控档：神经重建取整 + 精确差值，被保留的采样点逐位还原
                        sh = new short[to];
                        for (int i = 0; i < to; i++) {
                            int yv = Math.round(segL[i] * inv * 32768f);
                            long gi = pos + i;
                            int g = gi < gatedRef.length ? gatedRef[(int) gi] : 0;
                            int v = yv + g;
                            if (v > 32767) v = 32767;
                            else if (v < -32768) v = -32768;
                            sh[i] = (short) v;
                        }
                    } else {
                        sh = new short[to];
                        for (int i = 0; i < to; i++) sh[i] = clip(segL[i] * inv);
                    }

                    carryL = null;
                    carryR = null;
                    if (!last && len >= ov) {
                        carryL = new float[ov];
                        System.arraycopy(segL, len - ov, carryL, 0, ov);
                        if (segR != null) {
                            carryR = new float[ov];
                            System.arraycopy(segR, len - ov, carryR, 0, ov);
                        }
                    }

                    if (w == w0 && skipLead > 0) {
                        int drop = Math.min(sh.length, skipLead * Math.max(1, channels));
                        if (drop > 0) {
                            short[] cut = new short[sh.length - drop];
                            System.arraycopy(sh, drop, cut, 0, cut.length);
                            sh = cut;
                        }
                    }
                    if (writeCache && cos != null) {
                        writeShorts(cos, sh);
                        written += sh.length;
                    }
                    if (sh.length > 0) queue.put(sh);
                    if (!announced) {
                        announced = true;
                        setState(PLAYING, "播放中（边解边放）");
                    } else {
                        progress(my, w + 1, windows);
                    }
                }
                if (dpool != null) dpool.shutdownNow();
                if (cos != null) {
                    cos.flush();
                    cos.close();
                    cos = null;
                    if (my == gen && writeCache) cache.commit(key, written);
                }
            }
        } catch (InterruptedException ignored) {
        } catch (Throwable e) {
            if (my == gen) setState(ERROR, "解码失败：" + msg(e));
        } finally {
            try {
                if (cos != null) cos.close();
            } catch (Exception ignored) {
            }
            queue.offer(EOF);
        }
    }

    /** 播放线程：从队列取块写给 AudioTrack。 */
    private void consume(int my) {
        AudioTrack t = track;
        try {
            while (my == gen) {
                short[] chunk = queue.take();
                if (chunk == EOF) break;
                LevelSink ls = levelSink;
                long nowMs = System.currentTimeMillis();
                if (ls != null && nowMs - lastLevelAt > 60) {
                    lastLevelAt = nowMs;
                    double acc = 0;
                    for (int i = 0; i < chunk.length; i += 8) {
                        double v = chunk[i] / 32768.0;
                        acc += v * v;
                    }
                    ls.onLevel((float) Math.sqrt(acc / Math.max(1, chunk.length / 8)));
                }
                int off = 0;
                while (off < chunk.length && my == gen) {
                    if (paused) {
                        Thread.sleep(30);
                        continue;
                    }
                    int n = t.write(chunk, off, Math.min(WRITE_SLICE, chunk.length - off));
                    if (n < 0) break;
                    if (n == 0) {
                        Thread.sleep(10);
                        continue;
                    }
                    off += n;
                    posSamples += n / Math.max(1, channels);
                    postProgress(my, false);
                }
            }
            if (my == gen) {
                // 等缓冲里的声音放完，别把尾巴切掉
                long deadline = System.currentTimeMillis() + 1500;
                while (my == gen && System.currentTimeMillis() < deadline) {
                    if (t.getPlaybackHeadPosition() >= totalSamples) break;
                    Thread.sleep(40);
                }
                setState(ENDED, "播放完毕");
            }
        } catch (InterruptedException ignored) {
        } catch (Throwable e) {
            if (my == gen && state != IDLE) setState(ERROR, "播放失败：" + msg(e));
        }
    }

    // ---------------------------------------------------------------- control

    public void toggle() {
        if (state == PLAYING) pause();
        else if (state == PAUSED) resume();
    }

    /** 拖动进度条：按窗口重启解码流水线，不整首重解。 */
    public void seekToMs(int ms) {
        if (!isBusy() || totalSamples <= 0 || parsedRef == null) return;
        long target = (long) ms * rate / 1000L;
        if (target < 0) target = 0;
        if (target > totalSamples - 1) target = Math.max(0, totalSamples - 1);

        int my = ++gen;
        AudioTrack t = track;
        track = null;
        if (t != null) {
            try {
                t.pause();
                t.flush();
                t.release();
            } catch (Exception ignored) {
            }
        }
        if (producer != null) producer.interrupt();
        if (consumer != null) consumer.interrupt();
        producer = consumer = null;
        posSamples = target;
        startNeural(parsedRef, headerRef, target);
    }

    public long positionMs() {
        return totalSamples <= 0 ? 0 : posSamples * 1000L / Math.max(1, rate);
    }

    public void pause() {
        if (state != PLAYING) return;
        paused = true;
        AudioTrack t = track;
        if (t != null) {
            try {
                t.pause();
            } catch (Exception ignored) {
            }
        }
        setState(PAUSED, "已暂停");
    }

    public void resume() {
        if (state != PAUSED) return;
        paused = false;
        AudioTrack t = track;
        if (t != null) {
            try {
                t.play();
            } catch (Exception ignored) {
            }
        }
        setState(PLAYING, "播放中");
    }

    public void stop() {
        gen++;
        AudioTrack t = track;
        track = null;
        if (t != null) {
            try {
                t.pause();
                t.flush();
                t.release();
            } catch (Exception ignored) {
            }
        }
        if (producer != null) producer.interrupt();
        if (consumer != null) consumer.interrupt();
        producer = consumer = null;
        if (key != null) cache.abort(key);        // 只删没写完的 .tmp
        paused = false;
        if (state != IDLE) setState(IDLE, "已停止");
    }

    public void release() {
        stop();
    }

    // ----------------------------------------------------------------- utils

    private void postProgress(int my, boolean force) {
        long now = System.currentTimeMillis();
        if (!force && now - lastPost < 120) return;
        lastPost = now;
        final long pos = posSamples;
        final long total = totalSamples;
        ui.post(() -> {
            if (my != gen || listener == null) return;
            listener.onProgress(pos * 1000 / Math.max(1, rate), total * 1000 / Math.max(1, rate));
        });
    }

    private void progress(int my, int done, int total) {
        if (state == PLAYING && done < total) {
            final int d = done, tt = total;
            ui.post(() -> {
                if (my != gen || listener == null) return;
                if (state == PLAYING) listener.onState(PLAYING, "播放中 · 已解 " + d + "/" + tt + " 窗");
            });
        }
    }

    private void setState(int s, String msg) {
        state = s;
        final int g = gen;
        final int st = s;
        final String m = msg;
        ui.post(() -> {
            if (g != gen) return;                 // 旧任务的滞后回调直接丢掉
            if (listener != null) listener.onState(st, m);
        });
    }

    /** 把细节层的 AAC 字节解成 24 kHz 单声道 PCM（内存里只留这一份）。 */
    private float[] decodeResidual(byte[] aac, int delay) throws Exception {
        File dir = new File(ctx.getCacheDir(), "resid");
        //noinspection ResultOfMethodCallIgnored
        dir.mkdirs();
        File f = new File(dir, "r_" + aac.length + ".m4a");
        try (FileOutputStream fo = new FileOutputStream(f)) {
            fo.write(aac);
        }
        AudioImport.Result r = AudioImport.decode(ctx, Uri.fromFile(f), NeuralCodec.SR, "residual.m4a");
        float[] pcm = r.pcm;
        // AAC 解码会比原始残差多出编码器延迟（通常 1024 采样）。
        // 不裁掉这段，残差就会整体后移 ≈21 ms，叠加后听起来就是“重影/合唱”。
        if (delay > 0 && pcm != null && pcm.length > delay) {
            float[] cut = new float[pcm.length - delay];
            System.arraycopy(pcm, delay, cut, 0, cut.length);
            pcm = cut;
        }
        return pcm;
    }

    private static short clip(float v) {
        if (v > 1f) v = 1f;
        if (v < -1f) v = -1f;
        return (short) Math.round(v * 32767f);
    }

    private static short[] toShort(float[] f) {
        short[] s = new short[f.length];
        for (int i = 0; i < f.length; i++) {
            float v = Math.max(-1f, Math.min(1f, f[i]));
            s[i] = (short) Math.round(v * 32767f);
        }
        return s;
    }

    private static void writeShorts(DataOutputStream out, short[] s) throws Exception {
        byte[] b = new byte[s.length * 2];
        for (int i = 0; i < s.length; i++) {
            b[i * 2] = (byte) (s[i] >> 8);
            b[i * 2 + 1] = (byte) s[i];
        }
        out.write(b);
    }

    private static int readShorts(DataInputStream in, short[] dst) throws Exception {
        byte[] b = new byte[dst.length * 2];
        int total = 0;
        while (total < b.length) {                 // 必须读满，半截会产生 1 字节错位
            int r = in.read(b, total, b.length - total);
            if (r <= 0) break;
            total += r;
        }
        if (total < 2) return 0;
        if ((total & 1) == 1) total--;             // 丢掉半个采样
        int n = total / 2;
        for (int i = 0; i < n; i++) {
            dst[i] = (short) (((b[i * 2] & 0xFF) << 8) | (b[i * 2 + 1] & 0xFF));
        }
        return n;
    }

    private byte[] readAll(Uri uri) throws Exception {
        try (InputStream in = ctx.getContentResolver().openInputStream(uri)) {
            if (in == null) throw new IllegalStateException("打不开文件");
            ByteArrayOutputStream bos = new ByteArrayOutputStream(1 << 20);
            byte[] b = new byte[1 << 16];
            int n;
            while ((n = in.read(b)) > 0) bos.write(b, 0, n);
            return bos.toByteArray();
        }
    }

    private static String msg(Throwable e) {
        String m = e.getMessage();
        return m == null ? e.getClass().getSimpleName() : m;
    }

    public String describe() {
        return String.format(Locale.US, "%s · %d Hz · %.1f s%s",
                title, rate, totalMs() / 1000.0, hasCache() ? " · 已缓存" : "");
    }

    public long totalMs() {
        return rate > 0 ? totalSamples * 1000 / rate : 0;
    }
}
