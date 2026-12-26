package com.cyril.codec;

import android.content.Context;
import android.content.res.AssetManager;

import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.FloatBuffer;
import java.nio.LongBuffer;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

import ai.onnxruntime.OnnxTensor;
import ai.onnxruntime.OrtEnvironment;
import ai.onnxruntime.OrtSession;

/**
 * EnCodec-24kHz（Meta，RVQ 32 级 / 1024 码字 / 75 Hz 帧率）的 ONNX Runtime 封装。
 *
 * 模型：assets/encodec_enc.onnx  (波形 [1,1,T] → 码 [1,32,T/320])
 *      assets/encodec_dec.onnx  (码 [1,K,T] → 波形 [1,1,T*320])
 * 两图均为 fp16 权重、fp32 输入输出，首次运行会从 assets 拷到 filesDir 再按路径加载（可 mmap，避免整块进堆）。
 */
public final class NeuralCodec implements Closeable {
    public static final int SR = 24000;
    public static final int HOP = 320;
    public static final int NQ = 32;
    public static final int BINS = 1024;
    public static final float TARGET_RMS = 0.1f;

    /**
     * 图的输入长度是固定的（导出时按 10 s 追踪），因此必须整窗喂入：
     * 240000 采样点 ↔ 750 帧。长音频按窗切分，相邻窗重叠 0.4 s 再丢帧，避免边界补零斜坡。
     */
    public static final int WIN = 240000;          // 10 s
    public static final int FRAMES_PER_WIN = WIN / HOP;   // 750
    private static final int OVERLAP = 9600;       // 0.4 s = 30 帧
    private static final int STEP = WIN - OVERLAP;
    /** 解码图固定吃 32 级；不足的级用"空码"填（指向全零向量）。 */
    private static final int PAD_CODE = NQ * BINS;   // 32768

    /** 实际用的推理后端，界面显示用。 */
    private String executor = "CPU";
    private java.util.concurrent.atomic.AtomicInteger silentCount;
    /** 上一次编码里被判定为静音、直接跳过的窗数。 */
    private int lastSilentWindows;

    private final Context app;
    private OrtEnvironment env;
    private OrtSession enc;
    private OrtSession dec;
    private boolean loaded;
    /** 同时推理的窗口数（分片编解码的并行度）。 */
    private int par = 1;

    public int parallelWindows() {
        return Math.max(1, par);
    }

    /** 一窗对应多少采样点（播放器换窗口 seek 用）。 */
    public static int windowSamples() {
        return WIN;
    }

    public static int framesPerWindow() {
        return FRAMES_PER_WIN;
    }

    /** 相邻窗重叠采样数（30 帧 · 0.4 s），播放端交叉淡化用。 */
    /** 相邻两窗在输出时间轴上的步进（= WIN − OVERLAP）。播放/残差对齐必须用它。 */
    public static int windowStep() {
        return STEP;
    }

    public static int overlapSamples() {
        return OVERLAP;
    }

    /** 一窗步进采样数（整窗去掉 30 帧重叠）。 */
    public static int hopSamples() {
        return STEP;
    }

    public interface Progress {
        void onProgress(String msg);
    }

    public NeuralCodec(Context ctx) {
        this.app = ctx == null ? null : ctx.getApplicationContext();
    }

    public synchronized boolean isLoaded() {
        return loaded;
    }

    public synchronized void load(Progress p) throws Exception {
        if (loaded) return;
        File dir = new File(app.getFilesDir(), "models");
        if (!dir.exists() && !dir.mkdirs()) throw new IOException("无法创建模型目录");
        File encFile = new File(dir, "encodec_enc.onnx");
        File decFile = new File(dir, "encodec_dec.onnx");
        copyAsset("encodec_enc.onnx", encFile, p);
        copyAsset("encodec_dec.onnx", decFile, p);
        loadModels(encFile, decFile, p);
    }

