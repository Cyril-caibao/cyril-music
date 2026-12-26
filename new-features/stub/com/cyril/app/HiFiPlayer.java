package com.cyril.app;

import android.content.Context;
import java.io.File;

/** 编译期桩：运行时使用 classes15.dex 中的真实 HiFiPlayer。 */
public final class HiFiPlayer {
    public static final int IDLE = 0, BUFFERING = 1, PLAYING = 2, PAUSED = 3, ENDED = 4, ERROR = 5;
    public interface Listener {
        void onState(int state, String msg);
        void onProgress(long posMs, long totalMs);
    }
    public HiFiPlayer(Context ctx, File dir, Listener l) {}
    public int state() { return IDLE; }
    public void open(File file, String name) {}
    public void stop() {}
    public void release() {}
}
