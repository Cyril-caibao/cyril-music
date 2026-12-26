package com.arthenica.smartexception.java;

import java.io.PrintWriter;
import java.io.StringWriter;

/**
 * 最小兼容实现：ffmpeg-kit 的 classes.jar 只带了 ffmpegkit 本体，
 * 但 FFmpegKitConfig/NativeLoader 等静态初始化会调用 smart-exception-java 的
 * registerRootPackage / getStackTraceString，缺少时会直接 NoClassDefFoundError。
 */
public final class Exceptions {
    private static volatile String rootPackage = "";

    private Exceptions() {
    }

    public static void registerRootPackage(String packageName) {
        rootPackage = packageName == null ? "" : packageName;
    }

    public static void registerRootPackage(Class<?> clazz) {
        if (clazz != null) registerRootPackage(clazz.getPackage() == null ? "" : clazz.getPackage().getName());
    }

    public static String rootPackage() {
        return rootPackage;
    }

    public static String getStackTraceString(Throwable throwable) {
        if (throwable == null) return "";
        try {
            StringWriter sw = new StringWriter();
            PrintWriter pw = new PrintWriter(sw);
            throwable.printStackTrace(pw);
            pw.flush();
            return sw.toString();
        } catch (Throwable t) {
            return String.valueOf(throwable);
        }
    }
}
