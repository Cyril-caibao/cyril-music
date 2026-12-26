package com.cyril.app;

/** JNI 桥：流式 3D 空间声场 + 标准图形均衡（原生 C 实现，与 Java CyrDsp 输出一致）。 */
final class CyrDspNative {
    static {
        try {
            System.loadLibrary("cylcodec");
        } catch (Throwable ignored) {
        }
    }

    /** bandParams: 每段 6 个 float: freq, gain(dB, -12..+12)；其余 4 个保留为 0。 */
    static native long nativeCreate(int rate, float mix, int spatial, int width, float[] bandParams);

    /** 时间线分段：在帧边界切换整组参数，保留内部滤波状态。返回 0 成功。 */
    static native int nativeSetParams(long handle, float mix, int spatial, int width, float[] bandParams);

    /** 就地处理 pcm[offset .. offset+byteLen) 中的立体声 16bit LE 采样（byteLen 必须是 4 的倍数）。 */
    static native void nativeProcess(long handle, byte[] pcm, int offset, int byteLen);

    static native void nativeDestroy(long handle);

    private CyrDspNative() {
    }
}
