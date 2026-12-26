package com.multitrack.app.audio;

import kotlin.Triple;

/** 编译期桩：运行时使用 APK classes4.dex 里的真实 PeakExtractor。 */
public final class PeakExtractor {
    public static final PeakExtractor INSTANCE = new PeakExtractor();
    private PeakExtractor() {}
    public final Triple computeAll(PcmBuffer buf) { return null; }
}
