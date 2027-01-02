package androidx.media3.exoplayer.audio;

/** 编译期桩：运行时使用 APK classes13.dex 中真实的 Media3 DefaultAudioSink。 */
public final class DefaultAudioSink {
    public interface AudioTrackBufferSizeProvider {
        int getBufferSizeInBytes(int minBufferSizeInBytes, int encoding, int outputMode,
                                  int pcmFrameSize, int sampleRate, int bitrate,
                                  double maxAudioTrackPlaybackSpeed);
        AudioTrackBufferSizeProvider DEFAULT = null;
    }
}
