package com.cyril.app;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.Base64;

import com.multitrack.app.player.data.SongEntity;

import com.cyril.codec.CylCodec;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/** 直接解析 CYL 的 Vorbis Comment / CYR 的旁挂标签，不依赖 JNI。 */
public final class CyrTag {

    public static final String DSP_KEY = "CYRILDSP";
    public static final String PICTURE_KEY = "METADATA_BLOCK_PICTURE";
    public static final String COVER_KEY = "COVERART";
    public static final String LYRICS_KEY = "LYRICS";
    public static final String UNSYNCED_KEY = "UNSYNCEDLYRICS";
    public static final String SYNCED_KEY = "SYNCEDLYRICS";
    private static final int MAX_META = 8 << 20;

    private CyrTag() {
    }

    /** 标签编辑器保存前判断：只要选中的歌曲里有 CYR/CYL，就绕过 MediaStore 写请求，直接写文件。 */
    public static boolean anyCyrOrCyl(List<SongEntity> songs) {
        if (songs == null || songs.isEmpty()) return false;
        for (SongEntity s : songs) {
            if (s == null) continue;
            String p = s.getPath();
            if (isCyr(p) || isCyl(p)) return true;
        }
        return false;
    }

    public static boolean isCyl(String path) {
        return path != null && path.toLowerCase(Locale.US).endsWith(".cyl");
    }

    public static boolean isCyr(String path) {
        return path != null && path.toLowerCase(Locale.US).endsWith(".cyr");
    }

