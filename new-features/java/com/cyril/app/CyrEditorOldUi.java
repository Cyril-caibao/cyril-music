package com.cyril.app;

import android.content.Context;
import android.widget.Toast;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotStateKt;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;

/**
 * 4.1.9：多轨音乐编辑界面「恢复旧版界面」独立按钮开关。
 *
 * 与全局 Glasmio 开关解耦：只控制 Compose 多轨编辑器（EditorScreen）的玻璃皮肤。
 * 开启（true）= 恢复旧版深色多轨编辑界面；关闭（false）= 使用 Glasmio 玻璃多轨界面。
 * 写入 SharedPreferences(cyr_ui/editor_old_ui)，同时同步 Compose MutableState，
 * 设置页开关与多轨编辑界面实时联动，无需重启。
 */
public final class CyrEditorOldUi {
    private static final String FILE = "cyr_ui";
    private static final String KEY = "editor_old_ui";
    private static volatile MutableState<Boolean> OLD;

    private CyrEditorOldUi() { }

    public static boolean isOldPref(Context c) {
        try {
            return c.getSharedPreferences(FILE, Context.MODE_PRIVATE).getBoolean(KEY, false);
        } catch (Throwable t) {
            return false;
        }
    }

    private static void writePref(Context c, boolean old) {
        try {
            c.getSharedPreferences(FILE, Context.MODE_PRIVATE).edit().putBoolean(KEY, old).apply();
        } catch (Throwable ignored) { }
    }

    public static MutableState<Boolean> state() {
        MutableState<Boolean> s = OLD;
        if (s != null) return s;
        synchronized (CyrEditorOldUi.class) {
            s = OLD;
            if (s == null) {
                try {
                    Context c = AppCtxProvider.app();
                    boolean init = c != null && isOldPref(c);
                    s = SnapshotStateKt.mutableStateOf(Boolean.valueOf(init),
                            SnapshotStateKt.structuralEqualityPolicy());
                } catch (Throwable ignored) { s = null; }
                if (s != null) OLD = s;
            }
            return s;
        }
    }

    /** 供 Compose 组合期间读取；会订阅 Compose 快照，状态变化时触发重组。 */
    public static boolean isOldState() {
        try {
            MutableState<Boolean> s = state();
            if (s != null) {
                Boolean v = s.getValue();
                return v != null && v.booleanValue();
            }
        } catch (Throwable ignored) { }
        try {
            Context c = AppCtxProvider.app();
            return c != null && isOldPref(c);
        } catch (Throwable ignored) { return false; }
    }

    /** 统一写入口：同时落盘偏好并更新 Compose 状态。 */
    public static void setOldState(boolean old) {
        try {
            Context c = AppCtxProvider.app();
            if (c != null) writePref(c, old);
        } catch (Throwable ignored) { }
        try {
            MutableState<Boolean> s = state();
            if (s != null) s.setValue(Boolean.valueOf(old));
        } catch (Throwable ignored) { }
    }

    /** 设置页 SettingsToggleRow 的 onCheckedChange 回调。 */
    public static final class Toggle implements Function1<Boolean, Unit> {
        public Toggle() { }

        @Override public Unit invoke(Boolean value) {
            boolean on = value != null && value.booleanValue();
            setOldState(on);
            try {
                Context c = CyrActivityRef.context();
                if (c == null) c = AppCtxProvider.app();
                if (c != null) {
                    Toast.makeText(c, on ? "已开启多轨音乐编辑旧版界面"
                                    : "已关闭多轨音乐编辑旧版界面：恢复 Glasmio 玻璃界面",
                            Toast.LENGTH_SHORT).show();
                }
            } catch (Throwable ignored) { }
            return Unit.INSTANCE;
        }
    }
}
