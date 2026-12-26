package com.cyril.codec;

/** 编译期桩：运行时使用 classes15.dex 里的真实 AudioImport$Result。 */
public final class AudioImport {
    public static int[] decodeStereoToWav(android.content.Context ctx, android.net.Uri uri,
                                          int sampleRate, java.io.File out, String name) {
        return new int[]{0, 0};
    }
    public static final class Result {
        public float[] pcm;
        public int sampleRate;
        public String source;
    }
}
