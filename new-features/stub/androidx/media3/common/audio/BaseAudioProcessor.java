package androidx.media3.common.audio;

import java.nio.ByteBuffer;

/** 编译期 stub；方法签名与 androidx.media3 1.x 的 BaseAudioProcessor 对齐。 */
public abstract class BaseAudioProcessor implements AudioProcessor {
    protected AudioFormat inputAudioFormat = AudioFormat.NOT_SET;
    protected AudioFormat outputAudioFormat = AudioFormat.NOT_SET;

    public final AudioFormat configure(AudioFormat inputAudioFormat) throws UnhandledAudioFormatException {
        return inputAudioFormat;
    }

    public boolean isActive() {
        return false;
    }

    public final void queueEndOfStream() {
    }

    public ByteBuffer getOutput() {
        return EMPTY_BUFFER;
    }

    public boolean isEnded() {
        return false;
    }

    public final void flush() {
    }

    public final void reset() {
    }

    protected final ByteBuffer replaceOutputBuffer(int size) {
        return null;
    }

    protected final boolean hasPendingOutput() {
        return false;
    }

    protected AudioFormat onConfigure(AudioFormat inputAudioFormat) throws UnhandledAudioFormatException {
        return AudioFormat.NOT_SET;
    }

    protected void onQueueEndOfStream() {
    }

    protected void onFlush() {
    }

    protected void onReset() {
    }
}
