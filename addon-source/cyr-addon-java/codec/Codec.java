package com.cyril.codec;

import java.io.ByteArrayOutputStream;
import java.util.zip.CRC32;
import java.util.zip.Deflater;
import java.util.zip.Inflater;

/**
 * CyrilCodec v0.1 —— 变换域 + 增益/形状 + 残差向量量化(RVQ) + zlib 熵编码。
 *
 * 每帧：sqrt-hann 加窗 → FFT(1024) → 按梅尔带划分 → 带内每 8 个实/虚部组成一个块 →
 * 块增益(6bit 对数) + 归一化形状做多级 RVQ(每级 6bit 索引) → 位打包 → Deflater。
 * 解码：反量化 → IFFT → 加窗 → 重叠相加（归一化按 hop 周期的窗平方和）。
 */
public final class Codec {
    public static final int FFT_SIZE = 1024;
    public static final int HOP = 512;
    public static final int DIM = 8;
    public static final int K = 64;
    public static final int STAGES = 5;
    public static final int VERSION = 1;

    public static final int PRESET_STANDARD = 0;
    public static final int PRESET_HQ = 1;
    public static final int PRESET_COMPACT = 2;

    public interface Progress { void onProgress(float p, String msg); }

    public static final class Decoded {
        public short[] pcm;
        public int sampleRate;
        public int channels;
        public long bytes;
        public int frames;
    }

    private Codec() {}

    // ---------------- 频带规划 ----------------
    public static final class Plan {
        public int bands;
        public int[] start, end, stages, blocks;
        public float[] win;
        public float[] norm;
        public int totalBlocks;
    }

    public static Plan plan(int sampleRate, int preset) {
        Plan p = new Plan();
        int bins = FFT_SIZE / 2;
        double nyq = sampleRate / 2.0;
        int bandCount = 32;
        double mMin = mel(0), mMax = mel(Math.min(nyq, 20000));
        int[] edges = new int[bandCount + 1];
        for (int i = 0; i <= bandCount; i++) {
            double m = mMin + (mMax - mMin) * i / bandCount;
            edges[i] = (int) Math.round(imel(m) / nyq * bins);
        }
        edges[0] = 0;
        edges[bandCount] = bins;
        for (int i = 1; i <= bandCount; i++) if (edges[i] <= edges[i - 1]) edges[i] = edges[i - 1] + 1;

        int n = 0;
        for (int i = 0; i < bandCount; i++) if (edges[i] < edges[i + 1] && edges[i] < bins) n++;
        p.bands = n;
        p.start = new int[n];
        p.end = new int[n];
        p.stages = new int[n];
        p.blocks = new int[n];
        p.totalBlocks = 0;

        int idx = 0;
        for (int i = 0; i < bandCount; i++) {
            if (edges[i] >= edges[i + 1] || edges[i] >= bins) continue;
            int s = edges[i], e = Math.min(edges[i + 1], bins);
            p.start[idx] = s;
            p.end[idx] = e;
            double fc = (s + e) * 0.5 * (nyq / bins);
            int st;
            if (preset == PRESET_HQ) st = fc < 700 ? 5 : (fc < 3500 ? 4 : (fc < 12000 ? 3 : 2));
            else if (preset == PRESET_COMPACT) st = fc < 3000 ? 2 : 1;
            else st = fc < 700 ? 4 : (fc < 3500 ? 3 : (fc < 9000 ? 2 : 1));
            if (preset == PRESET_COMPACT && fc > 15000) st = 0;
            p.stages[idx] = st;
            int values = (e - s) * 2;
            p.blocks[idx] = (values + DIM - 1) / DIM;
            p.totalBlocks += p.blocks[idx];
            idx++;
        }

        p.win = new float[FFT_SIZE];
        for (int i = 0; i < FFT_SIZE; i++) {
            p.win[i] = (float) Math.sin(Math.PI * (i + 0.5) / FFT_SIZE);
        }
        p.norm = new float[HOP];
        for (int i = 0; i < HOP; i++) {
            double acc = 0;
            for (int k = -3; k <= 3; k++) {
                int pos = i - k * HOP;
                if (pos >= 0 && pos < FFT_SIZE) {
                    double w = p.win[pos];
                    acc += w * w;
                }
            }
            p.norm[i] = (float) (acc > 1e-6 ? 1.0 / acc : 1);
        }
        return p;
    }