    /** 直接按文件路径加载（桌面测试与 Android 共用同一段推理代码）。 */
    public synchronized void loadModels(File encFile, File decFile, Progress p) throws Exception {
        if (loaded) return;
        if (p != null) p.onProgress("初始化推理引擎…");
        env = OrtEnvironment.getEnvironment();
        OrtSession.SessionOptions o = new OrtSession.SessionOptions();
        int cores = Runtime.getRuntime().availableProcessors();
        // 分片并行数 × 单窗内部并行数 ≈ 核数：既不空转也不互相抢核
        // 手机 8 核：4 窗并行 × 2 线程；小核机：2 窗 × 2 线程
        par = Math.max(2, Math.min(4, cores / 2));
        int intra = Math.max(2, Math.min(4, cores / par));
        o.setIntraOpNumThreads(intra);
        o.setInterOpNumThreads(1);
        o.setExecutionMode(OrtSession.SessionOptions.ExecutionMode.SEQUENTIAL);
        o.setOptimizationLevel(OrtSession.SessionOptions.OptLevel.ALL_OPT);
        o.setMemoryPatternOptimization(true);
        String ep = "CPU×" + intra;
        // 先试 NNAPI（部分机型能走 NPU/DSP，编码快数倍）；图不支持会自动回落到 CPU
        OrtSession e2 = null, d2 = null;
        try {
            OrtSession.SessionOptions no = new OrtSession.SessionOptions();
            no.addNnapi();
            no.setIntraOpNumThreads(intra);
            e2 = env.createSession(encFile.getAbsolutePath(), no);
            d2 = env.createSession(decFile.getAbsolutePath(), no);
        } catch (Throwable t) {
            e2 = null;
            d2 = null;
        }
        if (e2 != null && d2 != null) {
            enc = e2;
            dec = d2;
            ep = "NNAPI 加速";
        } else {
            enc = env.createSession(encFile.getAbsolutePath(), o);
            dec = env.createSession(decFile.getAbsolutePath(), o);
        }
        executor = ep;
        loaded = true;
        if (p != null) p.onProgress("模型就绪（" + cores + " 核 · " + ep + "）");
    }

    /** 计算编码前增益，把整体响度拉到模型训练时的量级。 */
    public static float gainFor(float[] pcm) {
        double sum = 0;
        for (float v : pcm) sum += (double) v * v;
        double rms = Math.sqrt(sum / Math.max(1, pcm.length));
        if (rms < 1e-6) return 1f;
        float g = (float) (TARGET_RMS / rms);
        return Math.max(0.05f, Math.min(40f, g));
    }

    /** 编码。返回 [NQ][frames]，码值 0..1023。 */
    public int[][] encode(float[] pcm, Progress cb) throws Exception {
        if (!loaded) throw new IllegalStateException("模型未加载");
        final int total = pcm.length;
        final int windows = Math.max(1, (int) Math.ceil((double) Math.max(0, total - OVERLAP) / STEP));
        silentCount = new java.util.concurrent.atomic.AtomicInteger(0);

        // 第 0 窗必须先跑：级数/帧数只有跑完才知道，后面的分片按它定形状
        final int[][][] segs = new int[windows][][];
        segs[0] = encodeWindow(pcm, 0, total);
        final int nq = segs[0].length;
        final java.util.concurrent.atomic.AtomicInteger done =
                new java.util.concurrent.atomic.AtomicInteger(1);

        if (windows > 1) {
            int par = Math.max(1, Math.min(parallelWindows(), windows - 1));
            if (par > 1) {
                java.util.concurrent.ExecutorService pool =
                        java.util.concurrent.Executors.newFixedThreadPool(par);
                try {
                    java.util.List<java.util.concurrent.Future<?>> fs = new java.util.ArrayList<>();
                    for (int i = 1; i < windows; i++) {
                        final int idx = i;
                        fs.add(pool.submit(() -> {
                            segs[idx] = encodeWindow(pcm, idx, total);
                            int d = done.incrementAndGet();
                            if (cb != null) cb.onProgress("神经编码 " + d + "/" + windows + " 窗 · " + par + " 路并行");
                            return null;
                        }));
                    }
                    for (java.util.concurrent.Future<?> f : fs) f.get();
                } finally {
                    pool.shutdownNow();
                }
            } else {
                for (int i = 1; i < windows; i++) {
                    segs[i] = encodeWindow(pcm, i, total);
                    if (cb != null) cb.onProgress("神经编码 " + (i + 1) + "/" + windows + " 窗");
                }
            }
        }

        int written = 0;
        for (int i = 0; i < windows; i++) written += segs[i][0].length;
        lastSilentWindows = silentCount == null ? 0 : silentCount.get();
        int[][] res = new int[nq][written];
        int at = 0;
        for (int i = 0; i < windows; i++) {
            int take = segs[i][0].length;
            for (int q = 0; q < nq; q++) System.arraycopy(segs[i][q], 0, res[q], at, take);
            at += take;
        }
        return res;
    }

