package com.multitrack.app.audio;

import kotlin.Triple;

/** 编译期桩：运行时使用 APK classes4.dex 里的真实 PcmBuffer。 */
public class PcmBuffer {
    public PcmBuffer(int sampleRate, int channels, float[] left, float[] right, int frames, Triple peaks) {
    }

    public int getSampleRate() { return 0; }
    public int getChannels() { return 0; }
    public float[] getLeft() { return null; }
    public float[] getRight() { return null; }
    public void setLeft(float[] v) { }
    public void setRight(float[] v) { }
    public int getFrames() { return 0; }
    public void setFrames(int v) { }
    public Triple getPeaks() { return null; }
    public void setPeaks(Triple peaks) { }
}
