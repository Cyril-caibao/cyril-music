package com.cyril.codec;

public final class CylCodec {
    public static void encode(String outPath, String[] wavPaths, String[] names,
                              long[] starts, long[] lengths, int sampleRate, int bitDepth,
                              int blockSize, int profile, String[] tagKeys, String[] tagVals,
                              String lyrics, float[] mixGains) {
        throw new UnsupportedOperationException("compile stub");
    }
    public static native int nativeEncode(String outPath, String[] wavPaths, String[] names,
                                          long[] starts, long[] lengths, int sampleRate, int bitDepth,
                                          int blockSize, int profile, String[] tagKeys, String[] tagVals,
                                          String lyrics, float[] mixGains);
    public static native int nativeEncodeEx(String outPath, String[] wavPaths, String[] names,
            long[] starts, long[] lengths, int sampleRate, int bitDepth, int blockSize, int profile,
            String[] tagKeys, String[] tagVals, String lyrics, float[] mixGains,
            byte[] picture, byte[] cuesheet, byte[] application,
            int[] eq, short[] shaping, int shapingShift, int paddingBytes);
    public static native int nativeMetaBlockCount(String path);
    public static native int nativeMetaBlockType(String path, int idx);
    public static native byte[] nativeMetaBlockData(String path, int idx);
    public static native byte[] nativeMetaPicture(String path);
    public static native byte[] nativeMetaCuesheet(String path);
    public static native byte[] nativeMetaApplication(String path);
    public static native int nativeMetaPadding(String path);
    public static native long[] nativeMetaSeekPoints(String path);
    public static native long nativeOpen(String path);
    public static native int nativeInfo(long handle, int[] info);
    public static native long nativeFrames(long handle);
    public static native String nativeStemName(long handle, int index);
    public static native int nativeStemRange(long handle, int index, long[] out);
    public static native void nativeClose(long handle);
    public static native int nativeDecodeToWav(long handle, String outPath, float[] gains, int stemIndex);
    public static native int nativeDecodeRangeToWav(long handle, String outPath, float[] gains, int stemIndex, long offsetSamples, long lengthSamples);
    public static native int nativeDecodeSeekToWav(long handle, String outPath, float[] gains, long offsetSamples, long lengthSamples);
    public static native long[] nativeEncodeProgress();
    public static native void nativeEncodeCancel();
    public static native int nativeVerify(String path);
    public static native void nativeSetThreads(int threads);
    public static native String lastError();
    public static native String nativeMetaSummary(String path);
    public static native String[] nativeMetaTags(String path);
    public static native String nativeMetaLyrics(String path);
}