    public static Map<String, String> read(String path) {
        Map<String, String> out = new LinkedHashMap<>();
        if (path == null) return out;
        if (isCyr(path)) {
            readSidecar(path, out);
            return out;
        }
        try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
            byte[] h = new byte[64];
            if (r.read(h) < 64) return out;
            if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'L' || h[3] != '1') return out;
            int metaLen = CyrFmt.le32(h, 32);
            if (metaLen <= 0 || metaLen > MAX_META) return out;
            byte[] meta = new byte[metaLen];
            r.seek(64);
            int got = 0;
            while (got < metaLen) {
                int n = r.read(meta, got, metaLen - got);
                if (n <= 0) break;
                got += n;
            }
            int at = 0;
            while (at + 6 <= got) {
                int type = CyrFmt.le16(meta, at);
                int len = CyrFmt.le32(meta, at + 2);
                int body = at + 6;
                if (len < 0 || body + len > got) break;
                if (type == 8) parseVorbis(meta, body, len, out);
                at = body + len;
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    public static String lyricsFor(String path) {
        Map<String, String> tags = read(path);
        String v = first(tags, LYRICS_KEY, UNSYNCED_KEY, SYNCED_KEY);
        String out = decodeMaybeBase64(v);
        if (out != null && out.length() > 0) return out;
        // 与 FLAC 歌词块对齐：Vorbis Comment 没有歌词时，读取 CYL 专属歌词块（type 9，[u32 长度][UTF-8]）。
        if (isCyl(path)) {
            try {
                byte[] blk = readCylBlock(path, 9);
                if (blk != null && blk.length > 4) {
                    int n = CyrFmt.le32(blk, 0);
                    if (n > 0 && n <= blk.length - 4) {
                        String s = new String(blk, 4, n, StandardCharsets.UTF_8);
                        if (s.length() > 0) return s;
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        return out;
    }

    /** 标签编辑器初始值：已有歌词回填，没有则空串。 */
    public static String editorLyrics(String path) {
        String s = lyricsFor(path);
        return s == null ? "" : s;
    }

    public static byte[] coverBytes(String path) {
        try {
            byte[] block = readCylBlock(path, 10);
            byte[] pic = parseFlacPicture(block);
            if (pic != null && pic.length > 0) return pic;
        } catch (Throwable ignored) {
        }
        Map<String, String> tags = read(path);
        try {
            String v = tags.get(PICTURE_KEY);
            if (v != null && v.length() > 0) {
                byte[] raw = Base64.decode(v, Base64.DEFAULT);
                byte[] pic = parseFlacPicture(raw);
                if (pic != null && pic.length > 0) return pic;
            }
            v = tags.get(COVER_KEY);
            if (v != null && v.length() > 0) {
                byte[] raw = Base64.decode(v, Base64.DEFAULT);
                if (raw != null && raw.length > 0) return raw;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    public static File coverFile(Context ctx, String path) {
        if (ctx == null || path == null) return null;
        try {
            File dir = new File(ctx.getCacheDir(), "cyr_cover");
            if (!dir.exists()) dir.mkdirs();
            File src = new File(path);
            String key = Integer.toHexString((path + ":" + src.lastModified() + ":" + src.length() + ":cover").hashCode());
            File out = new File(dir, "cv" + key + ".jpg");
            if (out.exists() && out.length() > 0) return out;
            byte[] data = coverBytes(path);
            if (data == null || data.length == 0) return null;
            Bitmap bm = BitmapFactory.decodeByteArray(data, 0, data.length);
            if (bm != null) {
                FileOutputStream o = new FileOutputStream(out);
                try {
                    bm.compress(Bitmap.CompressFormat.JPEG, 92, o);
                } finally {
                    try { o.close(); } catch (Throwable ignored) {}
                }
                bm.recycle();
            } else {
                FileOutputStream o = new FileOutputStream(out);
                try { o.write(data); } finally { try { o.close(); } catch (Throwable ignored) {} }
            }
            return out.exists() && out.length() > 0 ? out : null;
        } catch (Throwable t) {
            return null;
        }
    }

    /** 读取 CYL 任意 TLV 块原始 payload（type: 8=Vorbis, 9=歌词, 10=封面, 11=CUE, 13=填充, 14=APPLICATION）。 */
    public static byte[] readCylBlock(String path, int wantType) {
        if (path == null || !isCyl(path)) return null;
        try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
            byte[] h = new byte[64];
            if (r.read(h) < 64) return null;
            if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'L' || h[3] != '1') return null;
            int metaLen = CyrFmt.le32(h, 32);
            if (metaLen <= 0 || metaLen > MAX_META) return null;
            byte[] meta = new byte[metaLen];
            r.seek(64);
            r.readFully(meta);
            int at = 0;
            while (at + 6 <= metaLen) {
                int type = CyrFmt.le16(meta, at);
                int len = CyrFmt.le32(meta, at + 2);
                int body = at + 6;
                if (len < 0 || body + len > metaLen) break;
                if (type == wantType) {
                    byte[] out = new byte[len];
                    System.arraycopy(meta, body, out, 0, len);
                    return out;
                }
                at = body + len;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    /** 只替换/写入某个 CYL 元数据块，音频区逐字节原样搬运，并优先利用已有 PADDING 保持文件大小不变。 */
    public static void writeCylBlock(String path, int type, byte[] data) throws Exception {
        if (type == 8 || type == 9 || type == 13) throw new Exception("该块类型请使用专用接口");
        Map<Integer, byte[]> replace = new LinkedHashMap<>();
        Set<Integer> remove = new HashSet<>();
        if (data != null && data.length > 0) replace.put(type, data);
        else remove.add(type);
        rewriteCyl(path, replace, remove, true);
    }

    public static void removeCylBlock(String path, int type) throws Exception {
        Map<Integer, byte[]> replace = new LinkedHashMap<>();
        Set<Integer> remove = new HashSet<>();
        remove.add(type);
        rewriteCyl(path, replace, remove, true);
    }

    /** 写 CYL：替换 Vorbis Comment（并按需同步歌词块/封面 PICTURE 块），音频区原样搬运。 */
    public static void writeCyl(String path, Map<String, String> tags) throws Exception {
        writeCyl(path, tags, null, false);
    }

    /** 写 CYL；pictureBlock 非空时同时写入 FLAC PICTURE 块（类型 10）。 */
    public static void writeCyl(String path, Map<String, String> tags, byte[] pictureBlock) throws Exception {
        writeCyl(path, tags, pictureBlock, false);
    }

    public static void writeCyl(String path, Map<String, String> tags, byte[] pictureBlock, boolean removePicture) throws Exception {
        Map<Integer, byte[]> replace = new LinkedHashMap<>();
        Set<Integer> remove = new HashSet<>();
        byte[] vorbis = buildVorbis(tags == null ? new LinkedHashMap<String, String>() : tags);
        if (vorbis.length > MAX_META - 6) throw new Exception("标签过大");
        replace.put(8, vorbis);
        String lyr = tags == null ? null : first(tags, LYRICS_KEY, UNSYNCED_KEY, SYNCED_KEY);
        lyr = decodeMaybeBase64(lyr);
        if (lyr != null && lyr.length() > 0) {
            byte[] lb = lyr.getBytes(StandardCharsets.UTF_8);
            byte[] payload = new byte[4 + lb.length];
            writeLe32(payload, 0, lb.length);
            System.arraycopy(lb, 0, payload, 4, lb.length);
            replace.put(9, payload);
        } else {
            // FLAC 语义：歌词清空后不应残留旧歌词块；否则下次读取又会把旧歌词翻出来。
            remove.add(9);
        }
        if (pictureBlock != null && pictureBlock.length > 0) replace.put(10, pictureBlock);
        else if (removePicture) remove.add(10);
        // 保留其它所有块（EQ/SHAPING/STEMS/MIXMATRIX/CUE/APP 等）原样不动
        rewriteCyl(path, replace, remove, true);
    }

    /**
     * 通用元数据重写：按原顺序保留其余块，替换/删除指定类型；若 PADDING 可用则精确吃掉差值，
     * 让 tag/cover 编辑后文件大小与 frame_off 保持不变（与 FLAC 的 padding 行为一致）。
     */
    private static void rewriteCyl(String path, Map<Integer, byte[]> replace, Set<Integer> remove,
                                   boolean rebuildPadding) throws Exception {
        File f = new File(path);
        if (!f.exists()) throw new Exception("文件不存在");
        byte[] header = new byte[64];
        int oldMetaLen;
        long oldLen = f.length();
        long oldFrameOff, oldSeekOff;
        int oldFrames;
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            if (r.read(header) < 64) throw new Exception("CYL 文件过短");
            if (header[0] != 'C' || header[1] != 'Y' || header[2] != 'L' || header[3] != '1')
                throw new Exception("不是 CYL 文件");
            oldMetaLen = CyrFmt.le32(header, 32);
            if (oldMetaLen < 0 || oldMetaLen > MAX_META) throw new Exception("CYL 元数据区异常");
            oldFrameOff = CyrFmt.le64(header, 36);
            oldSeekOff = CyrFmt.le64(header, 44);
            oldFrames = CyrFmt.le32(header, 52);
        }
        byte[] oldMeta = new byte[oldMetaLen];
        if (oldMetaLen > 0) {
            try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
                r.seek(64);
                r.readFully(oldMeta);
            }
        }
        ByteArrayOutputStream meta = new ByteArrayOutputStream();
        Set<Integer> emitted = new HashSet<>();
        int at = 0;
        while (at + 6 <= oldMeta.length) {
            int type = CyrFmt.le16(oldMeta, at);
            int len = CyrFmt.le32(oldMeta, at + 2);
            int body = at + 6;
            if (len < 0 || body + len > oldMeta.length) break;
            if (rebuildPadding && type == 13) { at = body + len; continue; }
            if (remove != null && remove.contains(type)) { at = body + len; continue; }
            byte[] rep = replace == null ? null : replace.get(type);
            if (rep != null) {
                if (!emitted.contains(type)) {
                    writeTlv(meta, type, rep);
                    emitted.add(type);
                }
            } else {
                meta.write(oldMeta, at, len + 6);
            }
            at = body + len;
        }
        if (replace != null) {
            for (Map.Entry<Integer, byte[]> e : replace.entrySet()) {
                int t = e.getKey();
                byte[] d = e.getValue();
                if (d == null || emitted.contains(t) || (remove != null && remove.contains(t))) continue;
                writeTlv(meta, t, d);
            }
        }
        if (rebuildPadding) {
            int base = meta.size();
            if (base <= oldMetaLen) {
                int padLen = oldMetaLen - base - 6;
                if (padLen >= 0) {
                    meta.write(13); meta.write(0);
                    byte[] pb = new byte[4];
                    writeLe32(pb, 0, padLen);
                    meta.write(pb, 0, 4);
                    if (padLen > 0) meta.write(new byte[padLen], 0, padLen);
                }
            }
        }
        byte[] newMeta = meta.toByteArray();
        if (newMeta.length > MAX_META) throw new Exception("标签/元数据过大");
        int newMetaLen = newMeta.length;
        long delta = newMetaLen - oldMetaLen;

        // CYL 的 frame_off / seek_off 是绝对文件偏移，meta 变长后必须整体平移。
        long frameOff = oldFrameOff + delta;
        long seekOff = oldSeekOff + delta;
        if (frameOff < 0 || seekOff < 0) throw new Exception("CYL 索引偏移异常");
        writeLe64(header, 36, frameOff);
        writeLe64(header, 44, seekOff);
        writeLe32(header, 32, newMetaLen);

        long frameTableEnd = oldSeekOff + (long) oldFrames * 16L;
        boolean hasFooter = oldLen >= frameTableEnd + 20L;
        long copyEnd = hasFooter ? oldLen - 20L : oldLen;
        if (copyEnd < 64L + oldMetaLen) throw new Exception("CYL 音频区异常");
        byte[] oldFooter = null;
        if (hasFooter) {
            oldFooter = new byte[20];
            try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
                r.seek(oldLen - 20L);
                r.readFully(oldFooter);
            }
        }

        // 头部 CRC 覆盖前 56 字节
        writeLe32(header, 56, crc32(header, 0, 56));

        File tmp = new File(f.getParentFile(), f.getName() + ".tagtmp" + System.nanoTime() + ".cyl");
        java.util.zip.CRC32 streamCrc = new java.util.zip.CRC32();
        try (FileOutputStream o = new FileOutputStream(tmp)) {
            o.write(header);
            streamCrc.update(header);
            o.write(newMeta);
            streamCrc.update(newMeta);
            long skip = 64L + oldMetaLen;
            try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
                r.seek(skip);
                byte[] buf = new byte[1 << 16];
                long left = copyEnd - skip;
                while (left > 0) {
                    int n = r.read(buf, 0, (int) Math.min(buf.length, left));
                    if (n <= 0) break;
                    o.write(buf, 0, n);
                    streamCrc.update(buf, 0, n);
                    left -= n;
                }
                if (left != 0) throw new Exception("CYL 复制不完整");
            }
            if (hasFooter) {
                // 原 footer 前 16 字节是“解码后 PCM”的 MD5；音频没变，原值继续有效。
                o.write(oldFooter, 0, 16);
                byte[] cr = new byte[4];
                long cv = streamCrc.getValue();
                cr[0] = (byte) (cv & 0xff); cr[1] = (byte) ((cv >>> 8) & 0xff);
                cr[2] = (byte) ((cv >>> 16) & 0xff); cr[3] = (byte) ((cv >>> 24) & 0xff);
                o.write(cr, 0, 4);
            }
            o.getFD().sync();
        }
        if (!tmp.renameTo(f)) {
            copy(tmp, f);
            //noinspection ResultOfMethodCallIgnored
            tmp.delete();
        }
    }

    private static void writeTlv(ByteArrayOutputStream meta, int type, byte[] data) throws Exception {
        int len = data == null ? 0 : data.length;
        if (len < 0 || len > MAX_META - 6) throw new Exception("元数据块过大");
        meta.write(type & 0xff); meta.write((type >>> 8) & 0xff);
        byte[] lb = new byte[4];
        writeLe32(lb, 0, len);
        meta.write(lb, 0, 4);
        if (len > 0) meta.write(data, 0, len);
    }

    /** CYR 用旁挂 .cyrtags，避免改动音频容器/解码器。 */
    public static void writeSidecar(String path, Map<String, String> tags) throws Exception {
        File f = new File(path + ".cyrtags");
        File dir = f.getParentFile();
        if (dir != null && !dir.exists()) dir.mkdirs();
        StringBuilder sb = new StringBuilder();
        sb.append("CYRTAGS1\n");
        for (Map.Entry<String, String> e : tags.entrySet()) {
            if (e.getKey() == null || e.getKey().length() == 0 || e.getValue() == null) continue;
            String b64 = Base64.encodeToString(e.getValue().getBytes(StandardCharsets.UTF_8), Base64.NO_WRAP);
            sb.append(e.getKey().toUpperCase(Locale.US)).append('\t').append(b64).append('\n');
        }
        File tmp = new File(f.getParentFile(), f.getName() + ".tmp");
        FileOutputStream o = new FileOutputStream(tmp);
        try {
            o.write(sb.toString().getBytes(StandardCharsets.UTF_8));
            o.getFD().sync();
        } finally {
            try { o.close(); } catch (Throwable ignored) {}
        }
        if (!tmp.renameTo(f)) {
            copy(tmp, f);
            //noinspection ResultOfMethodCallIgnored
            tmp.delete();
        }
    }

    private static void readSidecar(String path, Map<String, String> out) {
        File f = new File(path + ".cyrtags");
        if (!f.exists() || f.length() <= 0 || f.length() > (MAX_META * 2)) return;
        try (InputStream in = new FileInputStream(f)) {
            byte[] data = readAll(in);
            String s = new String(data, StandardCharsets.UTF_8);
            String[] lines = s.split("\n");
            for (int i = 0; i < lines.length; i++) {
                String line = lines[i];
                if (i == 0 && line.startsWith("CYRTAGS1")) continue;
                int tab = line.indexOf('\t');
                if (tab <= 0) continue;
                String key = line.substring(0, tab).toUpperCase(Locale.US);
                String val = new String(Base64.decode(line.substring(tab + 1), Base64.DEFAULT), StandardCharsets.UTF_8);
                out.put(key, val);
            }
        } catch (Throwable ignored) {
        }
    }

    private static byte[] buildVorbis(Map<String, String> tags) throws Exception {
        ByteArrayOutputStream body = new ByteArrayOutputStream();
        String vendor = "CyrilMusic CYL";
        byte[] vb = vendor.getBytes(StandardCharsets.UTF_8);
        writeLe32(body, vb.length);
        body.write(vb);
        List<String> comments = new ArrayList<>();
        if (tags != null) {
            for (Map.Entry<String, String> e : tags.entrySet()) {
                String k = e.getKey();
                String v = e.getValue();
                if (k == null || k.length() == 0 || v == null) continue;
                if (k.indexOf('=') >= 0) continue;
                comments.add(k.toUpperCase(Locale.US) + "=" + v);
            }
        }
        writeLe32(body, comments.size());
        for (String c : comments) {
            byte[] b = c.getBytes(StandardCharsets.UTF_8);
            writeLe32(body, b.length);
            body.write(b);
        }
        return body.toByteArray();
    }

    private static void parseVorbis(byte[] b, int off, int len, Map<String, String> out) {
        int end = off + len;
        int p = off;
        if (p + 4 > end) return;
        int vlen = CyrFmt.le32(b, p);
        if (vlen < 0 || vlen > end - p - 4) return;
        p += 4 + vlen;
        if (p + 4 > end) return;
        int count = CyrFmt.le32(b, p);
        p += 4;
        for (int i = 0; i < count && p + 4 <= end; i++) {
            int slen = CyrFmt.le32(b, p);
            p += 4;
            if (slen <= 0 || p + slen > end) break;
            int eq = -1;
            for (int k = 0; k < slen; k++) if (b[p + k] == '=') { eq = k; break; }
            if (eq > 0) {
                String key = new String(b, p, eq, StandardCharsets.UTF_8).toUpperCase(Locale.US);
                String val = new String(b, p + eq + 1, slen - eq - 1, StandardCharsets.UTF_8);
                out.put(key, val);
            }
            p += slen;
        }
    }

    private static byte[] parseFlacPicture(byte[] b) {
        try {
            if (b == null || b.length < 32) return null;
            int p = 0;
            int type = CyrFmt.le32(b, p); p += 4;
            // FLAC PICTURE 类型 0..20 都是合法图片；封面前、封底、内页等都按库封面提取。
            if (type < 0 || type > 20) return null;
            int mimeLen = CyrFmt.le32(b, p); p += 4;
            if (mimeLen < 0 || mimeLen > 64 || p + mimeLen + 16 > b.length) return null;
            p += mimeLen;
            int descLen = CyrFmt.le32(b, p); p += 4;
            if (descLen < 0 || descLen > 4096 || p + descLen + 20 > b.length) return null;
            p += descLen;
            p += 16; // width/height/depth/colors
            int dataLen = CyrFmt.le32(b, p); p += 4;
            if (dataLen <= 0 || p + dataLen > b.length) return null;
            byte[] out = new byte[dataLen];
            System.arraycopy(b, p, out, 0, dataLen);
            return out;
        } catch (Throwable t) {
            return null;
        }
    }

    private static String first(Map<String, String> tags, String... keys) {
        for (String k : keys) {
            String v = tags.get(k);
            if (v != null && v.length() > 0) return v;
        }
        return null;
    }

    private static String decodeMaybeBase64(String s) {
        if (s == null) return null;
        String t = s.trim();
        if (t.startsWith("base64:")) {
            try { return new String(Base64.decode(t.substring(7), Base64.DEFAULT), StandardCharsets.UTF_8); }
            catch (Throwable ignored) { return null; }
        }
        return s;
    }

    private static void writeLe32(ByteArrayOutputStream o, int v) {
        o.write(v & 0xff); o.write((v >>> 8) & 0xff); o.write((v >>> 16) & 0xff); o.write((v >>> 24) & 0xff);
    }

    private static byte[] readAll(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] b = new byte[1 << 16];
        int n;
        while ((n = in.read(b)) > 0) out.write(b, 0, n);
        return out.toByteArray();
    }

    private static void copy(File src, File dst) throws Exception {
        try (InputStream in = new FileInputStream(src); FileOutputStream o = new FileOutputStream(dst)) {
            byte[] b = new byte[1 << 16];
            int n;
            while ((n = in.read(b)) > 0) o.write(b, 0, n);
        }
    }
    private static long crc32(byte[] b, int off, int len) {
        java.util.zip.CRC32 c = new java.util.zip.CRC32();
        c.update(b, off, len);
        return c.getValue();
    }

    private static void writeLe64(byte[] b, int o, long v) {
        for (int i = 0; i < 8; i++) b[o + i] = (byte) ((v >>> (8 * i)) & 0xff);
    }

    private static void writeLe32(byte[] b, int o, long v) {
        b[o] = (byte) (v & 0xff); b[o + 1] = (byte) ((v >>> 8) & 0xff);
        b[o + 2] = (byte) ((v >>> 16) & 0xff); b[o + 3] = (byte) ((v >>> 24) & 0xff);
    }

}
