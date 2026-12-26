package com.cyril.codec;

import java.io.IOException;

/**
 * CYL 无损格式的原生桥（libcylcodec.so）。
 *
 * <p>CYL = Cyril Lossless：自有容器 + 多轨 STEMS + LPC/分区 Rice 编码，
 * 逐帧在 Rice 与算术编码之间取小，解码逐采样可逆（MD5 校验 PCM）。</p>
 *
 * <p>编码走文件级流式轨源：每条轨先由 Java 侧解成 16 bit WAV 落盘，
 * native 按块 fseek 读取，Java 堆里不驻留整首 PCM，避免长歌 OOM。
 * 每条轨可带自己的时间线起止采样（start / length），区间外为静音。</p>
 */
public final class CylCodec {
    static {
        System.loadLibrary("cylcodec");
    }

    private CylCodec() {}

    /** 编码成功返回 0，失败返回负值，细节见 {@link #lastError()}。 */
    public static native int nativeEncode(
            String outPath,
            String[] wavPaths,      // 每条轨对应的 16 bit WAV 路径
            String[] names,
            long[] starts,          // 每轨时间线起始采样，可空（默认 0）
            long[] lengths,         // 每轨有效采样，可空（用整条 WAV）
            int sampleRate,
            int bitDepth,
            int blockSize,
            int profile,
            String[] tagKeys,
            String[] tagVals,
            String lyrics,
            float[] mixGains);

    /** 打开容器，返回句柄（0 = 失败）。 */
    public static native long nativeOpen(String path);

    /** info[0]=采样率 [1]=声道 [2]=位深 [3]=轨数 [4]=块大小 [5]=档位。 */
    public static native int nativeInfo(long handle, int[] info);

    public static native long nativeFrames(long handle);

    public static native String nativeStemName(long handle, int index);

    /** 读回第 index 轨的时间线起止：out[0]=start，out[1]=length（采样）。 */
    public static native int nativeStemRange(long handle, int index, long[] out);

    public static native void nativeClose(long handle);

    /** 校验：0 = 通过（帧 CRC + PCM MD5）。 */
    public static native int nativeVerify(String path);
    /** 校验进度 {done, total}，逐帧解码时更新。 */
    public static native long[] nativeVerifyProgress();

    /**
     * 解码并直接写 WAV。
     * @param stemIndex >=0 导出该轨；-1 表示按增益混音
     * @param gains     每轨增益（1.0 = 原始），可空
     */
    public static native int nativeDecodeToWav(long handle, String outPath, float[] gains, int stemIndex);

    /** 只导出第 stemIndex 轨在 [offsetSamples, offsetSamples+lengthSamples) 窗口内的样本（导入工程时用）。 */
    public static native int nativeDecodeRangeToWav(long handle, String outPath, float[] gains,
                                                    int stemIndex, long offsetSamples, long lengthSamples);

    /** 编码进度：{已完成帧, 总帧, 是否在跑}。编码是阻塞调用，UI 另起线程轮询。 */
    public static native long[] nativeEncodeProgress();

    /** 强制编码线程数：0 = 自动，1 = 单线程（多线程产物校验失败时保底重编）。 */
    public static native void nativeSetThreads(int threads);

    /** 请求取消当前编码（内核每帧检查一次）。 */
    public static native void nativeEncodeCancel();

    public static native String lastError();

    /** 元数据摘要：标签数 / 歌词大小 / EQ 段数 / 封面数 / 混音矩阵。 */
    public static native String nativeMetaSummary(String path);

    /** 读回 Vorbis Comment，元素形如 "KEY=value"（无标签返回 null）。 */
    public static native String[] nativeMetaTags(String path);

    /** 读回歌词（LRC 文本，无则 null）。 */
    public static native String nativeMetaLyrics(String path);

    // ------------------------------------------------------------ 便捷封装

    public static final int ERR_OK = 0;

    /** 编码失败时抛异常，避免调用方每次手写错误分支。 */
    public static void encode(String outPath, String[] wavPaths, String[] names,
                              long[] starts, long[] lengths,
                              int sampleRate, int bitDepth, int blockSize, int profile,
                              String[] tagKeys, String[] tagVals, String lyrics,
                              float[] mixGains) throws IOException {
        int rc = nativeEncode(outPath, wavPaths, names, starts, lengths, sampleRate, bitDepth,
                blockSize, profile, tagKeys, tagVals, lyrics, mixGains);
        if (rc != 0) throw new IOException("CYL 编码失败(" + rc + ")：" + lastError());
    }

    public static void verifyOrThrow(String path) throws IOException {
        int rc = nativeVerify(path);
        if (rc != 0) throw new IOException("CYL 校验失败(" + rc + ")：" + lastError());
    }
}
