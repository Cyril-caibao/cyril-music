package com.cyril.codec;

import java.io.ByteArrayOutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.zip.CRC32;
import java.util.zip.Deflater;
import java.util.zip.Inflater;

/**
 * .cyr V2 容器（神经码流）。
 *
 * <pre>
 * offset size 字段
 * 0      4    magic "CYR1"
 * 4      2    version (=2)
 * 6      2    flags   bit0=payload 使用 deflate
 * 8      2    preset  0/1/2 或任意
 * 10     4    sampleRate
 * 14     2    channels
 * 16     2    hop       模型每帧对应的采样点数（320）
 * 18     2    codebooks 实际写入的 RVQ 级数 K
 * 20     2    codebookSize 1024
 * 22     4    frameCount   T
 * 26     4    pcmSamples   原始 PCM 采样点数（单声道）
 * 30     4    payloadLen
 * 34     4    crc32       覆盖 payload 原始字节
 * 38     4    modelId     1 = EnCodec-24kHz
 * 42     4    gain        编码前施加的线性增益（float 位模式）
 * 46     2    reserved
 * 48     ...  payload: 每码 10bit 紧排，可选 deflate
 * </pre>
 *
 * 头固定 48 字节，与 V1 一致，便于共用读取逻辑。
 */
public final class NeuralContainer {
    public static final byte[] MAGIC = {'C', 'Y', 'R', '1'};
    public static final int HEADER_BYTES = 48;
    public static final int VERSION = 2;
    public static final int MODEL_ENCODEC24K = 1;

    public static final class Header {
        public int version, flags, preset, sampleRate, channels;
        public int hop, codebooks, codebookSize;
        public int frameCount, pcmSamples, payloadLen, crc32, modelId;
        public float gain = 1f;
        public int resDelay;
        public boolean gated;      // 细节层 AAC 的编码器延迟（采样），播放时跳过
        public String mediaExt;   // 高保真档的媒体扩展名

        public double durationSec() {
            return sampleRate > 0 ? (double) pcmSamples / sampleRate : 0;
        }

        public int bitrate() {
            double d = durationSec();
            return d > 0 ? (int) Math.round(payloadLen * 8 / d) : 0;
        }
    }

    public static final class Parsed {
        public Header header;
        public int[] codes;       // 长度 = codebooks * frameCount，按 [k][t] 排列
        public byte[] media;      // 高保真档：原始媒体字节（硬编码码流/容器）
        public int[] codesR;      // 立体声：右声道码流（codes 为左声道）
        public byte[] residual;   // 细节层：残差的 AAC 码流
        public float resGain = 1f; // 细节层归一化增益
    }

    /** flags bit1：payload 是整段媒体文件，不是 RVQ 码流。 */
    public static final int FLAG_HIFI = 2;
    /** flags bit2：码流后面挂着一段 AAC 残差（细节层）。 */
    public static final int FLAG_RESIDUAL = 4;
    /** 残差段是感知门控的精确差值（Gated），不是 AAC。 */
    public static final int FLAG_GATED = 8;

    /**
     * 高保真档：把一段完整媒体文件（m4a / mp3 / flac …）装进 .cyr。
     * payload = [8 字节扩展名][4 字节长度][媒体字节]。
     */
    public static byte[] writeHiFi(byte[] media, String ext, int sampleRate, int channels, int pcmSamples) {
        byte[] e = new byte[8];
        String s = ext == null ? "" : ext.toLowerCase();
        for (int i = 0; i < s.length() && i < 8; i++) e[i] = (byte) s.charAt(i);

        ByteBuffer payload = ByteBuffer.allocate(12 + media.length).order(ByteOrder.LITTLE_ENDIAN);
        payload.put(e);
        payload.putInt(media.length);
        payload.put(media);
        byte[] pay = payload.array();

        Header h = new Header();
        h.flags = FLAG_HIFI;
        h.preset = 0;
        h.sampleRate = sampleRate > 0 ? sampleRate : 44100;
        h.channels = channels > 0 ? channels : 2;
        h.hop = 0;
        h.codebooks = 0;
        h.codebookSize = 0;
        h.frameCount = 0;
        h.pcmSamples = Math.max(0, pcmSamples);
        h.payloadLen = pay.length;
        h.modelId = 0;
        h.gain = 1f;

        CRC32 crc = new CRC32();
        crc.update(pay, 0, pay.length);
        h.crc32 = (int) crc.getValue();

        ByteBuffer b = ByteBuffer.allocate(HEADER_BYTES).order(ByteOrder.LITTLE_ENDIAN);
        b.put(MAGIC);
        b.putShort((short) VERSION);
        b.putShort((short) h.flags);
        b.putShort((short) h.preset);
        b.putInt(h.sampleRate);
        b.putShort((short) h.channels);
        b.putShort((short) h.hop);
        b.putShort((short) h.codebooks);
        b.putShort((short) h.codebookSize);
        b.putInt(h.frameCount);
        b.putInt(h.pcmSamples);
        b.putInt(h.payloadLen);
        b.putInt(h.crc32);
        b.putInt(h.modelId);
        b.putInt(Float.floatToIntBits(h.gain));
        b.putShort((short) Math.min(65535, Math.max(0, h.resDelay)));

        ByteArrayOutputStream out = new ByteArrayOutputStream(HEADER_BYTES + pay.length);
        out.write(b.array(), 0, HEADER_BYTES);
        out.write(pay, 0, pay.length);
        return out.toByteArray();
    }

