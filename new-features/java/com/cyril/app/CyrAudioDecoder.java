package com.cyril.app;

import android.media.AudioFormat;
import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;

import com.cyril.codec.CylCodec;

import java.io.File;
import java.io.RandomAccessFile;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.util.Locale;

/**
 * 4.0.74：把任意系统可解码的音频文件（mp3/flac/m4a/aac/ogg/opus/wav…）解码成 16kHz 单声道 PCM。
 * 4.0.77：原生支持 CYL / CYR 容器（先解到私有临时 WAV / 内嵌媒体，再统一重采样到 16kHz 单声道）。
 */
public final class CyrAudioDecoder {
    public static final int TARGET_RATE = 16000;
    private static final int MAX_SECONDS = 480; // 单曲最多解析 8 分钟，避免超大文件 OOM

    private CyrAudioDecoder() { }

    public static short[] decodeTo16kMono(String path) throws Exception {
        return decodeTo16kMono(path, MAX_SECONDS);
    }

    public static short[] decodeTo16kMono(String path, int maxSeconds) throws Exception {
        String low = path == null ? "" : path.toLowerCase(Locale.ROOT);
        if (low.endsWith(".cyl")) return decodeCylTo16kMono(path, maxSeconds);
        if (low.endsWith(".cyr")) return decodeCyrTo16kMono(path, maxSeconds);
        return decodeMediaTo16kMono(path, maxSeconds);
    }

    private static File tempFile(String prefix, String suffix) throws Exception {
        ContextHolder holder = new ContextHolder();
        File dir = holder.cacheDir();
        String nm = prefix + System.nanoTime() + suffix;
        return dir != null ? new File(dir, nm) : File.createTempFile(prefix, suffix);
    }

    /** 不直接依赖 Context 的小包装，方便宿主环境/单元测试回退到系统临时目录。 */
    private static final class ContextHolder {
        File cacheDir() {
            try {
                android.content.Context c = AppCtxProvider.app();
                if (c != null) return c.getCacheDir();
            } catch (Throwable ignored) { }
            return null;
        }
    }

    /** CYL：用内置 native 解码器（CylCodec）解到临时 WAV（最多 maxSeconds 秒），再按 WAV 读 PCM。 */
    private static short[] decodeCylTo16kMono(String path, int maxSeconds) throws Exception {
        File tmp = tempFile("cyr_ai_cyl_", ".wav");
        try {
            long fh = CylCodec.nativeOpen(path);
            if (fh == 0) throw new Exception("CYL 打不开：" + CylCodec.lastError());
            try {
                int rate = 44100;
                long frames = 0L;
                try { frames = CylCodec.nativeFrames(fh); } catch (Throwable ignored) { }
                try (RandomAccessFile r = new RandomAccessFile(path, "r")) {
                    byte[] h = new byte[64];
                    if (r.read(h) >= 40 && h[0] == 'C' && h[1] == 'Y' && h[2] == 'L' && h[3] == '1') {
                        int rr = CyrFmt.le32(h, 12);
                        if (rr > 0) rate = rr;
                        if (frames <= 0) frames = CyrFmt.le64(h, 16);
                    }
                }
                long limit = (long) Math.max(1, maxSeconds) * rate;
                long len = frames > 0 ? Math.min(frames, limit) : limit;
                if (len <= 0) len = limit;
                int rc = CylCodec.nativeDecodeSeekToWav(fh, tmp.getAbsolutePath(), null, 0L, len);
                if (rc != 0) throw new Exception("CYL 解码失败(" + rc + ")：" + CylCodec.lastError());
            } finally {
                try { CylCodec.nativeClose(fh); } catch (Throwable ignored) { }
            }
            if (!tmp.exists() || tmp.length() <= 44) throw new Exception("CYL 解码输出为空");
            return decodeWavOrMedia(tmp.getAbsolutePath(), maxSeconds);
        } finally {
            try { if (tmp.exists()) tmp.delete(); } catch (Throwable ignored) { }
        }
    }

