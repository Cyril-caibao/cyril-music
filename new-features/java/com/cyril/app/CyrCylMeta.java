package com.cyril.app;

import com.cyril.codec.CylCodec;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * CYL 编码器/解码器的 FLAC 级功能接口：
 * - 编码：nativeEncodeEx 支持位深/block/profile、Vorbis Comment、歌词、封面 PICTURE、
 *   CUESHEET、APPLICATION、EQ/SHAPING、PADDING、SEEKTABLE；
 * - 解码/元数据读取：任意 TLV 块、封面、CUE、APPLICATION、PADDING、SEEKTABLE 定位点；
 * - 元数据原位编辑：替换/删除块而不重编码音频（自动复用 PADDING）。
 */
public final class CyrCylMeta {
    public static final int BLOCK_STREAMINFO = 0x01;
    public static final int BLOCK_BITDEPTH = 0x02;
    public static final int BLOCK_EQ = 0x03;
    public static final int BLOCK_SHAPING = 0x04;
    public static final int BLOCK_STEMS = 0x05;
    public static final int BLOCK_MIXMATRIX = 0x06;
    public static final int BLOCK_LOUDNESS = 0x07;
    public static final int BLOCK_VORBIS_COMMENT = 0x08;
    public static final int BLOCK_LYRICS = 0x09;
    public static final int BLOCK_PICTURE = 0x0A;
    public static final int BLOCK_CUESHEET = 0x0B;
    public static final int BLOCK_SEEKTABLE = 0x0C;
    public static final int BLOCK_PADDING = 0x0D;
    public static final int BLOCK_APPLICATION = 0x0E;

    private CyrCylMeta() {
    }

    public static final class Block {
        public final int type;
        public final byte[] data;

        Block(int type, byte[] data) {
            this.type = type;
            this.data = data;
        }
    }

    public static List<Block> blocks(String path) {
        List<Block> out = new ArrayList<>();
        int n;
        try {
            n = CylCodec.nativeMetaBlockCount(path);
        } catch (Throwable t) {
            return out;
        }
        for (int i = 0; i < n; i++) {
            int t = CylCodec.nativeMetaBlockType(path, i);
            if (t < 0) continue;
            byte[] d = CylCodec.nativeMetaBlockData(path, i);
            out.add(new Block(t, d == null ? new byte[0] : d));
        }
        return out;
    }

