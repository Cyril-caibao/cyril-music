package com.cyril.app;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;

/** 只为了在进程启动时拿到 Application Context，供反射补丁层使用。 */
public class AppCtxProvider extends ContentProvider {
    private static Context APP;

    static Context app() { return APP; }

    @Override public boolean onCreate() { APP = getContext().getApplicationContext(); return true; }
    @Override public Cursor query(Uri uri, String[] p, String s, String[] a, String o) { return null; }
    @Override public String getType(Uri uri) { return null; }
    @Override public Uri insert(Uri uri, ContentValues v) { return null; }
    @Override public int delete(Uri uri, String s, String[] a) { return 0; }
    @Override public int update(Uri uri, ContentValues v, String s, String[] a) { return 0; }
}
