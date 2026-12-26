package com.cyril.app;

import android.app.Activity;
import android.content.Intent;
import android.widget.Toast;

/** 轻量 CYL 编辑器入口：显式启动，失败时给出可读提示。 */
public final class CyrEditor {

    private CyrEditor() {
    }

    public static void here(Activity a) {
        if (a == null) return;
        Toast.makeText(a, "已经在轻量 CYL 多轨编辑器里", Toast.LENGTH_SHORT).show();
    }

    public static void open(Activity a) {
        if (a == null) return;
        try {
            Class<?> cls = Class.forName("com.cyril.app.StemEditorActivity");
            Intent i = new Intent(a, cls);
            i.addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP);
            a.startActivity(i);
            Toast.makeText(a, "轻量 CYL 编辑器", Toast.LENGTH_SHORT).show();
        } catch (Throwable t) {
            Toast.makeText(a, "打不开轻量 CYL 编辑器：" + t, Toast.LENGTH_LONG).show();
        }
    }
}
