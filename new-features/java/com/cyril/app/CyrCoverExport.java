package com.cyril.app;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.graphics.BitmapFactory;
import android.media.MediaMetadataRetriever;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.widget.Toast;

import com.multitrack.app.player.data.SongEntity;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.List;
import java.util.Locale;

/**
 * 4.0.62：导出歌曲封面到 Pictures/CyrilMusic/Covers/。
 * 依次尝试：曲库缓存 artworkPath → CYL/CYR PICTURE 块 → MediaMetadataRetriever 内嵌图。
 */
public final class CyrCoverExport {
    private static final String REL_DIR = "Pictures/CyrilMusic/Covers";

    private CyrCoverExport() { }

    public static void export(final Context context, final List songs) {
        if (context == null) return;
        final Context ctx = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        if (songs == null || songs.isEmpty()) {
            toast(context, "没有可导出的歌曲");
            return;
        }
        int ok = 0;
        int total = 0;
        String singlePath = null;
        String lastErr = null;
        for (Object o : songs) {
            if (!(o instanceof SongEntity)) continue;
            SongEntity song = (SongEntity) o;
            total++;
            try {
                byte[] data = loadCover(ctx, song);
                if (data == null || data.length == 0) continue;
                String title = song.getTitle();
                if (title == null || title.trim().isEmpty()) {
                    title = "song_" + song.getId();
                }
                String ext = extFor(data);
                String mime = mimeFor(ext);
                String name = sanitize(title) + "-cover" + ext;
                String where = save(ctx, data, name, mime);
                if (where != null) {
                    ok++;
                    singlePath = where;
                }
            } catch (Throwable t) {
                lastErr = t.getMessage();
            }
        }
        if (ok <= 0) {
            String msg = total > 0 && lastErr != null && lastErr.length() > 0
                    ? "导出封面失败：" + lastErr : "未找到可导出的歌曲封面";
            toast(context, msg);
            return;
        }
        if (ok == 1) {
            toast(context, "已导出封面：" + (singlePath != null ? singlePath : REL_DIR));
        } else {
            toast(context, "已导出 " + ok + " 张封面到 " + REL_DIR);
        }
    }

    private static byte[] loadCover(Context ctx, SongEntity song) {
        // 1) 曲库已缓存的封面文件（FLAC/MP3/M4A 等通常由扫描器缓存到这里）
        try {
            String art = song.getArtworkPath();
            if (art != null && art.length() > 0) {
                String p = art.startsWith("file://") ? Uri.parse(art).getPath() : art;
                if (p != null) {
                    File f = new File(p);
                    if (f.isFile() && f.length() > 0) {
                        byte[] b = readAll(f);
                        if (b != null && b.length > 0) return b;
                    }
                }
            }
        } catch (Throwable ignored) { }

        // 2) CYL / CYR 的 PICTURE 或 COVER 标签块
        try {
            String path = song.getPath();
            if (path != null) {
                String low = path.toLowerCase(Locale.US);
                if (low.endsWith(".cyl") || low.endsWith(".cyr")) {
                    byte[] b = CyrTag.coverBytes(path);
                    if (b != null && b.length > 0) return b;
                }
            }
        } catch (Throwable ignored) { }

        // 3) 标准音频容器内嵌封面
        MediaMetadataRetriever mmr = new MediaMetadataRetriever();
        try {
            String path = song.getPath();
            if (path != null && new File(path).isFile()) {
                mmr.setDataSource(path);
            } else if (song.getUri() != null) {
                mmr.setDataSource(ctx, Uri.parse(song.getUri()));
            } else {
                return null;
            }
            byte[] b = mmr.getEmbeddedPicture();
            if (b != null && b.length > 0) return b;
        } catch (Throwable ignored) {
        } finally {
            try { mmr.release(); } catch (Throwable ignored) { }
        }
        return null;
    }

