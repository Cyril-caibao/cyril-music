package com.cyril.app;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.widget.Button;
import android.widget.Toast;

/**
 * 三界面切换：播放（CyrilMusic 主界面） / 多轨（CYL 编辑器） / CYR（CyrilCodec 主界面）。
 * 两个自有界面顶部共用一条三芯片导航条，点谁去谁。
 */
final class Nav {
    static final int PLAY = 0, CYL = 1, CYR = 2;

    /** 合并包里 CyrilMusic 的主界面；独立装 CyrilCodec 时不存在，按不可用处理。 */
    static final String PLAYER_PKG = "com.multitrack.app";
    static final String PLAYER_CLS = "com.multitrack.app.MainActivity";

    private Nav() {}

    static boolean hasPlayer(Context c) {
        try {
            c.getPackageManager().getActivityInfo(new ComponentName(PLAYER_PKG, PLAYER_CLS), 0);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    static void openPlayer(Context c) {
        if (!hasPlayer(c)) {
            Toast.makeText(c, "当前是独立版，播放界面在 CyrilMusic 里", Toast.LENGTH_SHORT).show();
            return;
        }
        DawSwitch.openPlayer(c);
    }

    /** 原版专业多轨 DAW（不是我们那个轻量 CYL 编辑器）。 */
    static void openDaw(Context c) {
        if (!hasPlayer(c)) {
            Toast.makeText(c, "当前是独立版，多轨界面在 CyrilMusic 里", Toast.LENGTH_SHORT).show();
            return;
        }
        DawSwitch.openDaw(c);
    }

    /** 我们自己的 CYR 主界面。 */
    static void openCyr(Context c) { DawSwitch.openCyr(c); }

    /** 长按音符：三选一，直接跳任意界面。 */
    static void choose(Context c, int cur) {
        final String[] items = {"播放界面", "多轨 DAW（原版）", "CYR 主界面"};
        new android.app.AlertDialog.Builder(c)
                .setTitle("去哪个界面")
                .setItems(items, (d, which) -> {
                    if (which == 0) openPlayer(c);
                    else if (which == 1) openDaw(c);
                    else openCyr(c);
                })
                .show();
    }

    /** 高亮当前界面，其它两个压暗。 */
    static void mark(int cur, Button play, Button cyl, Button cyr) {
        int on = 0xFFF2F7FF, off = 0xFF8FA3B8;
        if (play != null) play.setTextColor(cur == PLAY ? on : off);
        if (cyl != null) cyl.setTextColor(cur == CYL ? on : off);
        if (cyr != null) cyr.setTextColor(cur == CYR ? on : off);
        if (play != null && !hasPlayer(play.getContext())) play.setAlpha(0.4f);
    }
}
