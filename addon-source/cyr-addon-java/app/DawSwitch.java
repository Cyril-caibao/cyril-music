package com.cyril.app;

import android.content.Context;
import android.content.Intent;
import android.widget.Toast;
import java.lang.reflect.Method;

/** 原版 CyrilRoot 的状态机补丁：FAB 与"编辑/播放"入口。 */
public final class DawSwitch {
    private static volatile int pending = 0;

    private DawSwitch() {}

    /** 下次打开原版界面时是否直接进 DAW（由我们的导航条调用）。 */
    public static void setNextEditing(boolean b) { pending = b ? 1 : 0; }

    /** 原版 CyrilRoot 里 remember { mutableStateOf(editing) } 的初值，读一次即复位。 */
    public static int initialEditing() {
        int v = pending;
        pending = 0;
        return v;
    }

    /** 原版右下角绿色音符 FAB：播放界面 → DAW；DAW → CYR 主界面。 */
    public static void onFab(Object state) {
        try {
            Method g = state.getClass().getMethod("getValue");
            Object v = g.invoke(state);
            boolean editing = v instanceof Boolean && (Boolean) v;
            if (!editing) {
                Method s = state.getClass().getMethod("setValue", Object.class);
                s.invoke(state, Boolean.TRUE);
                return;
            }
            openCyr(AppCtxProvider.app());
        } catch (Throwable t) {
            Toast.makeText(AppCtxProvider.app(), "切换失败：" + t, Toast.LENGTH_SHORT).show();
        }
    }

    /** 打开原版播放/多轨界面（同一个 Activity，用静态标志决定进来是播放页还是 DAW）。 */
    public static void openDaw(Context c) { launch(c, true); }
    public static void openPlayer(Context c) { launch(c, false); }

    private static void launch(Context c, boolean editor) {
        if (c == null) return;
        setNextEditing(editor);
        try {
            Intent i = new Intent();
            i.setClassName("com.multitrack.app", "com.multitrack.app.MainActivity");
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) {
            Toast.makeText(c, "打不开 CyrilMusic：" + t.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    /** 打开我们自己的 CYR 主界面。 */
    public static void openCyr(Context c) {
        if (c == null) return;
        try {
            Intent i = new Intent();
            i.setClassName(c.getPackageName(), "com.cyril.app.MainActivity");
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            c.startActivity(i);
        } catch (Throwable t) {
            Toast.makeText(c, "打不开 CYR 界面：" + t.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }
}
