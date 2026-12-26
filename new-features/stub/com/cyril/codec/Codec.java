package com.cyril.codec;

public final class Codec {
    public interface Progress { void onProgress(float p, String msg); }

    public static final class Decoded {
        public short[] pcm;
        public int sampleRate;
        public int channels;
        public long bytes;
        public int frames;
    }

    public static Decoded decode(byte[] file, Progress cb) { return null; }
}
