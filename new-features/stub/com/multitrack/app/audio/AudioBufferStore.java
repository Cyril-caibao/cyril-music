package com.multitrack.app.audio;

/** 编译期桩：运行时使用 APK classes4.dex 里的真实 AudioBufferStore。 */
public final class AudioBufferStore {
    public static final AudioBufferStore INSTANCE = new AudioBufferStore();
    private AudioBufferStore() {}
    public synchronized PcmBuffer get(String id) { return null; }
    public synchronized void put(String id, PcmBuffer pcm) { }
    public synchronized boolean retain(String id) { return false; }
    public synchronized boolean release(String id) { return false; }
    public synchronized boolean has(String id) { return false; }
}