    /** 编一窗，返回已去掉重叠前段的 [级][帧]。 */
    private int[][] encodeWindow(float[] pcm, int i, int total) throws Exception {
        int from = i * STEP;
        int valid = Math.max(0, Math.min(WIN, total - from));
        float[] buf = new float[WIN];
        System.arraycopy(pcm, from, buf, 0, valid);

        // 探测：整窗能量低到听不见（约 −75 dBFS）就不跑模型，直接给全零码。
        // 解码端识别"全零码窗"同样跳过推理，前后两趟都省。
        float peak = 0f;
        for (int k = 0; k < valid; k++) {
            float v = Math.abs(buf[k]);
            if (v > peak) peak = v;
        }
        int keepFrames = (int) Math.ceil(valid / (double) HOP);
        if (keepFrames > FRAMES_PER_WIN) keepFrames = FRAMES_PER_WIN;
        if (peak < 0.00018f) {                 // ≈ −75 dBFS，12800 采样/秒以下
            java.util.concurrent.atomic.AtomicInteger c = silentCount;
            if (c != null) c.incrementAndGet();
            return new int[NQ][keepFrames];
        }

        long[] shape = {1, 1, WIN};
        try (OnnxTensor t = OnnxTensor.createTensor(env, FloatBuffer.wrap(buf), shape);
             OrtSession.Result r = enc.run(Collections.singletonMap("wav", t))) {
            long[][][] c = (long[][][]) r.get(0).getValue();     // [1][32][750]
            int nq = c[0].length, frames = c[0][0].length;
            // 整窗保留（含与前后窗重叠的 30 帧）。解码端靠重叠段交叉淡化消接缝，
            // 丢掉重叠段会让解码器失去左侧上下文，10 s 之后整段崩掉。
            int keep = (int) Math.ceil(valid / (double) HOP);
            if (keep > frames) keep = frames;
            int[][] seg = new int[nq][keep];
            for (int q = 0; q < nq; q++)
                for (int f = 0; f < keep; f++)
                    seg[q][f] = (int) c[0][q][f];     // ONNX 出来是 long[]，必须逐元素转 int[]
            return seg;
        }
    }

    public String executor() {
        return executor;
    }

    public int lastSilentWindows() {
        return lastSilentWindows;
    }

    public int windowCount(int frames) {
        return Math.max(1, (frames + FRAMES_PER_WIN - 1) / FRAMES_PER_WIN);
    }

    /**
     * 只解一窗（750 帧 → 240000 采样）。流式播放靠它逐块取数据，
     * 内存里永远只有一窗的 PCM，不会把整首歌解完。
     *
     * @param codes 长度 k*frames，按 [级][帧] 排列（与 NeuralContainer 一致）
     */
    public float[] decodeWindow(int[] codes, int k, int frames, int w) throws Exception {
        if (!loaded) throw new IllegalStateException("模型未加载");
        int nq = k;
        int start = w * FRAMES_PER_WIN;
        int n = Math.min(FRAMES_PER_WIN, frames - start);
        if (n <= 0) return new float[0];
        if (nq <= 0) nq = 1;

        // 全零码 = 编码端判定为静音的窗，直接给静音，不跑模型
        boolean allZero = true;
        int checked = 0;
        for (int q = 0; q < k && allZero; q++) {
            for (int f = 0; f < n; f++) {
                if (codes[q * frames + start + f] != 0) {
                    allZero = false;
                    break;
                }
                checked++;
            }
        }
        if (allZero && checked > 0) return new float[FRAMES_PER_WIN * HOP];

        long[] flat = new long[NQ * FRAMES_PER_WIN];
        java.util.Arrays.fill(flat, PAD_CODE);           // 未用到的级 → 零向量
        int use = Math.min(k, NQ);
        for (int q = 0; q < use; q++)
            for (int f = 0; f < n; f++) flat[q * FRAMES_PER_WIN + f] = codes[q * frames + start + f];

        long[] shape = {1, NQ, FRAMES_PER_WIN};
        float[] out = new float[FRAMES_PER_WIN * HOP];      // 始终返回整窗，尾巴留给交叉淡化
        try (OnnxTensor t = OnnxTensor.createTensor(env, LongBuffer.wrap(flat), shape);
             OrtSession.Result r = dec.run(Collections.singletonMap("codes", t))) {
            float[] seg = ((float[][][]) r.get(0).getValue())[0][0];
            System.arraycopy(seg, 0, out, 0, Math.min(out.length, seg.length));
        }
        return out;
    }

