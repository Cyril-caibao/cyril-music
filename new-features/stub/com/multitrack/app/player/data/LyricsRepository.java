package com.multitrack.app.player.data;

/** 编译期桩：运行时使用 APK classes3.dex 中真实的歌词仓库；这里只提供 Line 构造器供新功能 Java 直接引用。 */
public final class LyricsRepository {
    public static final class Line {
        public final long atMs;
        public final String text;

        public Line(long atMs, String text) {
            this.atMs = atMs;
            this.text = text;
        }
    }
}