    private static String save(Context ctx, byte[] data, String fileName, String mime) throws Exception {
        if (Build.VERSION.SDK_INT >= 29) {
            ContentResolver cr = ctx.getContentResolver();
            ContentValues v = new ContentValues();
            v.put(MediaStore.Images.Media.DISPLAY_NAME, fileName);
            v.put(MediaStore.Images.Media.MIME_TYPE, mime);
            v.put(MediaStore.Images.Media.RELATIVE_PATH, REL_DIR);
            Uri uri = cr.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, v);
            if (uri == null) throw new Exception("无法创建图片文件");
            OutputStream os = null;
            try {
                os = cr.openOutputStream(uri);
                if (os == null) throw new Exception("无法写入图片");
                os.write(data);
                os.flush();
            } catch (Exception e) {
                try { cr.delete(uri, null, null); } catch (Throwable ignored) { }
                throw e;
            } finally {
                if (os != null) try { os.close(); } catch (Throwable ignored) { }
            }
            return REL_DIR + "/" + fileName;
        }
        // Android 9 及以下：优先写公共 Pictures；权限不足时退回应用专属目录，保证可用
        File dir = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES),
                "CyrilMusic/Covers");
        try {
            if (!dir.exists() && !dir.mkdirs()) throw new Exception("无法创建目录");
            File f = uniqueFile(dir, fileName);
            FileOutputStream fo = new FileOutputStream(f);
            try {
                fo.write(data);
                fo.flush();
            } finally {
                try { fo.close(); } catch (Throwable ignored) { }
            }
            try {
                MediaScannerConnection.scanFile(ctx, new String[]{f.getAbsolutePath()},
                        new String[]{mime}, null);
            } catch (Throwable ignored) { }
            return f.getAbsolutePath();
        } catch (Exception e) {
            File fallback = new File(ctx.getExternalFilesDir(Environment.DIRECTORY_PICTURES), "Covers");
            if (!fallback.exists()) fallback.mkdirs();
            File f = uniqueFile(fallback, fileName);
            FileOutputStream fo = new FileOutputStream(f);
            try {
                fo.write(data);
                fo.flush();
            } finally {
                try { fo.close(); } catch (Throwable ignored) { }
            }
            return f.getAbsolutePath();
        }
    }

    private static File uniqueFile(File dir, String name) {
        File f = new File(dir, name);
        if (!f.exists()) return f;
        int dot = name.lastIndexOf('.');
        String base = dot > 0 ? name.substring(0, dot) : name;
        String ext = dot > 0 ? name.substring(dot) : "";
        return new File(dir, base + "-" + System.currentTimeMillis() + ext);
    }

    private static byte[] readAll(File f) throws Exception {
        FileInputStream in = new FileInputStream(f);
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream((int) Math.max(1024, Math.min(f.length(), 1 << 20)));
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            return out.toByteArray();
        } finally {
            try { in.close(); } catch (Throwable ignored) { }
        }
    }

    private static String extFor(byte[] d) {
        if (d == null || d.length < 4) return ".jpg";
        if ((d[0] & 0xff) == 0x89 && d[1] == 'P' && d[2] == 'N' && d[3] == 'G') return ".png";
        if ((d[0] & 0xff) == 0xff && (d[1] & 0xff) == 0xd8) return ".jpg";
        if (d[0] == 'G' && d[1] == 'I' && d[2] == 'F') return ".gif";
        if (d[0] == 'R' && d[1] == 'I' && d[2] == 'F' && d[3] == 'F' && d.length > 11
                && d[8] == 'W' && d[9] == 'E' && d[10] == 'B' && d[11] == 'P') return ".webp";
        // 兜底尝试识别为位图
        try {
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(d, 0, d.length, o);
            if (o.outMimeType != null && o.outMimeType.contains("png")) return ".png";
            if (o.outMimeType != null && o.outMimeType.contains("webp")) return ".webp";
        } catch (Throwable ignored) { }
        return ".jpg";
    }

    private static String mimeFor(String ext) {
        if (".png".equals(ext)) return "image/png";
        if (".webp".equals(ext)) return "image/webp";
        if (".gif".equals(ext)) return "image/gif";
        return "image/jpeg";
    }

    private static String sanitize(String s) {
        if (s == null) return "cover";
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < s.length() && b.length() < 60; i++) {
            char c = s.charAt(i);
            if (c == '/' || c == '\\' || c == ':' || c == '*' || c == '?' || c == '"'
                    || c == '<' || c == '>' || c == '|' || c < 32) {
                b.append('_');
            } else {
                b.append(c);
            }
        }
        String out = b.toString().trim();
        return out.isEmpty() ? "cover" : out;
    }

    private static void toast(Context ctx, String msg) {
        try {
            Toast.makeText(ctx, msg, Toast.LENGTH_LONG).show();
        } catch (Throwable ignored) { }
    }
}