    private NeuralContainer() {}

    public static byte[] write(Header h, int[] codes) {
        return write(h, codes, null, null, 1f);
    }

    /**
     * @param codesR   立体声右声道（null = 单声道）
     * @param residual 残差 AAC 字节（null = 不带细节层）
     * @param resGain  残差归一化增益
     */
    public static byte[] write(Header h, int[] codes, int[] codesR, byte[] residual, float resGain) {
        byte[] rawL = pack10(codes);
        byte[] raw = rawL;
        if (codesR != null) {
            byte[] rawR = pack10(codesR);
            raw = new byte[rawL.length + rawR.length];
            System.arraycopy(rawL, 0, raw, 0, rawL.length);
            System.arraycopy(rawR, 0, raw, rawL.length, rawR.length);
        }

        byte[] payload;
        int extra = 0;
        if (residual != null) {
            // 残差是已压缩数据，再 deflate 没意义，直接紧排
            ByteBuffer bb = ByteBuffer.allocate(raw.length + 8 + residual.length).order(ByteOrder.LITTLE_ENDIAN);
            bb.put(raw);
            bb.putInt(residual.length);
            bb.putInt(Float.floatToIntBits(resGain));
            bb.put(residual);
            payload = bb.array();
            extra = FLAG_RESIDUAL | (h.gated ? FLAG_GATED : 0);
            h.flags = extra;
        } else {
            byte[] z = deflate(raw);
            boolean useZ = z.length < raw.length;
            payload = useZ ? z : raw;
            h.flags = (useZ ? 1 : 0) | extra;
        }
        h.payloadLen = payload.length;

        CRC32 crc = new CRC32();
        crc.update(payload, 0, payload.length);
        h.crc32 = (int) crc.getValue();

        ByteBuffer b = ByteBuffer.allocate(HEADER_BYTES).order(ByteOrder.LITTLE_ENDIAN);
        b.put(MAGIC);
        b.putShort((short) VERSION);
        b.putShort((short) h.flags);
        b.putShort((short) h.preset);
        b.putInt(h.sampleRate);
        b.putShort((short) h.channels);
        b.putShort((short) h.hop);
        b.putShort((short) h.codebooks);
        b.putShort((short) h.codebookSize);
        b.putInt(h.frameCount);
        b.putInt(h.pcmSamples);
        b.putInt(h.payloadLen);
        b.putInt(h.crc32);
        b.putInt(h.modelId);
        b.putInt(Float.floatToIntBits(h.gain));
        b.putShort((short) Math.min(65535, Math.max(0, h.resDelay)));

        ByteArrayOutputStream out = new ByteArrayOutputStream(HEADER_BYTES + payload.length);
        out.write(b.array(), 0, HEADER_BYTES);
        out.write(payload, 0, payload.length);
        return out.toByteArray();
    }

