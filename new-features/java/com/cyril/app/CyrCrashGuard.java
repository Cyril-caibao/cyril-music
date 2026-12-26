package com.cyril.app;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;

/**
 * 多轨编辑器错误护栏：把菜单构建、菜单项点击里的异常截住，转成可见的错误提示并落盘日志，
 * 避免直接闪退；同时安装全局未捕获异常记录器，便于定位剩余问题。
 */
public final class CyrCrashGuard {
    private static final String TAG = "CyrCrashGuard";
    private static final String LOG_FILE = "cyr_last_error.txt";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile boolean installed;
    private static volatile Method auGroupsMethod;

    private CyrCrashGuard() {
    }

    /** 在 Application.onCreate 中调用：记录未捕获异常到文件（仍交给系统默认流程，不破坏进程状态）。 */
    public static void install() {
        if (installed) return;
        installed = true;
        try {
            final Thread.UncaughtExceptionHandler previous = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() {
                @Override public void uncaughtException(Thread t, Throwable e) {
                    try {
                        String where = "未捕获异常/" + (t == null ? "?" : t.getName());
                        saveLog(where, e);
                        showToast("程序异常：" + brief(e) + "（已记录 " + LOG_FILE + "）");
                    } catch (Throwable ignored) {
                    }
                    if (previous != null) {
                        previous.uncaughtException(t, e);
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    public static void report(Throwable t) {
        report("多轨编辑器", t);
    }

    public static void report(String where, Throwable t) {
        Throwable real = unwrap(t);
        String detail = brief(real);
        saveLog(where, real);
        Log.e(TAG, "[" + where + "] " + detail, real);
        showToast("出错了（" + where + "）：" + detail + "\n已写入 " + LOG_FILE);
    }

    /** 安全构建效果菜单：如果 auGroups 抛异常，返回空菜单并弹出错误信息，而不是让 Compose 崩溃。 */
    public static List auGroupsSafe(Object state) {
        try {
            Method m = auGroupsMethod;
            if (m == null) {
                Class<?> bc = Class.forName("com.multitrack.app.ui.BarsKt");
                Class<?> ec = Class.forName("com.multitrack.app.ui.EditorState");
                m = bc.getDeclaredMethod("auGroups", ec);
                m.setAccessible(true);
                auGroupsMethod = m;
            }
            Object r = m.invoke(null, state);
            if (r instanceof List) return shapeMenu((List) r);
            return new ArrayList();
        } catch (Throwable t) {
            report("效果菜单构建", unwrap(t));
            return new ArrayList();
        }
    }


    /**
     * 效果菜单整理（4.0.50）：
     * 1) 删除 VST 与 批处理 两个入口；
     * 2) 取消「融合效果」大类，把其中的效果归入现有分类：
     *    ACE Reverb / GVerb → 混响；ACE Delay → 延迟与回声；WahWah → 调制；
     *    Bass Boost → 滤波与均衡；Stereo Matrix → 立体声声像；Bitcrush → 特殊效果；
     * 3) 原「诊断」里的静音检测 / 删除静音归到「静音」分类。
     */
    private static List shapeMenu(List raw) {
        try {
            LinkedHashMap<String, List<Object>> cats = new LinkedHashMap<>();
            List<Object> fusion = new ArrayList<>();
            for (Object pair : raw) {
                String name = pairName(pair);
                List items = pairItems(pair);
                if (name == null) continue;
                if ("VST".equals(name) || "批处理".equals(name)) continue;
                if ("融合效果".equals(name)) {
                    if (items != null) fusion.addAll(items);
                    continue;
                }
                List<Object> list = new ArrayList<>();
                if (items != null) list.addAll(items);
                if ("诊断".equals(name)) {
                    List<Object> silence = new ArrayList<>();
                    List<Object> rest = new ArrayList<>();
                    for (Object it : list) {
                        String lbl = itemLabel(it);
                        if (lbl != null && lbl.contains("静音")) silence.add(it);
                        else rest.add(it);
                    }
                    if (!silence.isEmpty()) cats.put("静音", silence);
                    if (!rest.isEmpty()) cats.put(name, rest);
                    continue;
                }
                cats.put(name, list);
            }
            for (Object it : fusion) {
                String lbl = itemLabel(it);
                if (lbl == null) lbl = "";
                String target = "特殊效果";
                if (lbl.contains("ACE Reverb") || lbl.contains("GVerb")) target = "混响";
                else if (lbl.contains("ACE Delay")) target = "延迟与回声";
                else if (lbl.contains("WahWah")) target = "调制";
                else if (lbl.contains("Bass Boost")) target = "滤波与均衡";
                else if (lbl.contains("Stereo Matrix")) target = "立体声声像";
                else if (lbl.contains("Bitcrush")) target = "特殊效果";
                List<Object> dst = cats.get(target);
                if (dst == null) {
                    dst = new ArrayList<>();
                    cats.put(target, dst);
                }
                dst.add(it);
            }
            Class<?> pairCls = Class.forName("kotlin.Pair");
            Constructor<?> ctor = pairCls.getConstructor(Object.class, Object.class);
            ArrayList<Object> out = new ArrayList<>();
            for (java.util.Map.Entry<String, List<Object>> e : cats.entrySet()) {
                out.add(ctor.newInstance(e.getKey(), e.getValue()));
            }
            return out;
        } catch (Throwable t) {
            report("效果菜单整理", t);
            return raw;
        }
    }

    private static String pairName(Object pair) {
        if (pair == null) return null;
        try {
            Object v = pair.getClass().getMethod("getFirst").invoke(pair);
            return v instanceof String ? (String) v : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    @SuppressWarnings("rawtypes")
    private static List pairItems(Object pair) {
        if (pair == null) return null;
        try {
            Object v = pair.getClass().getMethod("getSecond").invoke(pair);
            return v instanceof List ? (List) v : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String itemLabel(Object item) {
        if (item == null) return null;
        try {
            Object v = item.getClass().getMethod("getLabel").invoke(item);
            if (v instanceof String) return (String) v;
        } catch (Throwable ignored) {
        }
        return String.valueOf(item);
    }

    public static String brief(Throwable t) {
        if (t == null) return "未知错误";
        String name = t.getClass().getSimpleName();
        String msg = t.getMessage();
        StackTraceElement[] st = t.getStackTrace();
        String frame = (st != null && st.length > 0) ? st[0].toString() : "";
        return name + (msg == null || msg.length() == 0 ? "" : ": " + msg)
                + (frame.length() == 0 ? "" : " @ " + frame);
    }

    private static Throwable unwrap(Throwable t) {
        Throwable cur = t;
        int guard = 0;
        while (cur instanceof InvocationTargetException && cur.getCause() != null && guard++ < 8) {
            cur = cur.getCause();
        }
        return cur == null ? new RuntimeException("未知错误") : cur;
    }

    private static void saveLog(String where, Throwable t) {
        try {
            Context ctx = AppCtxProvider.app();
            if (ctx == null) return;
            File dir = ctx.getFilesDir();
            if (dir == null) return;
            File f = new File(dir, LOG_FILE);
            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            pw.println("==== " + new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(new Date())
                    + " [" + where + "] ====");
            if (t != null) t.printStackTrace(pw);
            pw.flush();
            String text = sw.toString();
            try (FileOutputStream out = new FileOutputStream(f, true)) {
                // 日志只保留最近约 64KB
                if (f.length() > 96 * 1024) {
                    try { f.delete(); } catch (Throwable ignored) { }
                    out.getChannel().truncate(0);
                }
                out.write(text.getBytes("UTF-8"));
            }
        } catch (Throwable ignored) {
        }
    }

    private static void showToast(final String msg) {
        try {
            Runnable r = new Runnable() {
                @Override public void run() {
                    try {
                        Context ctx = AppCtxProvider.app();
                        if (ctx != null) {
                            Toast.makeText(ctx, msg, Toast.LENGTH_LONG).show();
                        }
                    } catch (Throwable ignored) {
                    }
                }
            };
            if (Looper.myLooper() == Looper.getMainLooper()) r.run();
            else MAIN.post(r);
        } catch (Throwable ignored) {
        }
    }
}