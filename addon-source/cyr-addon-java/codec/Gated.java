package com.cyril.codec;

import java.io.ByteArrayOutputStream;

/**
 * 感知门控残差（perceptual gated residual）。
 *
 * .cyr 只有这一个神经档：模型负责“听不清”的部分，听得见的修正量逐采样精确保留。
 *
 * 门限按 256 采样一块自适应：|误差| >= max(6, 0.035 × 本块源信号 RMS) 就算听得见。
 * 这个规则替代了早期“全曲取误差最大的 N%”——后者把比特全花在最响的段落（那里
 * 误差本来就被掩蔽），安静段落一点不补，最坏频带的误差只比信号低 12 dB，听起来
 * 就是一层沙。
 *
 * 码流布局（新格式）：
 *   u8 0xC7, u8 0x3A   标记（旧码流首字节高位必为 1，第二字节也必 >=0x80，不会撞车）
 *   varint n           样本数
 *   varint maskRawLen  掩码原始字节数 = (n+7)/8
 *   varint maskDefLen  掩码 deflate 后字节数
 *   bytes  mask        1 bit/采样
 *   之后每 256 采样一块：u8 k，然后块内每个保留点的 zigzag 差值做 Rice(k) 编码
 *   （高位在前的一元商 + k 位余数）。逐值 varint 的旧格式也仍然能解。
 */
public final class Gated {

    /** 每块样本数：门限与 Rice 参数都按块自适应。 */
    private static final int BLOCK = 256;
    /** 可听门限系数：误差超过本块信号 RMS 的 3.5%（约 -29 dB）就补。 */
    private static final double ALPHA = 0.035;
    /** 绝对门限下限：再小就是数值噪声，补了没意义，还白吃码率。 */
    private static final int ABS_FLOOR = 6;

    private static final byte M0 = (byte) 0xC7;
    private static final byte M1 = 0x3A;

    private Gated() {
    }

    public static final class Encoded {
        public byte[] data;
        public int kept;
        public int total;

        public double ratio() {
            return total <= 0 ? 0 : kept / (double) total;
        }
    }

    /**
     * @param src   原始 PCM（int16 域）
     * @param recon 神经重建 PCM（同一 int16 域，必须与播放端算出来的完全一致）
     */
    public static Encoded encode(int[] src, int[] recon) {
        int n = Math.min(src.length, recon.length);
        Encoded out = new Encoded();
        out.total = n;
        if (n <= 0) {
            out.data = new byte[]{M0, M1, 0};
            return out;
        }

        boolean[] keep = new boolean[n];
        int keptCount = 0;
        for (int b0 = 0; b0 < n; b0 += BLOCK) {
            int b1 = Math.min(n, b0 + BLOCK);
            double sum = 0;
            for (int i = b0; i < b1; i++) sum += (double) src[i] * src[i];
            double rms = Math.sqrt(sum / Math.max(1, b1 - b0));
            int thr = Math.max(ABS_FLOOR, (int) Math.ceil(ALPHA * rms));
            for (int i = b0; i < b1; i++) {
                if (Math.abs(src[i] - recon[i]) >= thr) {
                    keep[i] = true;
                    keptCount++;
                }
            }
        }
        out.kept = keptCount;

        byte[] bits = new byte[(n + 7) >> 3];
        for (int i = 0; i < n; i++) if (keep[i]) bits[i >> 3] |= (byte) (1 << (i & 7));
        byte[] packed = deflate(bits);

        ByteArrayOutputStream bo = new ByteArrayOutputStream(Math.max(64, keptCount * 2 + packed.length + 16));
        bo.write(M0);
        bo.write(M1);
        writeVarint(bo, n);
        writeVarint(bo, bits.length);
        writeVarint(bo, packed.length);
        bo.write(packed, 0, packed.length);

        BitWriter bw = new BitWriter(bo);
        for (int b0 = 0; b0 < n; b0 += BLOCK) {
            int b1 = Math.min(n, b0 + BLOCK);
            int k = bestK(src, recon, keep, b0, b1);
            bw.writeByte(k);
            for (int i = b0; i < b1; i++) {
                if (!keep[i]) continue;
                int zz = zigzag(src[i] - recon[i]);
                int q = zz >>> k;
                for (int j = 0; j < q; j++) bw.bit(1);
                bw.bit(0);
                if (k > 0) bw.bits(zz & ((1 << k) - 1), k);
            }
        }
        bw.flush();

        out.data = bo.toByteArray();
        return out;
    }

    private static int bestK(int[] src, int[] recon, boolean[] keep, int b0, int b1) {
        int best = 8;
        long bestCost = Long.MAX_VALUE;
        for (int k = 0; k <= 15; k++) {
            long cost = 0;
            boolean ok = true;
            for (int i = b0; i < b1; i++) {
                if (!keep[i]) continue;
                int zz = zigzag(src[i] - recon[i]);
                int q = zz >>> k;
                if (q > 48) {
                    ok = false;
                    break;
                }
                cost += q + 1L + k;
            }
            if (ok && cost < bestCost) {
                bestCost = cost;
                best = k;
            }
        }
        return best;
    }

