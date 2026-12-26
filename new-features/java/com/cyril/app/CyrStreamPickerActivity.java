package com.cyril.app;

import android.app.Activity;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.provider.OpenableColumns;

/**
 * 轻量透明 Activity：只为「全景声 · 3D 声场」对话框提供 SAF 文件选择结果，
 * 因为对话框不是独立 Activity，无法直接收到 startActivityForResult 回调。
 * 支持任意扩展名（.thd/.truehd/.mlp/.eac3/.ec3/.ac3 以及 mkv/m2ts/ts/mp4 容器）。
 */
public class CyrStreamPickerActivity extends Activity {
    public interface Callback {
        void onPicked(Uri uri, String displayName);
        void onCancel();
    }

    private static Callback pending;
    private static String pendingMime = "*/*";
    private static final int REQ_PICK = 47031;

    public static void open(Activity host, Callback cb) {
        open(host, cb, "*/*");
    }

    public static void open(Activity host, Callback cb, String mime) {
        if (host == null) return;
        pending = cb;
        pendingMime = (mime == null || mime.trim().isEmpty()) ? "*/*" : mime;
        try {
            host.startActivity(new Intent(host, CyrStreamPickerActivity.class));
        } catch (Throwable t) {
            pending = null;
            try { CyrCrashGuard.report("码流文件选择", t); } catch (Throwable ignored) { }
        }
    }

    @Override protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (pending == null) { finish(); return; }
        if (savedInstanceState == null) launchPicker();
    }

    private void launchPicker() {
        try {
            Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
            i.addCategory(Intent.CATEGORY_OPENABLE);
            i.setType(pendingMime);
            startActivityForResult(i, REQ_PICK);
        } catch (Throwable t) {
            Callback cb = pending;
            pending = null;
            if (cb != null) cb.onCancel();
            finish();
        }
    }

    @Override protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != REQ_PICK) return;
        Callback cb = pending;
        pending = null;
        if (resultCode == RESULT_OK && data != null && data.getData() != null) {
            Uri uri = data.getData();
            try {
                getContentResolver().takePersistableUriPermission(uri, Intent.FLAG_GRANT_READ_URI_PERMISSION);
            } catch (Throwable ignored) { }
            String name = displayName(uri);
            if (cb != null) cb.onPicked(uri, name);
        } else {
            if (cb != null) cb.onCancel();
        }
        finish();
    }

    private String displayName(Uri uri) {
        Cursor c = null;
        try {
            c = getContentResolver().query(uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null);
            if (c != null && c.moveToFirst()) {
                int idx = c.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                if (idx >= 0) {
                    String n = c.getString(idx);
                    if (n != null && !n.trim().isEmpty()) return n;
                }
            }
        } catch (Throwable ignored) {
        } finally {
            try { if (c != null) c.close(); } catch (Throwable ignored) { }
        }
        String seg = uri.getLastPathSegment();
        return seg != null ? seg : "stream.bin";
    }
}
