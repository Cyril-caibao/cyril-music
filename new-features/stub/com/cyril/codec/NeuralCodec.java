package com.cyril.codec;

import android.content.Context;

public final class NeuralCodec implements java.io.Closeable {
    public static final int SR = 24000;
    public static final int HOP = 320;

    public interface Progress { void onProgress(String msg); }

    public NeuralCodec(Context ctx) {}
    public synchronized boolean isLoaded() { return false; }
    public synchronized void load(Progress p) throws Exception {}
    public float[] decode(int[] codes, int k, int frames, Progress cb) throws Exception { return null; }
    public void close() {}
}
