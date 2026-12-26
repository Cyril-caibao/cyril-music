package com.cyril.app;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.os.Handler;
import android.os.Looper;

import com.cyril.codec.HiFi;

import java.io.File;

/**
 * 高保真档播放器：把 .cyr 里的原始媒体抽出来交给系统 MediaPlayer。
 * 系统解码器负责 AAC / MP3 / FLAC，音质就是源文件的音质（转码档除外）。
 */
public final class HiFiPlayer {

    public interface Listener {
        void onState(int state, String msg);

        void onProgress(long posMs, long totalMs);
    }

    public static final int IDLE = 0, BUFFERING = 1, PLAYING = 2, PAUSED = 3, ENDED = 4, ERROR = 5;

    private final Context ctx;
    private final File dir;
    private final Listener listener;
    private final Handler ui = new Handler(Looper.getMainLooper());

    private MediaPlayer mp;
    private int state = IDLE;
    private String title = "";
    private File current;
    private final Runnable tick = new Runnable() {
        @Override
        public void run() {
            if (mp == null) return;
            try {
                if (state == PLAYING) {
                    listener.onProgress(mp.getCurrentPosition(), mp.getDuration());
                    ui.postDelayed(this, 200);
                }
            } catch (Exception ignored) {
            }
        }
    };

    public HiFiPlayer(Context ctx, File dir, Listener l) {
        this.ctx = ctx.getApplicationContext();
        this.dir = dir;
        this.listener = l;
    }

    public int state() {
        return state;
    }

    public String title() {
        return title;
    }

    public File current() {
        return current;
    }

    public boolean isActive() {
        return mp != null;
    }

    private void setState(int s, String msg) {
        state = s;
        ui.post(() -> listener.onState(s, msg));
    }

    public void open(final File file, final String name) {
        stop();
        title = name == null ? "" : name;
        current = file;
        setState(BUFFERING, "载入 " + title);
        ui.post(() -> {
            try {
                MediaPlayer p = new MediaPlayer();
                p.setAudioAttributes(new AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_MEDIA)
                        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                        .build());
                p.setDataSource(file.getAbsolutePath());
                p.setOnCompletionListener(m -> setState(ENDED, "播放结束"));
                p.setOnErrorListener((m, what, extra) -> {
                    setState(ERROR, "播放失败 (" + what + "/" + extra + ")");
                    return true;
                });
                p.setOnPreparedListener(m -> {
                    try {
                        m.start();
                        setState(PLAYING, "播放中");
                        ui.removeCallbacks(tick);
                        ui.post(tick);
                    } catch (Exception e) {
                        setState(ERROR, "播放失败：" + e.getMessage());
                    }
                });
                p.prepareAsync();
                mp = p;
            } catch (Exception e) {
                setState(ERROR, "打不开：" + e.getMessage());
            }
        });
    }

    public long totalMs() {
        MediaPlayer p = mp;
        try {
            return p == null ? 0 : p.getDuration();
        } catch (Throwable t) {
            return 0;
        }
    }

    public void seekToMs(int ms) {
        MediaPlayer p = mp;
        try {
            if (p != null) p.seekTo(ms);
        } catch (Throwable ignored) {
        }
    }

    public void toggle() {
        MediaPlayer p = mp;
        if (p == null) return;
        try {
            if (state == PLAYING) {
                p.pause();
                setState(PAUSED, "已暂停");
            } else if (state == PAUSED || state == ENDED) {
                if (state == ENDED) p.seekTo(0);
                p.start();
                setState(PLAYING, "播放中");
                ui.removeCallbacks(tick);
                ui.post(tick);
            }
        } catch (Exception e) {
            setState(ERROR, "播放失败：" + e.getMessage());
        }
    }

    public void pause() {
        if (state == PLAYING) toggle();
    }

    public void stop() {
        ui.removeCallbacks(tick);
        MediaPlayer p = mp;
        mp = null;
        if (p != null) {
            try { p.stop(); } catch (Exception ignored) {}
            try { p.release(); } catch (Exception ignored) {}
        }
        if (state != IDLE) setState(IDLE, "已停止");
    }

    public void release() {
        stop();
        ui.removeCallbacksAndMessages(null);
    }

    /** 供 MainActivity 判断 .cyr 是不是高保真档。 */
    public static boolean isHiFiFile(Context ctx, android.net.Uri uri) {
        return HiFi.isHiFi(ctx, uri);
    }
}