    static double mel(double f) { return 2595.0 * Math.log10(1.0 + f / 700.0); }
    static double imel(double m) { return 700.0 * (Math.pow(10, m / 2595.0) - 1.0); }

    // ---------------- 编码 ----------------
    public static byte[] encode(short[] pcm, int channels, int sampleRate, int preset, Progress cb) {
        if (channels < 1) channels = 1;
        if (channels > 2) channels = 2;
        Plan plan = plan(sampleRate, preset);
        int perCh = pcm.length / channels;
        int frames = perCh / HOP + 2;

        if (cb != null) cb.onProgress(0.02f, "分析音频…");

        Fft fft = new Fft(FFT_SIZE);
        float[] re = new float[FFT_SIZE], im = new float[FFT_SIZE];
        float[] tmp = new float[DIM];

        // ---- 第一遍：抽样训练块 ----
        int want = 12000;
        float[][] pool = new float[want][];
        int collected = 0;
        int frameStep = Math.max(1, frames / 150);
        for (int f = 0; f < frames && collected < want; f += frameStep) {
            for (int c = 0; c < channels; c++) {
                loadFrame(pcm, channels, c, f * HOP, re, im, plan.win);
                fft.forward(re, im);
                for (int b = 0; b < plan.bands && collected < want; b++) {
                    if (plan.stages[b] == 0) continue;
                    int s = plan.start[b], e = plan.end[b];
                    int values = (e - s) * 2;
                    for (int blk = 0; blk * DIM < values && collected < want; blk++) {
                        float[] v = readBlock(re, im, s, values, blk);
                        float g = rms(v);
                        if (g < 1e-6f) continue;
                        for (int d = 0; d < DIM; d++) v[d] /= g;
                        pool[collected++] = v;
                    }
                }
            }
        }
        if (collected < 512) {
            int base = Math.max(collected, 1);
            for (int i = collected; i < 512; i++) pool[i] = pool[i % base].clone();
            collected = 512;
        }
        float[][] trainData = new float[collected][];
        System.arraycopy(pool, 0, trainData, 0, collected);

        if (cb != null) cb.onProgress(0.10f, "训练码本（" + collected + " 向量）…");
        float[][][] cbs = Rvq.train(trainData, STAGES, K, 6, 20261206L);

        // ---- 第二遍：逐帧编码 ----
        BitWriter bw = new BitWriter(1 << 20);
        for (int f = 0; f < frames; f++) {
            for (int c = 0; c < channels; c++) {
                loadFrame(pcm, channels, c, f * HOP, re, im, plan.win);
                fft.forward(re, im);
                for (int b = 0; b < plan.bands; b++) {
                    int st = plan.stages[b];
                    if (st == 0) continue;
                    int s = plan.start[b], e = plan.end[b];
                    int values = (e - s) * 2;
                    for (int blk = 0; blk < plan.blocks[b]; blk++) {
                        float[] v = readBlock(re, im, s, values, blk);
                        float g = rms(v);
                        bw.write(quantGain(g), 6);
                        if (g > 1e-6f) {
                            for (int d = 0; d < DIM; d++) v[d] /= g;
                            int[] idx = new int[STAGES];
                            Rvq.encode(v, cbs, st, idx, tmp);
                            for (int k = 0; k < st; k++) bw.write(idx[k], 6);
                        } else {
                            for (int k = 0; k < st; k++) bw.write(0, 6);
                        }
                    }
                }
            }
            if (cb != null && (f & 63) == 0) {
                cb.onProgress(0.18f + 0.62f * f / frames, "编码中… " + (int) (100f * f / frames) + "%");
            }
        }
        byte[] raw = bw.toByteArray();
        if (cb != null) cb.onProgress(0.82f, "zlib 压缩…");
        byte[] packed = deflate(raw);

        CRC32 crc = new CRC32();
        crc.update(packed);
        Container.Header h = new Container.Header();
        h.version = VERSION;
        h.preset = preset;
        h.sampleRate = sampleRate;
        h.channels = channels;
        h.frames = frames;
        h.fftSize = FFT_SIZE;
        h.hop = HOP;
        h.stages = STAGES;
        h.codebookSize = K;
        h.payloadLen = packed.length;
        h.pcmSamples = pcm.length;
        h.crc32 = (int) crc.getValue();
        h.codebooks = cbs;

        ByteArrayOutputStream out = new ByteArrayOutputStream(packed.length + 32768);
        Container.write(out, h, packed);
        if (cb != null) cb.onProgress(1f, "完成");
        return out.toByteArray();
    }