    public static byte[] block(String path, int type) {
        try {
            int n = CylCodec.nativeMetaBlockCount(path);
            for (int i = 0; i < n; i++) {
                if (CylCodec.nativeMetaBlockType(path, i) == type) {
                    return CylCodec.nativeMetaBlockData(path, i);
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    public static byte[] picture(String path) {
        try { return CylCodec.nativeMetaPicture(path); } catch (Throwable t) { return null; }
    }

    public static byte[] cuesheet(String path) {
        try { return CylCodec.nativeMetaCuesheet(path); } catch (Throwable t) { return null; }
    }

    public static byte[] application(String path) {
        try { return CylCodec.nativeMetaApplication(path); } catch (Throwable t) { return null; }
    }

    public static int paddingBytes(String path) {
        try { return CylCodec.nativeMetaPadding(path); } catch (Throwable t) { return -1; }
    }

    /** 返回 FLAC SEEKTABLE 语义定位点：每 3 个 long = {sample, offset, frames}。 */
    public static long[] seekPoints(String path) {
        try {
            long[] p = CylCodec.nativeMetaSeekPoints(path);
            return p == null ? new long[0] : p;
        } catch (Throwable t) {
            return new long[0];
        }
    }

    public static String summary(String path) {
        try { return CylCodec.nativeMetaSummary(path); } catch (Throwable t) { return ""; }
    }

    /** 读取 CYL 专属歌词块（type 9）；与 FLAC 歌词一样返回 UTF-8 文本，没有则 null。 */
    public static String lyrics(String path) {
        try { return CylCodec.nativeMetaLyrics(path); } catch (Throwable t) { return null; }
    }

    /** 构建 FLAC PICTURE 块 payload（与 METADATA_BLOCK_PICTURE 同构）。 */
    public static byte[] buildPicture(int picType, String mime, String description,
                                      int width, int height, int depth, int colors, byte[] data) {
        if (data == null) data = new byte[0];
        String m = mime == null ? "" : mime;
        byte[] mb = m.getBytes(StandardCharsets.US_ASCII);
        byte[] db = description == null ? new byte[0] : description.getBytes(StandardCharsets.UTF_8);
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        writeLe32(o, picType);
        writeLe32(o, mb.length);
        o.write(mb, 0, mb.length);
        writeLe32(o, db.length);
        o.write(db, 0, db.length);
        writeLe32(o, width);
        writeLe32(o, height);
        writeLe32(o, depth);
        writeLe32(o, colors);
        writeLe32(o, data.length);
        o.write(data, 0, data.length);
        return o.toByteArray();
    }

    /** 构建 FLAC APPLICATION 块 payload：4 字节 ASCII app id + 数据。 */
    public static byte[] buildApplication(String appId, byte[] payload) {
        byte[] id = new byte[4];
        byte[] src = appId == null ? new byte[0] : appId.getBytes(StandardCharsets.US_ASCII);
        System.arraycopy(src, 0, id, 0, Math.min(4, src.length));
        byte[] p = payload == null ? new byte[0] : payload;
        byte[] out = new byte[4 + p.length];
        System.arraycopy(id, 0, out, 0, 4);
        System.arraycopy(p, 0, out, 4, p.length);
        return out;
    }

    public static String applicationId(byte[] block) {
        if (block == null || block.length < 4) return "";
        return new String(block, 0, 4, StandardCharsets.US_ASCII);
    }

    /** 封装 nativeEncodeEx：与 FLAC 对等的完整编码参数入口（含全部元数据/位深/块大小/档位）。 */
    public static void encodeEx(String outPath, String[] wavPaths, String[] names,
                                long[] starts, long[] lengths,
                                int sampleRate, int bitDepth, int blockSize, int profile,
                                Map<String, String> tags, String lyrics, float[] mixGains,
                                byte[] picture, byte[] cuesheet, byte[] application,
                                int[] eq, short[] shaping, int shapingShift, int paddingBytes)
            throws IOException {
        List<String> ks = new ArrayList<>();
        List<String> vs = new ArrayList<>();
        if (tags != null) {
            for (Map.Entry<String, String> e : tags.entrySet()) {
                if (e.getKey() == null || e.getKey().isEmpty() || e.getValue() == null) continue;
                ks.add(e.getKey().toUpperCase(java.util.Locale.ROOT));
                vs.add(e.getValue());
            }
        }
        int rc = CylCodec.nativeEncodeEx(outPath, wavPaths, names, starts, lengths,
                sampleRate, bitDepth, blockSize, profile,
                ks.toArray(new String[0]), vs.toArray(new String[0]), lyrics, mixGains,
                picture, cuesheet, application, eq, shaping, shapingShift, paddingBytes);
        if (rc != 0) throw new IOException("CYL 编码失败(" + rc + "): " + CylCodec.lastError());
    }

    /** 原位替换/写入一个 FLAC 语义元数据块（不重编码，保留音频帧）。 */
    public static void replaceBlock(String path, int type, byte[] data) throws Exception {
        CyrTag.writeCylBlock(path, type, data);
    }

    public static void removeBlock(String path, int type) throws Exception {
        CyrTag.removeCylBlock(path, type);
    }

    public static Map<String, String> tags(String path) {
        return CyrTag.read(path);
    }

    public static CyrCueSheet cueSheet(String path) {
        return CyrCueSheet.parse(cuesheet(path));
    }

    private static void writeLe32(ByteArrayOutputStream o, int v) {
        o.write(v & 0xff);
        o.write((v >>> 8) & 0xff);
        o.write((v >>> 16) & 0xff);
        o.write((v >>> 24) & 0xff);
    }
}
