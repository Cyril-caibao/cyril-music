package com.multitrack.app.model;

import androidx.compose.runtime.snapshots.SnapshotStateList;
import com.multitrack.app.audio.PcmBuffer;

/** 编译期桩：运行时使用 APK classes5.dex 里的真实 Project。 */
public final class Project {
    public static final Project INSTANCE = new Project();
    private Project() {}
    public final int getSampleRate() { return 44100; }
    public final SnapshotStateList<Track> getTracks() { return null; }
    public final void notifyChanged() { }
    public final PcmBuffer getClipPcm(Clip clip) { return null; }
}
