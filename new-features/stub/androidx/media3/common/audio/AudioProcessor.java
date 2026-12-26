package androidx.media3.common.audio;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/** 编译期 stub，仅用于让 new-features 里的 PCM 采集处理器通过 javac；真实实现位于 APK 的 classes13.dex。 */
public interface AudioProcessor {
    ByteBuffer EMPTY_BUFFER = ByteBuffer.allocateDirect(0).order(ByteOrder.nativeOrder());

    AudioFormat configure(AudioFormat inputAudioFormat) throws UnhandledAudioFormatException;

    void flush();

    ByteBuffer getOutput();

    boolean isActive();

    boolean isEnded();

    void queueEndOfStream();

    void queueInput(ByteBuffer inputBuffer);

    void reset();

    final class AudioFormat {
        public static final AudioFormat NOT_SET = new AudioFormat(-1, -1, -1);
        public final int bytesPerFrame;
        public final int channelCount;
        public final int encoding;
        public final int sampleRate;

        public AudioFormat(int sampleRate, int channelCount, int encoding) {
            this.sampleRate = sampleRate;
            this.channelCount = channelCount;
            this.encoding = encoding;
            this.bytesPerFrame = sampleBytes(encoding) * channelCount;
        }

        private static int sampleBytes(int encoding) {
            if (encoding == 2 || encoding == 268435456) return 2;
            if (encoding == 4 || encoding == 22 || encoding == 1610612736) return 4;
            if (encoding == 3) return 1;
            if (encoding == 21 || encoding == 1342177280) return 3;
            return -1;
        }
    }

    final class UnhandledAudioFormatException extends Exception {
        public UnhandledAudioFormatException(AudioFormat inputAudioFormat) {
            super("Unhandled input format: " + inputAudioFormat);
        }
    }
}
