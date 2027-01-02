package com.cyril.app;

import android.content.Context;
import android.widget.Toast;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotStateKt;

import kotlin.Unit;
import kotlin.jvm.functions.Function1;

/**
 * 4.1.7：黑胶唱片主题的「设置页按钮开关」与播放页实时联动。
 *
 * 关键点：把是否开启黑胶唱片机放进 Compose MutableState，而不是只写 SharedPreferences。
 * 设置页的开关行与播放页的封面包装器都在 composition 中读取 isEnabledState()，
 * 因此点开关后设置页开关状态立即刷新，回到播放页时封面也在原 Activity 内直接切换，
 * 无需重启应用；关闭后恢复以前版本的播放界面（原版圆角方形封面）。
 */
public final class CyrVinylUi {
    private static volatile MutableState<Boolean> ENABLED;

    private CyrVinylUi() { }

    public static MutableState<Boolean> state() {
        MutableState<Boolean> s = ENABLED;
        if (s != null) return s;
        synchronized (CyrVinylUi.class) {
            s = ENABLED;
            if (s == null) {
                try {
                    s = SnapshotStateKt.mutableStateOf(Boolean.valueOf(CyrVinylPrefs.isEnabled()),
                            SnapshotStateKt.structuralEqualityPolicy());
                } catch (Throwable ignored) { s = null; }
                if (s != null) ENABLED = s;
            }
            return s;
        }
    }

    /** 供 Compose 组合期间读取；会订阅 Compose 快照，状态变化时触发重组。 */
    public static boolean isEnabledState() {
        try {
            MutableState<Boolean> s = state();
            if (s != null) {
                Boolean v = s.getValue();
                return v != null && v.booleanValue();
            }
        } catch (Throwable ignored) { }
        try { return CyrVinylPrefs.isEnabled(); } catch (Throwable ignored) { return true; }
    }

    /** 统一写入口：同时落盘偏好并更新 Compose 状态，播放页/设置页立即同步。 */
    public static void setEnabledState(boolean enabled) {
        try {
            Context c = AppCtxProvider.app();
            CyrVinylPrefs.setStyle(c, enabled ? CyrVinylPrefs.STYLE_VINYL : CyrVinylPrefs.STYLE_OFF);
        } catch (Throwable ignored) { }
        try {
            MutableState<Boolean> s = state();
            if (s != null) s.setValue(Boolean.valueOf(enabled));
        } catch (Throwable ignored) { }
    }

    /** 预初始化（可在非组合线程调用），避免第一帧在组合里创建状态。 */
    public static void ensureInitialized() {
        try { state(); } catch (Throwable ignored) { }
    }

    /** 设置页 SettingsToggleRow 的 onCheckedChange 回调。 */
    public static final class Toggle implements Function1<Boolean, Unit> {
        public Toggle() { }

        @Override public Unit invoke(Boolean value) {
            boolean on = value != null && value.booleanValue();
            setEnabledState(on);
            try {
                Context c = CyrActivityRef.context();
                if (c == null) c = AppCtxProvider.app();
                if (c != null) {
                    Toast.makeText(c, on ? "已开启黑胶唱片主题：播放页显示黑胶唱片机"
                                    : "已关闭黑胶唱片主题：已恢复以前版本的播放界面",
                            Toast.LENGTH_SHORT).show();
                }
            } catch (Throwable ignored) { }
            return Unit.INSTANCE;
        }
    }
}
