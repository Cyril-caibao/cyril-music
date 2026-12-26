package com.cyril.app;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.util.Base64;

import java.io.File;
import java.io.FileNotFoundException;
import java.nio.charset.StandardCharsets;

/** 把 CYR/CYL 的按需解码结果以 content:// 暴露给 ExoPlayer，避免建队列时阻塞主线程。 */
public final class CyrAudioProvider extends ContentProvider {
    public static final String AUTHORITY = "com.cyril.audio";

    @Override
    public boolean onCreate() {
        return true;
    }

    @Override
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        try {
            if (uri == null || !"play".equals(uri.getLastPathSegment())) {
                throw new FileNotFoundException("未知音源");
            }
            String p64 = uri.getQueryParameter("p");
            if (p64 == null || p64.length() == 0) throw new FileNotFoundException("缺少路径");
            byte[] raw = Base64.decode(p64, Base64.URL_SAFE | Base64.NO_WRAP | Base64.NO_PADDING);
            String path = new String(raw, StandardCharsets.UTF_8);
            long mtime = parseLong(uri.getQueryParameter("m"));
            long size = parseLong(uri.getQueryParameter("s"));
            String title = uri.getQueryParameter("t");
            if (title == null || title.length() == 0) title = new File(path).getName();
            long cs = parseLong(uri.getQueryParameter("cs"), -1L);
            long ce = parseLong(uri.getQueryParameter("ce"), -1L);
            File cache;
            if (ce > cs && cs >= 0) {
                cache = CyrPlay.cueCacheFile(path, mtime, size, cs, ce);
                if (cache == null) throw new FileNotFoundException("缓存路径不可用");
                CyrPlay.decodeCylRangeToCache(path, cache, cs, ce, title);
            } else {
                cache = CyrPlay.cacheFile(path, mtime, size);
                if (cache == null) throw new FileNotFoundException("缓存路径不可用");
                CyrPlay.decodeToCache(path, cache, title);
            }
            if (!cache.exists() || cache.length() <= 0) throw new FileNotFoundException("解码结果为空");
            return ParcelFileDescriptor.open(cache, ParcelFileDescriptor.MODE_READ_ONLY);
        } catch (FileNotFoundException e) {
            throw e;
        } catch (Throwable t) {
            throw new FileNotFoundException("解码失败：" + t.getMessage());
        }
    }

    private static long parseLong(String s) {
        return parseLong(s, 0L);
    }

    private static long parseLong(String s, long def) {
        try {
            return s == null ? def : Long.parseLong(s);
        } catch (Throwable ignored) {
            return def;
        }
    }

    @Override
    public Cursor query(Uri uri, String[] projection, String selection, String[] selectionArgs, String sortOrder) {
        return null;
    }

    @Override
    public String getType(Uri uri) {
        return "audio/*";
    }

    @Override
    public Uri insert(Uri uri, ContentValues values) {
        return null;
    }

    @Override
    public int delete(Uri uri, String selection, String[] selectionArgs) {
        return 0;
    }

    @Override
    public int update(Uri uri, ContentValues values, String selection, String[] selectionArgs) {
        return 0;
    }
}