    /** 兼容旧调用：按 [级][帧] 的二维码表。 */
    public float[] decodeWindow(int[][] codes, int k, int w) throws Exception {
        int frames = codes[0].length;
        int[] flat = new int[codes.length * frames];
        for (int q = 0; q < codes.length; q++) System.arraycopy(codes[q], 0, flat, q * frames, frames);
        return decodeWindow(flat, k, frames, w);
    }

    /** 解码前 K 级码本，返回 24 kHz 单声道波形（整首，仅用于导出/回归）。 */
    public float[] decode(int[] codes, int k, int frames, Progress cb) throws Exception {
        int windows = windowCount(frames);
        final float[][] segs = new float[windows][];
        int par = Math.max(1, Math.min(parallelWindows(), windows));
        if (par > 1) {
            java.util.concurrent.ExecutorService pool =
                    java.util.concurrent.Executors.newFixedThreadPool(par);
            final java.util.concurrent.atomic.AtomicInteger done =
                    new java.util.concurrent.atomic.AtomicInteger(0);
            try {
                java.util.List<java.util.concurrent.Future<?>> fs = new java.util.ArrayList<>();
                for (int w = 0; w < windows; w++) {
                    final int idx = w;
                    fs.add(pool.submit(() -> {
                        segs[idx] = decodeWindow(codes, k, frames, idx);
                        int d = done.incrementAndGet();
                        if (cb != null) cb.onProgress("神经解码 " + d + "/" + windows + " 窗 · " + par + " 路并行");
                        return null;
                    }));
                }
                for (java.util.concurrent.Future<?> f : fs) f.get();
            } finally {
                pool.shutdownNow();
            }
        } else {
            for (int w = 0; w < windows; w++) {
                segs[w] = decodeWindow(codes, k, frames, w);
                if (cb != null) cb.onProgress("神经解码 " + (w + 1) + "/" + windows + " 窗");
            }
        }

        int total = frames * HOP;
        float[] out = new float[total];
        float[] carry = null;
        for (int w = 0; w < windows; w++) {
            float[] seg = segs[w];
            if (seg == null || seg.length == 0) continue;
            int at = w * STEP;
            int len = Math.min(seg.length, Math.max(0, total - at));
            if (len <= 0) break;
            if (carry != null && len >= OVERLAP) {
                for (int i = 0; i < OVERLAP; i++) {
                    float t = (i + 1) / (float) OVERLAP;
                    seg[i] = carry[i] * (1f - t) + seg[i] * t;
                }
            }
            int to = (w == windows - 1) ? len : Math.max(0, len - OVERLAP);
            System.arraycopy(seg, 0, out, at, to);
            if (w != windows - 1 && len >= OVERLAP) {
                carry = new float[OVERLAP];
                System.arraycopy(seg, len - OVERLAP, carry, 0, OVERLAP);
            }
        }
        return out;
    }

    public float[] decode(int[][] codes, int k, Progress cb) throws Exception {
        int frames = codes[0].length;
        int[] flat = new int[codes.length * frames];
        for (int q = 0; q < codes.length; q++) System.arraycopy(codes[q], 0, flat, q * frames, frames);
        return decode(flat, k, frames, cb);
    }

    private void copyAsset(String name, File dst, Progress p) throws IOException {
        AssetManager am = app.getAssets();
        long srcLen = -1;
        try (InputStream in = am.open(name)) {
            srcLen = in.available();
        } catch (IOException ignored) {
        }
        if (dst.exists() && dst.length() > 1_000_000) return;   // 已拷贝过
        if (p != null) p.onProgress("首次运行：解压模型 " + name + " …");
        try (InputStream in = am.open(name); FileOutputStream out = new FileOutputStream(dst)) {
            byte[] buf = new byte[1 << 16];
            long done = 0;
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
                done += n;
                if (p != null && srcLen > 0) p.onProgress("解压模型 " + name + " " + (done * 100 / srcLen) + "%");
            }
        }
    }

    public synchronized Map<String, String> info() {
        Map<String, String> m = new HashMap<>();
        if (enc != null) m.put("enc", enc.getInputNames().toString());
        return m;
    }

    @Override
    public synchronized void close() {
        try {
            if (enc != null) enc.close();
            if (dec != null) dec.close();
        } catch (Exception ignored) {
        }
        enc = dec = null;
        loaded = false;
    }
}