    // ---------------- 解码 ----------------
    public static Decoded decode(byte[] file, Progress cb) {
        Container.Parsed parsed = Container.read(file);
        Container.Header h = parsed.header;
        Plan plan = plan(h.sampleRate, h.preset);

        if (cb != null) cb.onProgress(0.03f, "校验并解压码流…");
        byte[] raw = inflate(parsed.payload);
        BitReader br = new BitReader(raw);

        Fft fft = new Fft(FFT_SIZE);
        int perCh = h.pcmSamples / h.channels;
        int total = perCh + FFT_SIZE * 2;
        float[] acc = new float[total * h.channels];
        float[] re = new float[FFT_SIZE], im = new float[FFT_SIZE];
        float[] outBuf = new float[FFT_SIZE];
        float[][][] cbs = h.codebooks;

        for (int f = 0; f < h.frames; f++) {
            for (int c = 0; c < h.channels; c++) {
                java.util.Arrays.fill(re, 0);
                java.util.Arrays.fill(im, 0);
                for (int b = 0; b < plan.bands; b++) {
                    int st = plan.stages[b];
                    if (st == 0) continue;
                    int s = plan.start[b], e = plan.end[b];
                    int values = (e - s) * 2;
                    for (int blk = 0; blk < plan.blocks[b]; blk++) {
                        int gq = br.read(6);
                        float g = dequantGain(gq);
                        float[] v = new float[DIM];
                        if (st > 0) {
                            int[] idx = new int[STAGES];
                            for (int k = 0; k < st; k++) idx[k] = br.read(6);
                            Rvq.decode(idx, cbs, st, v);
                            // 码字重心会“缩水”，解码端把形状拉回单位 RMS，避免整体衰减
                            float nr = rms(v);
                            float k2 = nr > 1e-6f ? g / nr : 0;
                            for (int d = 0; d < DIM; d++) v[d] *= k2;
                        }
                        for (int d = 0; d < DIM; d++) {
                            int vi = blk * DIM + d;
                            if (vi >= values) break;
                            if (vi % 2 == 0) re[s + vi / 2] = v[d];
                            else im[s + vi / 2] = v[d];
                        }
                    }
                }
                // 补上厄米对称，否则 IFFT 的实部只有一半、且相位被破坏
                for (int k = 1; k < FFT_SIZE / 2; k++) {
                    re[FFT_SIZE - k] = re[k];
                    im[FFT_SIZE - k] = -im[k];
                }
                fft.inverse(re, im);
                for (int i = 0; i < FFT_SIZE; i++) outBuf[i] = re[i] * plan.win[i] * plan.norm[i % HOP];
                int base = c * total + f * HOP;
                for (int i = 0; i < FFT_SIZE; i++) {
                    int p = base + i;
                    if (p < acc.length) acc[p] += outBuf[i];
                }
            }
            if (cb != null && (f & 63) == 0) {
                cb.onProgress(0.05f + 0.9f * f / h.frames, "解码中… " + (int) (100f * f / h.frames) + "%");
            }
        }

        short[] pcm = new short[h.pcmSamples];
        for (int i = 0; i < perCh; i++) {
            for (int c = 0; c < h.channels; c++) {
                float v = acc[c * total + i] * 32767f;
                if (v > 32767) v = 32767;
                if (v < -32768) v = -32768;
                pcm[i * h.channels + c] = (short) v;
            }
        }
        Decoded d = new Decoded();
        d.pcm = pcm;
        d.sampleRate = h.sampleRate;
        d.channels = h.channels;
        d.bytes = file.length;
        d.frames = h.frames;
        if (cb != null) cb.onProgress(1f, "完成");
        return d;
    }