    public static Parsed read(byte[] all) {
        if (all.length < HEADER_BYTES) throw new IllegalArgumentException("文件过短，不是 .cyr");
        for (int i = 0; i < 4; i++) if (all[i] != MAGIC[i]) throw new IllegalArgumentException("magic 不匹配");
        ByteBuffer b = ByteBuffer.wrap(all).order(ByteOrder.LITTLE_ENDIAN);
        b.position(4);
        Parsed p = new Parsed();
        Header h = new Header();
        h.version = b.getShort() & 0xffff;
        h.flags = b.getShort() & 0xffff;
        h.preset = b.getShort() & 0xffff;
        h.sampleRate = b.getInt();
        h.channels = b.getShort() & 0xffff;
        h.hop = b.getShort() & 0xffff;
        h.codebooks = b.getShort() & 0xffff;
        h.codebookSize = b.getShort() & 0xffff;
        h.frameCount = b.getInt();
        h.pcmSamples = b.getInt();
        h.payloadLen = b.getInt();
        h.crc32 = b.getInt();
        h.modelId = b.getInt();
        h.gain = Float.intBitsToFloat(b.getInt());
        h.resDelay = b.getShort() & 0xffff;
        if (h.version != VERSION) throw new IllegalArgumentException("不是 V2 容器 (version=" + h.version + ")");
        if (h.payloadLen <= 0 || HEADER_BYTES + h.payloadLen > all.length) throw new IllegalArgumentException("码流长度异常");

        byte[] payload = new byte[h.payloadLen];
        System.arraycopy(all, HEADER_BYTES, payload, 0, h.payloadLen);
        CRC32 crc = new CRC32();
        crc.update(payload, 0, payload.length);
        if ((int) crc.getValue() != h.crc32) throw new IllegalArgumentException("CRC32 校验失败，文件可能损坏");

        byte[] raw = (h.flags & 1) != 0 ? inflate(payload) : payload;
        p.header = h;
        if ((h.flags & FLAG_HIFI) != 0) {
            if (raw.length < 12) throw new IllegalArgumentException("高保真载荷过短");
            int len = ByteBuffer.wrap(raw, 8, 4).order(ByteOrder.LITTLE_ENDIAN).getInt();
            if (len <= 0 || 12 + len > raw.length) throw new IllegalArgumentException("高保真载荷长度异常");
            StringBuilder sb = new StringBuilder(8);
            for (int i = 0; i < 8 && raw[i] != 0; i++) sb.append((char) (raw[i] & 0xff));
            h.mediaExt = sb.toString();
            p.media = new byte[len];
            System.arraycopy(raw, 12, p.media, 0, len);
            return p;
        }
        int n = h.codebooks * h.frameCount;
        int chn = h.channels >= 2 ? 2 : 1;
        int per = (int) (((long) n * 10 + 7) / 8);
        int codesBytes = per * chn;
        if ((h.flags & FLAG_RESIDUAL) != 0) {
            if (raw.length < codesBytes + 8) throw new IllegalArgumentException("残差段长度异常");
            ByteBuffer rb = ByteBuffer.wrap(raw).order(ByteOrder.LITTLE_ENDIAN);
            int resLen = rb.getInt(codesBytes);
            p.resGain = Float.intBitsToFloat(rb.getInt(codesBytes + 4));
            if (resLen <= 0 || codesBytes + 8 + resLen > raw.length)
                throw new IllegalArgumentException("残差段长度异常");
            p.residual = new byte[resLen];
            System.arraycopy(raw, codesBytes + 8, p.residual, 0, resLen);
        }
        if (raw.length * 8 < n * chn * 10) throw new IllegalArgumentException("码流不足以解出 " + n + " 个码");
        p.header = h;
        p.codes = unpack10(raw, n);
        if (chn == 2) p.codesR = unpack10(java.util.Arrays.copyOfRange(raw, per, per * 2), n);
        return p;
    }

    /** 10 bit 码按位紧排，低位在前。 */
    static byte[] pack10(int[] v) {
        byte[] out = new byte[(int) (((long) v.length * 10 + 7) / 8)];
        long pos = 0;
        for (int value : v) {
            for (int b = 0; b < 10; b++) {
                if (((value >>> b) & 1) != 0) out[(int) (pos >>> 3)] |= (byte) (1 << (pos & 7));
                pos++;
            }
        }
        return out;
    }

    static int[] unpack10(byte[] src, int n) {
        int[] out = new int[n];
        long pos = 0;
        for (int i = 0; i < n; i++) {
            int v = 0;
            for (int b = 0; b < 10; b++) {
                int bit = (src[(int) (pos >>> 3)] >>> (pos & 7)) & 1;
                v |= bit << b;
                pos++;
            }
            out[i] = v;
        }
        return out;
    }

    private static byte[] deflate(byte[] in) {
        Deflater d = new Deflater(Deflater.BEST_COMPRESSION);
        d.setInput(in);
        d.finish();
        ByteArrayOutputStream bos = new ByteArrayOutputStream(in.length);
        byte[] buf = new byte[16384];
        while (!d.finished()) {
            int k = d.deflate(buf);
            bos.write(buf, 0, k);
            if (k == 0) break;
        }
        d.end();
        return bos.toByteArray();
    }

    private static byte[] inflate(byte[] in) {
        Inflater inf = new Inflater();
        inf.setInput(in);
        ByteArrayOutputStream bos = new ByteArrayOutputStream(in.length * 3);
        byte[] buf = new byte[16384];
        try {
            while (!inf.finished()) {
                int k = inf.inflate(buf);
                if (k == 0) {
                    if (inf.needsInput() || inf.needsDictionary()) break;
                }
                bos.write(buf, 0, k);
            }
        } catch (Exception e) {
            throw new IllegalArgumentException("解压失败: " + e.getMessage());
        } finally {
            inf.end();
        }
        return bos.toByteArray();
    }
}