    /** 解回长度 expect 的精确差值（未保留处为 0）。新旧两种码流都认。 */
    public static int[] decode(byte[] data, int expect) {
        int[] d = new int[Math.max(0, expect)];
        if (data == null || data.length < 3) return d;
        boolean v2 = (data[0] & 0xFF) == 0xC7 && (data[1] & 0xFF) == 0x3A;
        int[] pos = {v2 ? 2 : 0};
        int n = readVarint(data, pos);
        int rawLen = readVarint(data, pos);
        int packedLen = readVarint(data, pos);
        if (packedLen <= 0 || pos[0] + packedLen > data.length) return d;
        byte[] packed = new byte[packedLen];
        System.arraycopy(data, pos[0], packed, 0, packedLen);
        pos[0] += packedLen;
        byte[] bits = inflate(packed, rawLen);
        if (bits == null) return d;
        int len = Math.min(Math.min(n, d.length), bits.length * 8);

        if (!v2) {
            for (int i = 0; i < len; i++) {
                if ((bits[i >> 3] & (1 << (i & 7))) != 0 && pos[0] < data.length) {
                    d[i] = unzigzag(readVarint(data, pos));
                }
            }
            return d;
        }

        BitReader br = new BitReader(data, pos[0]);
        for (int b0 = 0; b0 < len; b0 += BLOCK) {
            int b1 = Math.min(len, b0 + BLOCK);
            int k = br.byteRead();
            if (k < 0 || k > 16) break;
            for (int i = b0; i < b1; i++) {
                if ((bits[i >> 3] & (1 << (i & 7))) == 0) continue;
                int q = 0;
                while (br.bitRead() == 1) {
                    if (++q > 64) return d;
                }
                int low = k == 0 ? 0 : br.bitsRead(k);
                d[i] = unzigzag((q << k) | low);
            }
        }
        return d;
    }

    public static int[] decode(byte[] data) {
        if (data == null || data.length < 2) return new int[0];
        boolean v2 = (data[0] & 0xFF) == 0xC7 && (data[1] & 0xFF) == 0x3A;
        int n = readVarint(data, new int[]{v2 ? 2 : 0});
        return decode(data, n);
    }

    // ---------------------------------------------------------------- 位流

    private static final class BitWriter {
        private final ByteArrayOutputStream out;
        private int acc;
        private int nbits;

        BitWriter(ByteArrayOutputStream out) {
            this.out = out;
        }

        void bit(int b) {
            acc = (acc << 1) | (b & 1);
            if (++nbits == 8) {
                out.write(acc);
                acc = 0;
                nbits = 0;
            }
        }

        void bits(int v, int k) {
            for (int i = k - 1; i >= 0; i--) bit((v >>> i) & 1);
        }

        void writeByte(int v) {
            if (nbits == 0) out.write(v & 0xFF);
            else bits(v & 0xFF, 8);
        }

        void flush() {
            while (nbits != 0) bit(0);
        }
    }

    private static final class BitReader {
        private final byte[] d;
        private int pos;
        private int acc;
        private int nbits;

        BitReader(byte[] d, int pos) {
            this.d = d;
            this.pos = pos;
        }

        int bitRead() {
            if (nbits == 0) {
                if (pos >= d.length) return 0;
                acc = d[pos++] & 0xFF;
                nbits = 8;
            }
            int b = (acc >>> 7) & 1;
            acc = (acc << 1) & 0xFF;
            nbits--;
            return b;
        }

        int bitsRead(int k) {
            int v = 0;
            for (int i = 0; i < k; i++) v = (v << 1) | bitRead();
            return v;
        }

        int byteRead() {
            if (nbits == 0) {
                if (pos >= d.length) return -1;
                return d[pos++] & 0xFF;
            }
            return bitsRead(8);
        }
    }

    // ---------------------------------------------------------------- 工具

    private static byte[] deflate(byte[] in) {
        java.util.zip.Deflater d = new java.util.zip.Deflater(9);
        try {
            d.setInput(in);
            d.finish();
            ByteArrayOutputStream bo = new ByteArrayOutputStream(Math.max(64, in.length / 8));
            byte[] buf = new byte[1 << 15];
            while (!d.finished()) {
                int n = d.deflate(buf);
                if (n <= 0) break;
                bo.write(buf, 0, n);
            }
            return bo.toByteArray();
        } catch (Throwable t) {
            return in;
        } finally {
            d.end();
        }
    }

    private static byte[] inflate(byte[] in, int rawLen) {
        if (rawLen <= 0) return null;
        java.util.zip.Inflater f = new java.util.zip.Inflater();
        try {
            f.setInput(in);
            byte[] out = new byte[rawLen];
            int off = 0;
            while (off < rawLen) {
                int n = f.inflate(out, off, rawLen - off);
                if (n <= 0) break;
                off += n;
            }
            if (off < rawLen) {
                byte[] cut = new byte[off];
                System.arraycopy(out, 0, cut, 0, off);
                return cut;
            }
            return out;
        } catch (Throwable t) {
            return null;
        } finally {
            f.end();
        }
    }

    private static int zigzag(int v) {
        return (v << 1) ^ (v >> 31);
    }

    private static int unzigzag(int v) {
        return (v >>> 1) ^ -(v & 1);
    }

    private static void writeVarint(ByteArrayOutputStream bo, int value) {
        int v = value;
        while ((v & ~0x7F) != 0) {
            bo.write((v & 0x7F) | 0x80);
            v >>>= 7;
        }
        bo.write(v);
    }

    private static int readVarint(byte[] b, int[] pos) {
        int v = 0, shift = 0;
        while (pos[0] < b.length) {
            int x = b[pos[0]++] & 0xFF;
            v |= (x & 0x7F) << shift;
            if ((x & 0x80) == 0) break;
            shift += 7;
            if (shift > 28) break;
        }
        return v;
    }
}