    // ---------------- 工具 ----------------
    static float[] readBlock(float[] re, float[] im, int s, int values, int blk) {
        float[] v = new float[DIM];
        for (int d = 0; d < DIM; d++) {
            int vi = blk * DIM + d;
            if (vi >= values) { v[d] = 0; continue; }
            v[d] = (vi % 2 == 0) ? re[s + vi / 2] : im[s + vi / 2];
        }
        return v;
    }

    static float rms(float[] v) {
        double s = 0;
        for (float x : v) s += x * x;
        return (float) Math.sqrt(s / v.length);
    }

    static int quantGain(float g) {
        double db = 20 * Math.log10(g + 1e-9);
        int q = (int) Math.round((db + 60) * 0.5);  // -60dB..+66dB，2dB 步进
        if (q < 0) q = 0;
        if (q > 63) q = 63;
        return q;
    }

    static float dequantGain(int q) {
        return (float) Math.pow(10, (q * 2.0 - 60) / 20.0);
    }

    static void loadFrame(short[] pcm, int channels, int ch, int start, float[] re, float[] im, float[] win) {
        int perCh = pcm.length / channels;
        for (int i = 0; i < FFT_SIZE; i++) {
            int p = start + i;
            float s = 0;
            if (p < perCh) s = pcm[p * channels + ch] / 32768f;
            re[i] = s * win[i];
            im[i] = 0;
        }
    }

    static byte[] deflate(byte[] data) {
        Deflater d = new Deflater(Deflater.BEST_SPEED);
        d.setInput(data);
        d.finish();
        ByteArrayOutputStream out = new ByteArrayOutputStream(data.length / 2 + 64);
        byte[] buf = new byte[8192];
        while (!d.finished()) {
            int n = d.deflate(buf);
            if (n <= 0) break;
            out.write(buf, 0, n);
        }
        d.end();
        return out.toByteArray();
    }

    static byte[] inflate(byte[] data) {
        Inflater inf = new Inflater();
        inf.setInput(data);
        ByteArrayOutputStream out = new ByteArrayOutputStream(data.length * 3 + 1024);
        byte[] buf = new byte[8192];
        try {
            while (!inf.finished()) {
                int n = inf.inflate(buf);
                if (n == 0) break;
                out.write(buf, 0, n);
            }
        } catch (Exception e) {
            throw new RuntimeException("zlib 解压失败", e);
        } finally {
            inf.end();
        }
        return out.toByteArray();
    }

    static final class BitWriter {
        byte[] buf;
        int pos, bit;

        BitWriter(int cap) { buf = new byte[cap]; }

        void write(int value, int nbits) {
            for (int i = 0; i < nbits; i++) {
                if ((value & (1 << i)) != 0) buf[pos] |= (byte) (1 << bit);
                if (++bit == 8) {
                    bit = 0;
                    pos++;
                    if (pos >= buf.length) {
                        byte[] nb = new byte[buf.length * 2];
                        System.arraycopy(buf, 0, nb, 0, buf.length);
                        buf = nb;
                    }
                }
            }
        }

        byte[] toByteArray() {
            byte[] r = new byte[bit == 0 ? pos : pos + 1];
            System.arraycopy(buf, 0, r, 0, r.length);
            return r;
        }
    }

    static final class BitReader {
        final byte[] buf;
        int pos, bit;

        BitReader(byte[] b) { buf = b; }

        int read(int nbits) {
            int v = 0;
            for (int i = 0; i < nbits; i++) {
                if (pos >= buf.length) return v;
                if ((buf[pos] & (1 << bit)) != 0) v |= (1 << i);
                if (++bit == 8) { bit = 0; pos++; }
            }
            return v;
        }
    }
}