    /** CYR：复用 App 自己的 CyrPlay.decodeCyr 容器解码（HIFI 内嵌媒体 / 神经网络 / 旧编码），再走 WAV/Media 解码。 */
    private static short[] decodeCyrTo16kMono(String path, int maxSeconds) throws Exception {
        File tmp = tempFile("cyr_ai_cyr_", ".tmp");
        try {
            try {
                Class<?> cp = Class.forName("com.cyril.app.CyrPlay");
                Method m = cp.getDeclaredMethod("decodeCyr", String.class, File.class);
                m.setAccessible(true);
                m.invoke(null, path, tmp);
            } catch (Throwable t) {
                Throwable cause = t.getCause() != null ? t.getCause() : t;
                throw new Exception("CYR 解码失败：" + (cause.getMessage() == null
                        ? cause.getClass().getSimpleName() : cause.getMessage()));
            }
            if (!tmp.exists() || tmp.length() == 0) throw new Exception("CYR 解码输出为空");
            return decodeWavOrMedia(tmp.getAbsolutePath(), maxSeconds);
        } finally {
            try { if (tmp.exists()) tmp.delete(); } catch (Throwable ignored) { }
        }
    }

    private static short[] decodeWavOrMedia(String path, int maxSeconds) throws Exception {
        try {
            short[] wav = decodeWavTo16kMono(path, maxSeconds);
            if (wav != null) return wav;
        } catch (Throwable ignored) { }
        return decodeMediaTo16kMono(path, maxSeconds);
    }

    /** 直接解析 16-bit PCM WAV（CYL 解码输出自带 44 字节头），避免部分机型没有 audio/raw 解码器。 */
    private static short[] decodeWavTo16kMono(String path, int maxSeconds) throws Exception {
        try (RandomAccessFile raf = new RandomAccessFile(path, "r")) {
            long fileLen = raf.length();
            if (fileLen < 44) return null;
            byte[] hdr = new byte[12];
            raf.readFully(hdr);
            if (!(hdr[0] == 'R' && hdr[1] == 'I' && hdr[2] == 'F' && hdr[3] == 'F'
                    && hdr[8] == 'W' && hdr[9] == 'A' && hdr[10] == 'V' && hdr[11] == 'E')) return null;
            int format = 0, ch = 2, rate = 44100, bits = 16;
            long dataPos = -1L, dataLen = 0L;
            long pos = 12L;
            byte[] ch8 = new byte[8];
            while (pos + 8L <= fileLen) {
                raf.seek(pos);
                raf.readFully(ch8);
                String id = new String(ch8, 0, 4, StandardCharsets.US_ASCII);
                int size = CyrFmt.le32(ch8, 4);
                long body = pos + 8L;
                if ("fmt ".equals(id) && size >= 16) {
                    byte[] b = new byte[16];
                    raf.readFully(b);
                    format = CyrFmt.le16(b, 0);
                    ch = CyrFmt.le16(b, 2);
                    rate = CyrFmt.le32(b, 4);
                    bits = CyrFmt.le16(b, 14);
                } else if ("data".equals(id)) {
                    dataPos = body;
                    dataLen = size < 0 ? (fileLen - body) : Math.min((long) size, fileLen - body);
                    break;
                }
                if (size < 0) break;
                pos = body + (long) size + (size & 1);
            }
            if (dataPos < 0 || ch <= 0 || rate <= 0) return null;
            int enc;
            if (format == 1) {
                if (bits == 8) enc = AudioFormat.ENCODING_PCM_8BIT;
                else if (bits == 16) enc = AudioFormat.ENCODING_PCM_16BIT;
                else if (bits == 24) enc = 21;
                else if (bits == 32) enc = 22;
                else return null;
            } else if (format == 3 && bits == 32) {
                enc = AudioFormat.ENCODING_PCM_FLOAT;
            } else {
                return null;
            }
            int frameBytes = Math.max(1, ch) * Math.max(1, bits / 8);
            int maxSamples = Math.max(1, maxSeconds) * TARGET_RATE;
            Resampler rs = new Resampler(maxSamples);
            rs.configure(rate, ch, enc);
            raf.seek(dataPos);
            long remain = dataLen;
            int bufSize = 65536 - (65536 % frameBytes);
            byte[] buf = new byte[Math.max(frameBytes, bufSize)];
            while (remain > 0 && !rs.full()) {
                int want = (int) Math.min((long) buf.length, remain);
                want -= want % frameBytes;
                if (want <= 0) break;
                raf.readFully(buf, 0, want);
                ByteBuffer bb = ByteBuffer.wrap(buf, 0, want).order(ByteOrder.LITTLE_ENDIAN);
                rs.feed(bb);
                remain -= want;
            }
            rs.finish();
            return rs.toArray();
        }
    }

