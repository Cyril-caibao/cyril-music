package com.multitrack.app.player.playback;

/** 编译期桩：运行时使用 APK 里的真实 AudioFx 单例。 */
public final class AudioFx {
    public static final AudioFx INSTANCE = new AudioFx();
    private AudioFx() { }
    public int getSessionId() { return 0; }
}
