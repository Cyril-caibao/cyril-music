package com.cyril.app;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.os.Build;

/** CYL 后台解码的实时进度通知（带进度条）。通知权限未开时静默跳过，Toast 兜底。 */
final class CyrDecodeNotify {
    private static final String CHANNEL = "cyr_cyl_decode";
    private static final int NOTIFY_ID = 0x43594C01;

    private CyrDecodeNotify() {
    }

    static void update(Context c, String title, String text, int pct) {
        if (c == null) return;
        try {
            NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm == null) return;
            if (Build.VERSION.SDK_INT >= 26) {
                if (nm.getNotificationChannel(CHANNEL) == null) {
                    NotificationChannel ch = new NotificationChannel(CHANNEL, "CYL 解码进度",
                            NotificationManager.IMPORTANCE_LOW);
                    ch.setShowBadge(false);
                    ch.setSound(null, null);
                    nm.createNotificationChannel(ch);
                }
            }
            Notification.Builder b;
            if (Build.VERSION.SDK_INT >= 26) b = new Notification.Builder(c, CHANNEL);
            else b = new Notification.Builder(c);
            b.setSmallIcon(android.R.drawable.stat_sys_download);
            b.setContentTitle(title == null || title.length() == 0 ? "CYL 解码" : title);
            b.setContentText(text);
            b.setOnlyAlertOnce(true);
            b.setOngoing(true);
            b.setShowWhen(false);
            b.setProgress(100, Math.max(0, Math.min(100, pct)), false);
            if (Build.VERSION.SDK_INT < 26) b.setPriority(Notification.PRIORITY_LOW);
            nm.notify(NOTIFY_ID, b.build());
        } catch (Throwable ignored) {
        }
    }

    static void cancel(Context c) {
        if (c == null) return;
        try {
            NotificationManager nm = (NotificationManager) c.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) nm.cancel(NOTIFY_ID);
        } catch (Throwable ignored) {
        }
    }
}
