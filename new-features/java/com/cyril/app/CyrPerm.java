package com.cyril.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.widget.Toast;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/** 启动权限：音乐读取 + 所有文件访问；授权后立即重新扫描并恢复上次队列。 */
public final class CyrPerm {

    private static final String PREFS = "cyr_boot";
    private static final String KEY_TS = "ask_all_files_ts_v405";
    private static final long GAP_MS = 12 * 3600_000L;
    private static final String TAG = "CyrPerm";
    public static final int REQ = 1008;
    private static boolean lastManager = false;
    private static boolean lastAudio = false;

    private CyrPerm() {
    }

    /** 在 MainActivity.onCreate 调用：先要音频读取权限，再引导“所有文件访问”。 */
    public static void requestStartup(Activity a) {
        if (a == null) return;
        CyrActivityRef.set(a);
        CyrEditorGlass.installWindow(a);
        try {
            lastManager = Build.VERSION.SDK_INT >= 30 && Environment.isExternalStorageManager();
            lastAudio = audioGranted(a);
            if (Build.VERSION.SDK_INT >= 33) {
                if (!granted(a, "android.permission.READ_MEDIA_AUDIO")) {
                    a.requestPermissions(new String[]{"android.permission.READ_MEDIA_AUDIO"}, REQ);
                    return;
                }
            } else {
                List<String> need = new ArrayList<>();
                if (!granted(a, "android.permission.READ_EXTERNAL_STORAGE")) {
                    need.add("android.permission.READ_EXTERNAL_STORAGE");
                }
                if (Build.VERSION.SDK_INT <= 28 && !granted(a, "android.permission.WRITE_EXTERNAL_STORAGE")) {
                    need.add("android.permission.WRITE_EXTERNAL_STORAGE");
                }
                if (!need.isEmpty()) {
                    a.requestPermissions(need.toArray(new String[0]), REQ);
                    return;
                }
            }
            ensure(a);
        } catch (Throwable t) {
            Log.w(TAG, "requestStartup failed", t);
        }
    }

    /** MainActivity.onRequestPermissionsResult 转发到这里。 */
    public static void onRequestResult(Activity a, int code, int[] grantResults) {
        if (a == null || code != REQ) return;
        boolean ok = grantResults != null && grantResults.length > 0;
        if (ok) {
            for (int r : grantResults) {
                if (r != PackageManager.PERMISSION_GRANTED) {
                    ok = false;
                    break;
                }
            }
        }
        if (!ok) {
            toast(a, "需要音乐读取权限，否则无法扫描和恢复播放");
            openAppSettings(a);
            return;
        }
        ensure(a);
        rescan(a);
    }

    private static long lastResumeScanAt;

    /** 从设置页返回且刚授权时立刻重扫；平时回到前台也节流重扫，保证新生成的 CYR/CYL 及时出现在“全部歌曲”。 */
    public static void onResume(Activity a) {
        if (a == null) return;
        CyrActivityRef.set(a);
        CyrEditorGlass.installWindow(a);
        try {
            boolean need = false;
            if (Build.VERSION.SDK_INT >= 30) {
                boolean audio = audioGranted(a);
                boolean now = Environment.isExternalStorageManager();
                need = (audio && !lastAudio) || (now && !lastManager);
                lastAudio = audio;
                lastManager = now;
            }
            // 4.2.0：去掉“回前台超过 3 秒就全量重扫”的策略。
            // 该策略会让每次从多轨编辑 / CYR 返回都强制重扫曲库（取消旧扫描、重新读全盘标签），
            // 既拖慢返回后的操作，也会在扫描完成分支触发恢复逻辑。仅在刚获得新权限时才补扫；
            // 应用内导出/生成 CYR・CYL 由 refreshLibrary() 精确触发。
            if (need) {
                rescan(a);
            }
        } catch (Throwable t) {
            Log.w(TAG, "onResume failed", t);
        }
    }

    /** 「所有文件访问」权限引导：未授权时每 12 小时提示一次。 */
    public static void ensure(Context ctx) {
        if (ctx == null || Build.VERSION.SDK_INT < 30) return;
        try {
            if (Environment.isExternalStorageManager()) return;
            SharedPreferences sp = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            long now = System.currentTimeMillis();
            if (now - sp.getLong(KEY_TS, 0L) < GAP_MS) return;
            sp.edit().putLong(KEY_TS, now).apply();

            final Context app = ctx.getApplicationContext();
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                @Override
                public void run() {
                    try {
                        Toast.makeText(app, "请开启「所有文件访问」，CYL/CYR 才能被扫描、播放和改写标签", Toast.LENGTH_LONG).show();
                    } catch (Throwable ignored) {
                    }
                }
            });
            Intent i;
            try {
                i = new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                        Uri.parse("package:" + ctx.getPackageName()));
            } catch (Throwable t) {
                i = new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION);
            }
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ctx.startActivity(i);
            Log.i(TAG, "ask all-files access");
        } catch (Throwable t) {
            Log.w(TAG, "ask all-files failed", t);
        }
    }

    /** 授权后强制重扫；扫描成功分支里会恢复上次队列和进度。 */
    private static void rescan(Activity a) {
        rescanCtx(a);
    }

    private static void rescanCtx(Context ctx) {
        try {
            if (ctx == null) return;
            Object app = ctx.getApplicationContext();
            Method getContainer = app.getClass().getMethod("getContainer");
            Object container = getContainer.invoke(app);
            Method ensureIndexed = container.getClass().getMethod("ensureIndexed", boolean.class);
            ensureIndexed.invoke(container, true);
        } catch (Throwable t) {
            Log.w(TAG, "rescan failed", t);
        }
    }

    /** 应用内导出/生成 CYR・CYL 后调用：稍等文件索引落盘再触发一次曲库刷新。 */
    public static void refreshLibrary() {
        try {
            final Context ctx = AppCtxProvider.app();
            if (ctx == null) return;
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                @Override
                public void run() {
                    rescanCtx(ctx);
                }
            }, 700L);
        } catch (Throwable t) {
            Log.w(TAG, "refreshLibrary failed", t);
        }
    }

    private static boolean audioGranted(Context ctx) {
        if (Build.VERSION.SDK_INT >= 33) return granted(ctx, "android.permission.READ_MEDIA_AUDIO");
        return granted(ctx, "android.permission.READ_EXTERNAL_STORAGE");
    }

    private static boolean granted(Context ctx, String permission) {
        try {
            return ctx.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void openAppSettings(Activity a) {
        try {
            Intent i = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                    Uri.parse("package:" + a.getPackageName()));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            a.startActivity(i);
        } catch (Throwable ignored) {
        }
    }

    private static void toast(final Context ctx, final String msg) {
        new Handler(Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                try {
                    Toast.makeText(ctx, msg, Toast.LENGTH_LONG).show();
                } catch (Throwable ignored) {
                }
            }
        });
    }
}
