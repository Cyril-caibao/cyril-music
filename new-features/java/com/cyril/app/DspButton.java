package com.cyril.app;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;

import com.multitrack.app.model.Project;
import com.multitrack.app.player.data.SongEntity;

import java.io.File;
import java.lang.reflect.Field;
import java.util.List;
import java.util.Locale;

/** 专业多轨编辑器右上角的 CYL 专属 3D/EQ 按钮：只有当前工程导入过 CYL 文件时才显示。 */
public final class DspButton {

    private static final String TAG = "cyr_dsp_fab";
    private static volatile String sCylPath;
    private static Activity sActivity;
    private static Button sButton;
    private static long sLastRefreshAt;

    private DspButton() {
    }

    /** CYL 工程挂到专业编辑器后，把源文件路径带过来，供 3D/EQ 面板直接写回。 */
    public static void setCylPath(String path) {
        sCylPath = path;
    }

    public static String getCylPath() {
        String p = sCylPath;
        return (p != null && new File(p).exists()) ? p : null;
    }

    /** 解析当前已导入 / 正在播放的 CYL 路径，供 DSP 面板直接写回。 */
    public static String resolveCurrentCyl(Activity a) {
        return currentCyl(a);
    }

    public static void attach(Activity a) {
        if (a == null) return;
        try { CyrSpectrum.attach(a); } catch (Throwable ignored) { }
        // Compose 重组会反复调用：同 Activity 已挂载时只刷新可见性，避免重复创建。
        if (sActivity == a && sButton != null && sButton.getParent() != null) {
            refreshVisibility(a);
            return;
        }
        try {
            View existing = a.getWindow().getDecorView().findViewWithTag(TAG);
            if (existing instanceof Button) {
                sActivity = a;
                sButton = (Button) existing;
                refreshVisibility(a, true);
                scheduleDelayedRefresh(a, 600L, 1600L);
                return;
            }

            final Button b = new Button(a);
            b.setText("CYL 3D · EQ");
            b.setTextSize(12);
            b.setTextColor(Color.parseColor("#D9F4FF"));
            b.setAllCaps(false);
            b.setMinWidth(0);
            b.setMinHeight(0);
            b.setPadding(dp(a, 14), 0, dp(a, 14), 0);
            b.setTag(TAG);
            // 不用带高光的静态九宫格，改成低反差半透明胶囊，贴专业编辑器的深色底。
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(Color.parseColor("#33131B28"));
            bg.setCornerRadius(dp(a, 20));
            bg.setStroke(dp(a, 1), Color.parseColor("#3DFFFFFF"));
            b.setBackground(bg);
            b.setBackgroundTintList(null);
            b.setElevation(0);
            b.setStateListAnimator(null);

            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(a, 116), dp(a, 40));
            lp.gravity = Gravity.TOP | Gravity.END;
            lp.topMargin = dp(a, 128);
            lp.rightMargin = dp(a, 12);
            a.addContentView(b, lp);
            sActivity = a;
            sButton = b;
            // 只有当前工程导入过 CYL 文件时才显示；未导入时完全隐藏（GONE，不占位不响应点击）
            refreshVisibility(a, true);
            // 工程恢复/异步载入后轨道可能晚于首次挂载才出现，补两次延迟刷新避免漏显
            scheduleDelayedRefresh(a, 600L, 1600L);
            CyrChannelMeter.attach(a);

            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Intent i = new Intent(a, DspActivity.class);
                    String p = currentCyl(a);
                    if (p != null) {
                        setCylPath(p);
                        i.putExtra("cyl", p);
                    }
                    a.startActivity(i);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    /** 4.1.4：离开多轨编辑界面时移除 CYL 3D/EQ 按钮与电平表，避免留在复用的 MainActivity 播放页上。 */
    public static void detach() {
        try { CyrSpectrum.detach(); } catch (Throwable ignored) { }
        try { CyrChannelMeter.detach(); } catch (Throwable ignored) { }
        Button b = sButton;
        sButton = null;
        sActivity = null;
        try {
            if (b != null && b.getParent() instanceof ViewGroup) {
                ((ViewGroup) b.getParent()).removeView(b);
            }
        } catch (Throwable ignored) { }
    }

    /** 刷新 CYL 按钮显隐：只有当前编辑器工程确实导入过 CYL 才显示。 */
    private static void refreshVisibility(Activity a) {
        refreshVisibility(a, false);
    }

    private static void refreshVisibility(Activity a, boolean force) {
        try {
            Button b = sButton;
            if (b == null) return;
            long now = SystemClock.uptimeMillis();
            if (!force && now - sLastRefreshAt < 500L) return;
            sLastRefreshAt = now;
            boolean show = hasCylInEditor(a);
            if (show) {
                String p = currentCyl(a);
                if (p != null) setCylPath(p);
            }
            b.setVisibility(show ? View.VISIBLE : View.GONE);
            b.setAlpha(1f);
        } catch (Throwable ignored) {
        }
    }

    /** CYL 导入流程登记完文件 / 缓冲后调用，让按钮立刻出现或隐藏。 */
    public static void onCylImported() {
        final Activity a = sActivity;
        if (a == null) return;
        try {
            if (a.isFinishing() || a.isDestroyed()) return;
            a.runOnUiThread(new Runnable() {
                @Override public void run() {
                    refreshVisibility(a, true);
                    // 导入时轨道/片段可能稍后才挂进工程，延后两次强制刷新避免按钮漏显
                    try {
                        View dv = a.getWindow().getDecorView();
                        dv.postDelayed(new Runnable() {
                            @Override public void run() { refreshVisibility(a, true); }
                        }, 600L);
                        dv.postDelayed(new Runnable() {
                            @Override public void run() { refreshVisibility(a, true); }
                        }, 1600L);
                    } catch (Throwable ignored) { }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    /**
     * 当前工程是否导入过 CYL：
     * 1) Activity 直接带着 .cyl 路径打开；
     * 2) 工程里存在导入 CYL 时登记的缓冲（CylTarget.buffers），说明当前工程确实包含导入的 CYL 轨道。
     * 仅凭上次记住的 CYL 路径不会再显示按钮。
     */
    private static void scheduleDelayedRefresh(final Activity a, long... delays) {
        try {
            View dv = a.getWindow().getDecorView();
            for (long d : delays) {
                dv.postDelayed(new Runnable() {
                    @Override public void run() { refreshVisibility(a, true); }
                }, d);
            }
        } catch (Throwable ignored) { }
    }

    private static boolean hasCylInEditor(Activity a) {
        try {
            Bundle ex = a.getIntent() == null ? null : a.getIntent().getExtras();
            if (ex != null) {
                for (String key : new String[]{"cyl", "cyl_path", "path", "file", "audioPath", "audio_path"}) {
                    String p = ex.getString(key);
                    if (p != null && p.toLowerCase(Locale.US).endsWith(".cyl")) return true;
                }
            }
        } catch (Throwable ignored) { }
        try {
            Uri data = a.getIntent() == null ? null : a.getIntent().getData();
            if (data != null) {
                String p = data.getPath();
                if (p != null && p.toLowerCase(Locale.US).endsWith(".cyl")) return true;
            }
        } catch (Throwable ignored) { }
        try {
            CylTarget.Info info = CylTarget.current(a);
            if (info != null && info.buffers != null && !info.buffers.isEmpty()) {
                java.util.List<?> tracks = null;
                try { tracks = Project.INSTANCE.getTracks(); } catch (Throwable ignored) { }
                if (tracks != null) {
                    for (Object to : tracks) {
                        if (to == null) continue;
                        Object clips = to.getClass().getMethod("getClips").invoke(to);
                        if (!(clips instanceof java.util.List)) continue;
                        for (Object co : (java.util.List<?>) clips) {
                            if (co == null) continue;
                            Object bid = co.getClass().getMethod("getBufferId").invoke(co);
                            if (bid instanceof String && info.buffers.contains(bid)) return true;
                        }
                    }
                }
            }
        } catch (Throwable ignored) { }
        return false;
    }

    /** 优先取 Intent/编辑器工程/播放器当前歌曲，最后才回退到上次记住的路径。 */
    private static String currentCyl(Activity a) {
        try {
            Bundle ex = a.getIntent() == null ? null : a.getIntent().getExtras();
            if (ex != null) {
                for (String key : new String[]{"cyl", "cyl_path", "path", "file", "audioPath", "audio_path"}) {
                    String p = ex.getString(key);
                    if (p != null && p.toLowerCase(Locale.US).endsWith(".cyl")) return p;
                }
            }
        } catch (Throwable ignored) { }
        try {
            Uri data = a.getIntent() == null ? null : a.getIntent().getData();
            if (data != null) {
                String p = data.getPath();
                if (p != null && p.toLowerCase(Locale.US).endsWith(".cyl")) return p;
            }
        } catch (Throwable ignored) { }
        try {
            Field f = a.getClass().getDeclaredField("cylFile");
            f.setAccessible(true);
            Object v = f.get(a);
            if (v instanceof File) return ((File) v).getAbsolutePath();
        } catch (Throwable ignored) {
        }
        try {
            // 专业编辑器通过 DawImport 导入 CYL 后记录在当前目标里，优先于播放器里的旧歌曲。
            String target = CylTarget.readablePath(a);
            if (target != null && new File(target).exists()) return target;
        } catch (Throwable ignored) {
        }
        try {
            Object app = AppCtxProvider.app();
            if (app == null) app = a.getApplicationContext();
            Object container = app.getClass().getMethod("getContainer").invoke(app);
            Object playback = container.getClass().getMethod("getPlayback").invoke(container);
            Object flow = playback.getClass().getMethod("getState").invoke(playback);
            Object ui = flow.getClass().getMethod("getValue").invoke(flow);
            int index = ((Integer) ui.getClass().getMethod("getIndex").invoke(ui)).intValue();
            Field songsField = playback.getClass().getDeclaredField("songs");
            songsField.setAccessible(true);
            Object songsObj = songsField.get(playback);
            if (songsObj instanceof List) {
                List<?> songs = (List<?>) songsObj;
                if (index >= 0 && index < songs.size()) {
                    Object song = songs.get(index);
                    if (song instanceof SongEntity) {
                        String path = ((SongEntity) song).getPath();
                        if (path != null && path.toLowerCase(Locale.US).endsWith(".cyl")) return path;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        String saved = sCylPath;
        if (saved != null && new File(saved).exists()) return saved;
        return null;
    }

    private static int dp(Activity a, int v) {
        return (int) (v * a.getResources().getDisplayMetrics().density + 0.5f);
    }
}
