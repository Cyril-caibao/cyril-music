package com.cyril.codec;

import java.io.ByteArrayOutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * .cyr 容器：Header + 码本 + zlib 码流。
 * 所有整数小端序；CRC32 覆盖压缩后的码流字节。
 */
public final class Container {
    public static final byte[] MAGIC = {'C', 'Y', 'R', '1'};
    public static final int HEADER_BYTES = 48;

    public static final class Header {
        public int version, preset, sampleRate, channels, frames;
        public int fftSize, hop, stages, codebookSize;
        public int payloadLen, pcmSamples, crc32, modelId, codebookBytes;
        public float[][][] codebooks;

        public double durationSec() {
            return sampleRate > 0 ? (double) (pcmSamples / Math.max(1, channels)) / sampleRate : 0;
        }

        public int bitrate() {
            double d = durationSec();
            return d > 0 ? (int) Math.round(payloadLen * 8 / d) : 0;
        }
    }

    public static final class Parsed {
        public Header header;
        public byte[] payload;
        public byte[] raw;
    }

    private Container() {}

    public static void write(ByteArrayOutputStream out, Header h, byte[] payload) {
        byte[] cb = packCodebooks(h.codebooks, h.stages, h.codebookSize);
        h.codebookBytes = cb.length;
        ByteBuffer b = ByteBuffer.allocate(HEADER_BYTES).order(ByteOrder.LITTLE_ENDIAN);
        b.put(MAGIC);
        b.putShort((short) h.version);
        b.putShort((short) h.preset);
        b.putInt(h.sampleRate);
        b.putShort((short) h.channels);
        b.putShort((short) h.fftSize);
        b.putShort((short) h.hop);
        b.putShort((short) h.stages);
        b.putShort((short) h.codebookSize);
        b.putShort((short) 0);
        b.putInt(h.frames);
        b.putInt(h.pcmSamples);
        b.putInt(payload.length);
        b.putInt(h.crc32);
        b.putInt(h.modelId);
        b.putInt(cb.length);
        out.write(b.array(), 0, HEADER_BYTES);
        out.write(cb, 0, cb.length);
        out.write(payload, 0, payload.length);
    }

    public static Parsed read(byte[] file) {
        if (file == null || file.length < HEADER_BYTES) throw new IllegalArgumentException("文件太小，不是 .cyr");
        ByteBuffer b = ByteBuffer.wrap(file).order(ByteOrder.LITTLE_ENDIAN);
        for (int i = 0; i < 4; i++) {
            if (file[i] != MAGIC[i]) throw new IllegalArgumentException("不是 CyrilCodec 文件（magic 不匹配）");
        }
        Header h = new Header();
        b.position(4);
        h.version = b.getShort() & 0xffff;
        h.preset = b.getShort() & 0xffff;
        h.sampleRate = b.getInt();
        h.channels = b.getShort() & 0xffff;
        h.fftSize = b.getShort() & 0xffff;
        h.hop = b.getShort() & 0xffff;
        h.stages = b.getShort() & 0xffff;
        h.codebookSize = b.getShort() & 0xffff;
        b.getShort();
        h.frames = b.getInt();
        h.pcmSamples = b.getInt();
        h.payloadLen = b.getInt();
        h.crc32 = b.getInt();
        h.modelId = b.getInt();
        h.codebookBytes = b.getInt();

        int off = HEADER_BYTES;
        if (off + h.codebookBytes > file.length) throw new IllegalArgumentException("码本区越界，文件损坏");
        h.codebooks = unpackCodebooks(file, off, h.stages, h.codebookSize);
        off += h.codebookBytes;
        if (off + h.payloadLen > file.length) throw new IllegalArgumentException("码流越界，文件损坏");
        byte[] payload = new byte[h.payloadLen];
        System.arraycopy(file, off, payload, 0, h.payloadLen);

        java.util.zip.CRC32 crc = new java.util.zip.CRC32();
        crc.update(payload);
        if ((int) crc.getValue() != h.crc32) throw new IllegalArgumentException("CRC32 校验失败，文件损坏");

        Parsed p = new Parsed();
        p.header = h;
        p.payload = payload;
        p.raw = file;
        return p;
    }

    static byte[] packCodebooks(float[][][] cbs, int stages, int K) {
        if (cbs == null) return new byte[0];
        ByteBuffer b = ByteBuffer.allocate(stages * K * Codec.DIM * 4).order(ByteOrder.LITTLE_ENDIAN);
        for (int s = 0; s < stages; s++) {
            for (int k = 0; k < K; k++) {
                for (int d = 0; d < Codec.DIM; d++) b.putFloat(cbs[s][k][d]);
            }
        }
        return b.array();
    }

    static float[][][] unpackCodebooks(byte[] file, int off, int stages, int K) {
        ByteBuffer b = ByteBuffer.wrap(file).order(ByteOrder.LITTLE_ENDIAN);
        b.position(off);
        float[][][] cbs = new float[stages][K][Codec.DIM];
        for (int s = 0; s < stages; s++) {
            for (int k = 0; k < K; k++) {
                for (int d = 0; d < Codec.DIM; d++) cbs[s][k][d] = b.getFloat();
            }
        }
        return cbs;
    }

    /** 只读头部，用于列表展示 */
    public static Header peek(byte[] file) {
        return read(file).header;
    }
}