    private static short[] decodeMediaTo16kMono(String path, int maxSeconds) throws Exception {
        MediaExtractor ex = new MediaExtractor();
        MediaCodec codec = null;
        try {
            ex.setDataSource(path);
            int track = -1;
            MediaFormat fmt = null;
            for (int i = 0; i < ex.getTrackCount(); i++) {
                MediaFormat f = ex.getTrackFormat(i);
                String mime = f.getString(MediaFormat.KEY_MIME);
                if (mime != null && mime.startsWith("audio/")) {
                    track = i;
                    fmt = f;
                    break;
                }
            }
            if (track < 0 || fmt == null) throw new Exception("无音频轨道");
            ex.selectTrack(track);
            String mime = fmt.getString(MediaFormat.KEY_MIME);
            codec = MediaCodec.createDecoderByType(mime);
            codec.configure(fmt, null, null, 0);
            codec.start();

            int maxSamples = Math.max(1, maxSeconds) * TARGET_RATE;
            Resampler rs = new Resampler(maxSamples);
            MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
            boolean inputEos = false;
            boolean outputEos = false;
            int guard = 0;
            while (!outputEos) {
                guard++;
                if (guard > 200000) break;
                if (!inputEos) {
                    int inIdx = codec.dequeueInputBuffer(10000);
                    if (inIdx >= 0) {
                        ByteBuffer ib = codec.getInputBuffer(inIdx);
                        if (ib != null) {
                            int size = ex.readSampleData(ib, 0);
                            if (size < 0) {
                                codec.queueInputBuffer(inIdx, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                                inputEos = true;
                            } else {
                                long pts = ex.getSampleTime();
                                codec.queueInputBuffer(inIdx, 0, size, pts, 0);
                                ex.advance();
                            }
                        }
                    }
                }
                int outIdx = codec.dequeueOutputBuffer(info, 10000);
                if (outIdx == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    MediaFormat of = codec.getOutputFormat();
                    int rate = of.containsKey(MediaFormat.KEY_SAMPLE_RATE) ? of.getInteger(MediaFormat.KEY_SAMPLE_RATE) : 44100;
                    int ch = of.containsKey(MediaFormat.KEY_CHANNEL_COUNT) ? of.getInteger(MediaFormat.KEY_CHANNEL_COUNT) : 2;
                    int enc = of.containsKey(MediaFormat.KEY_PCM_ENCODING)
                            ? of.getInteger(MediaFormat.KEY_PCM_ENCODING) : AudioFormat.ENCODING_PCM_16BIT;
                    rs.configure(rate, Math.max(1, ch), enc);
                    continue;
                }
                if (outIdx >= 0) {
                    if (info.size > 0) {
                        ByteBuffer ob = codec.getOutputBuffer(outIdx);
                        if (ob != null) {
                            ob.position(info.offset);
                            ob.limit(info.offset + info.size);
                            rs.feed(ob.order(ByteOrder.LITTLE_ENDIAN));
                        }
                    }
                    codec.releaseOutputBuffer(outIdx, false);
                    if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) outputEos = true;
                    if (rs.full()) outputEos = true;
                } else if (outIdx == MediaCodec.INFO_TRY_AGAIN_LATER) {
                    if (inputEos && guard > 1000) {
                        // 某些解码器 flush 慢，多等几轮；仍无输出则由循环 guard 兜底
                    }
                }
            }
            rs.finish();
            return rs.toArray();
        } finally {
            if (codec != null) {
                try { codec.stop(); } catch (Throwable ignored) { }
                try { codec.release(); } catch (Throwable ignored) { }
            }
            try { ex.release(); } catch (Throwable ignored) { }
        }
    }

    private static final class Resampler {
        final int maxSamples;
        short[] out;
        int outLen;
        int srcRate;
        int channels;
        int encoding;
        int frameBytes;
        double step; // srcRate / 16000
        double nextOutPos;
        long inIndex;
        float prevSample;
        boolean hasPrev;
        boolean configured;

