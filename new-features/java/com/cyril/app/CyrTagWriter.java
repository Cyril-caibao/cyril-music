package com.cyril.app;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.util.Base64;

import com.multitrack.app.player.data.SongEntity;
import com.multitrack.app.player.data.TagWriter;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.Map;

/** 接管 TagWriter 对 .cyl / .cyr 的写入：CYL 写 Vorbis Comment，CYR 写旁挂标签。 */
public final class CyrTagWriter {

    private CyrTagWriter() {
    }

    /** 返回 null 表示不是 CYR/CYL，交回原版 TagWriter；否则返回给界面的结果文案。 */
    public static String write(SongEntity song, TagWriter.Edits edits) {
        if (song == null || edits == null) return null;
        String path = song.getPath();
        if (!CyrTag.isCyl(path) && !CyrTag.isCyr(path)) return null;
        try {
            Map<String, String> tags = new LinkedHashMap<>(CyrTag.read(path));
            put(tags, "TITLE", edits.getTitle());
            put(tags, "ARTIST", edits.getArtist());
            put(tags, "ALBUM", edits.getAlbum());
            put(tags, "ALBUMARTIST", edits.getAlbumArtist());
            put(tags, "GENRE", edits.getGenre());
            put(tags, "DATE", edits.getYear() == null ? null : String.valueOf(edits.getYear()));
            put(tags, "TRACKNUMBER", edits.getTrack() == null ? null : String.valueOf(edits.getTrack()));
            put(tags, "DISCNUMBER", edits.getDisc() == null ? null : String.valueOf(edits.getDisc()));
            put(tags, CyrTag.LYRICS_KEY, edits.getLyrics());
            Uri cover = edits.getCover();
            byte[] coverBlock = null;
            if (cover != null) {
                byte[] pic = picture(cover);
                if (pic != null && pic.length > 0) {
                    coverBlock = pic;
                    tags.put(CyrTag.PICTURE_KEY, Base64.encodeToString(pic, Base64.NO_WRAP));
                    tags.remove(CyrTag.COVER_KEY);
                }
            }
            if (CyrTag.isCyl(path)) {
                CyrTag.writeCyl(path, tags, coverBlock);
                writeLrcSidecar(path, edits.getLyrics());
                return "已写入 CYL 内嵌标签";
            }
            CyrTag.writeSidecar(path, tags);
            writeLrcSidecar(path, edits.getLyrics());
            return "已写入 CYR 旁挂标签";
        } catch (Throwable t) {
            try {
                Context ctx = AppCtxProvider.app();
                if (ctx != null) CyrPerm.ensure(ctx);
            } catch (Throwable ignored) {
            }
            return "标签写入失败：" + t.getClass().getSimpleName()
                    + (t.getMessage() == null ? "" : " · " + t.getMessage())
                    + "；请开启「所有文件访问」后重试";
        }
    }

    /** 同步一份 .lrc 到音频旁边：标签写入成功时，播放页也能马上读到歌词。 */
    private static void writeLrcSidecar(String path, String lyrics) {
        if (lyrics == null || lyrics.trim().length() == 0) return;
        try {
            File src = new File(path);
            String name = src.getName();
            int dot = name.lastIndexOf('.');
            String base = dot > 0 ? name.substring(0, dot) : name;
            File lrc = new File(src.getParentFile(), base + ".lrc");
            FileOutputStream o = new FileOutputStream(lrc);
            try {
                o.write(lyrics.getBytes(StandardCharsets.UTF_8));
                o.getFD().sync();
            } finally {
                try { o.close(); } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {
        }
    }

    /** 标签保存提示：成功文案用绿色，失败文案保持红色。 */
    public static boolean isSuccessMessage(String message) {
        return message != null && message.startsWith("已写入");
    }

    private static void put(Map<String, String> tags, String key, String val) {
        if (val == null) return;
        String v = val.trim();
        if (v.length() == 0) {
            tags.remove(key);
        } else {
            tags.put(key, v);
        }
    }

    private static byte[] picture(Uri uri) {
        try {
            Context ctx = AppCtxProvider.app();
            if (ctx == null) return null;
            InputStream in = ctx.getContentResolver().openInputStream(uri);
            if (in == null) return null;
            ByteArrayOutputStream bo = new ByteArrayOutputStream();
            byte[] b = new byte[1 << 16];
            int n;
            while ((n = in.read(b)) > 0) {
                bo.write(b, 0, n);
                if (bo.size() > (12 << 20)) break;
            }
            try { in.close(); } catch (Throwable ignored) {}
            byte[] raw = bo.toByteArray();
            if (raw.length == 0) return null;

            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(raw, 0, raw.length, opts);
            int w = opts.outWidth, h = opts.outHeight;
            if (w <= 0 || h <= 0) return null;

            int sample = 1;
            while (w / sample > 1200 || h / sample > 1200) sample *= 2;
            BitmapFactory.Options dec = new BitmapFactory.Options();
            dec.inSampleSize = sample;
            Bitmap bm = BitmapFactory.decodeByteArray(raw, 0, raw.length, dec);
            if (bm == null) return null;
            ByteArrayOutputStream jpg = new ByteArrayOutputStream();
            bm.compress(Bitmap.CompressFormat.JPEG, 90, jpg);
            w = bm.getWidth();
            h = bm.getHeight();
            bm.recycle();
            byte[] data = jpg.toByteArray();
            if (data.length == 0) return null;

            // FLAC METADATA_BLOCK_PICTURE（type 3 front cover）
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            writeLe32(out, 3);
            byte[] mime = "image/jpeg".getBytes(StandardCharsets.US_ASCII);
            writeLe32(out, mime.length);
            out.write(mime, 0, mime.length);
            writeLe32(out, 0); // description
            writeLe32(out, w);
            writeLe32(out, h);
            writeLe32(out, 24);
            writeLe32(out, 0);
            writeLe32(out, data.length);
            out.write(data, 0, data.length);
            return out.toByteArray();
        } catch (Throwable t) {
            return null;
        }
    }

    private static void writeLe32(ByteArrayOutputStream o, int v) {
        o.write(v & 0xff); o.write((v >>> 8) & 0xff); o.write((v >>> 16) & 0xff); o.write((v >>> 24) & 0xff);
    }
}