        Resampler(int maxSamples) {
            this.maxSamples = maxSamples;
            this.out = new short[Math.min(maxSamples, 16000 * 60 * 4)];
        }

        void configure(int rate, int ch, int enc) {
            if (rate <= 0) rate = 44100;
            this.srcRate = rate;
            this.channels = Math.max(1, ch);
            this.encoding = enc;
            if (enc == AudioFormat.ENCODING_PCM_FLOAT) frameBytes = 4 * this.channels;
            else if (enc == AudioFormat.ENCODING_PCM_8BIT) frameBytes = this.channels;
            else if (enc == 21) frameBytes = 3 * this.channels; // PCM_24BIT_PACKED
            else if (enc == 22) frameBytes = 4 * this.channels; // PCM_32BIT
            else frameBytes = 2 * this.channels;
            this.step = (double) this.srcRate / TARGET_RATE;
            this.configured = true;
        }

        boolean full() {
            return outLen >= maxSamples;
        }

        void append(float v) {
            if (outLen >= maxSamples) return;
            if (outLen == out.length) {
                int nl = (int) Math.min((long) maxSamples, (long) out.length * 3L / 2L + 1024L);
                if (nl <= outLen) return;
                short[] n = new short[nl];
                System.arraycopy(out, 0, n, 0, outLen);
                out = n;
            }
            if (v > 1f) v = 1f;
            else if (v < -1f) v = -1f;
            out[outLen++] = (short) (v * 32767f);
        }

        void feed(ByteBuffer bb) {
            if (!configured) return;
            int frames = bb.remaining() / frameBytes;
            if (frames <= 0) return;
            int pos = bb.position();
            for (int f = 0; f < frames; f++) {
                float mono = 0f;
                int base = pos + f * frameBytes;
                if (encoding == AudioFormat.ENCODING_PCM_FLOAT) {
                    for (int ch = 0; ch < channels; ch++) {
                        mono += bb.getFloat(base + ch * 4);
                    }
                } else if (encoding == AudioFormat.ENCODING_PCM_8BIT) {
                    for (int ch = 0; ch < channels; ch++) {
                        mono += ((bb.get(base + ch) & 0xFF) - 128) / 128f;
                    }
                } else if (encoding == 21) {
                    for (int ch = 0; ch < channels; ch++) {
                        int p = base + ch * 3;
                        int b0 = bb.get(p) & 0xFF, b1 = bb.get(p + 1) & 0xFF, b2 = bb.get(p + 2);
                        int v = b0 | (b1 << 8) | (b2 << 16);
                        mono += v / 8388608f;
                    }
                } else if (encoding == 22) {
                    for (int ch = 0; ch < channels; ch++) {
                        mono += bb.getInt(base + ch * 4) / 2147483648f;
                    }
                } else {
                    for (int ch = 0; ch < channels; ch++) {
                        mono += bb.getShort(base + ch * 2) / 32768f;
                    }
                }
                mono /= channels;
                onSample(mono);
                if (full()) return;
            }
        }

        private void onSample(float cur) {
            long g = inIndex;
            if (hasPrev) {
                // 可以输出所有落在 [g-1, g) 区间内的输出采样点
                while (nextOutPos < g && !full()) {
                    long i0 = (long) Math.floor(nextOutPos);
                    if (i0 == g - 1) {
                        float frac = (float) (nextOutPos - i0);
                        if (frac < 0f) frac = 0f;
                        append(prevSample + (cur - prevSample) * frac);
                        nextOutPos += step;
                    } else if (i0 < g - 1) {
                        // 理论上不会落后；防止异常卡住
                        nextOutPos = (double) (g - 1);
                    } else {
                        break;
                    }
                }
            }
            prevSample = cur;
            hasPrev = true;
            inIndex = g + 1;
        }

        void finish() {
            if (!configured || !hasPrev) return;
            long g = inIndex;
            while (nextOutPos < g && !full()) {
                long i0 = (long) Math.floor(nextOutPos);
                if (i0 >= g - 1) {
                    append(prevSample);
                }
                nextOutPos += step;
            }
        }

        short[] toArray() {
            if (outLen == out.length) return out;
            short[] r = new short[outLen];
            System.arraycopy(out, 0, r, 0, outLen);
            return r;
        }
    }
}
