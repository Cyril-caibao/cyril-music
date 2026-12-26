package com.cyril.codec;

import android.content.Context;
import android.media.AudioFormat;
import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.net.Uri;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * 任意音频文件 → 单声道 float PCM（指定采样率）。
 *
 * 主路径走系统 MediaExtractor + MediaCodec，覆盖 mp3 / m4a / aac / ogg / opus / flac / wav / amr / midi 等
 * 设备自带解码器的格式；MediaCodec 失败时对 RIFF/WAVE 回退到内置 WavIo。
 */
public final class AudioImport {

    public static final class Result {
        public float[] pcm;        // 单声道
        public int sampleRate;     // 目标采样率
        public String source;      // 原格式描述
        public double seconds() { return sampleRate > 0 ? (double) pcm.length / sampleRate : 0; }
    }

    private AudioImport() {}

    public static Result decode(Context ctx, Uri uri, int targetRate, String displayName) throws Exception {
        String lower = displayName == null ? "" : displayName.toLowerCase();
        try {
            Result r = viaMediaCodec(ctx, uri, targetRate);
            if (r != null && r.pcm.length > 0) return r;
        } catch (Exception e) {
            if (!(lower.endsWith(".wav") || lower.endsWith(".wave"))) throw e;
        }
        // WAV 兜底
        try (InputStream in = ctx.getContentResolver().openInputStream(uri)) {
            byte[] all = readAll(in);
            WavIo.Wav w = WavIo.read(all);
            float[] mono = toMono(w.pcm, w.channels);
            Result r = new Result();
            r.sampleRate = targetRate;
            r.pcm = Resampler.resample(mono, w.sampleRate, targetRate);
            r.source = "WAV " + w.sampleRate + "Hz/" + w.channels + "ch/" + w.bits + "bit";
            return r;
        }
    }

    /** 立体声结果：right == null 表示源本身是单声道。 */
    public static final class Stereo {
        public float[] left, right;
        public int sampleRate;
        public String source;

        public double seconds() { return sampleRate > 0 ? (double) left.length / sampleRate : 0; }

        public boolean isStereo() { return right != null; }
    }

    /**
     * 解码成左/右两条单声道轨道（保留立体声），并按目标采样率重采样。
     * 神经档做"双流立体声"时用它；单声道源 right 为 null。
     */
    public static Stereo decodeStereo(Context ctx, Uri uri, int targetRate, String name) throws Exception {
        MediaExtractor ex = new MediaExtractor();
        MediaCodec codec = null;
        try {
            ex.setDataSource(ctx, uri, null);
            int track = -1;
            MediaFormat fmt = null;
            for (int i = 0; i < ex.getTrackCount(); i++) {
                MediaFormat f = ex.getTrackFormat(i);
                String m = f.getString(MediaFormat.KEY_MIME);
                if (m != null && m.startsWith("audio/")) {
                    track = i;
                    fmt = f;
                    break;
                }
            }
            if (track < 0) throw new IllegalArgumentException("文件里没有音频轨道");
            ex.selectTrack(track);
            String mime = fmt.getString(MediaFormat.KEY_MIME);

            codec = MediaCodec.createDecoderByType(mime);
            codec.configure(fmt, null, null, 0);
            codec.start();

            FloatList l = new FloatList(1 << 20);
            FloatList r = new FloatList(1 << 20);
            MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
            boolean inputDone = false, outputDone = false;
            int idle = 0;
            int outRate = fmt.getInteger(MediaFormat.KEY_SAMPLE_RATE);
            int outCh = fmt.getInteger(MediaFormat.KEY_CHANNEL_COUNT);
            int pcmEnc = AudioFormat.ENCODING_PCM_16BIT;

            while (!outputDone) {
                if (!inputDone) {
                    int inIdx = codec.dequeueInputBuffer(10000);
                    if (inIdx >= 0) {
                        ByteBuffer ib = codec.getInputBuffer(inIdx);
                        int size = ib == null ? -1 : ex.readSampleData(ib, 0);
                        if (size < 0) {
                            codec.queueInputBuffer(inIdx, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                            inputDone = true;
                        } else {
                            codec.queueInputBuffer(inIdx, 0, size, ex.getSampleTime(), 0);
                            ex.advance();
                        }
                    }
                }
                int outIdx = codec.dequeueOutputBuffer(info, 10000);
                if (outIdx >= 0) {
                    idle = 0;
                    ByteBuffer ob = codec.getOutputBuffer(outIdx);
                    if (ob != null && info.size > 0) {
                        ob.position(info.offset);
                        ob.limit(info.offset + info.size);
                        splitStereo(l, r, ob, pcmEnc, outCh);
                    }
                    codec.releaseOutputBuffer(outIdx, false);
                    if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) outputDone = true;
                } else if (outIdx == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    MediaFormat of = codec.getOutputFormat();
                    outRate = of.getInteger(MediaFormat.KEY_SAMPLE_RATE);
                    outCh = of.getInteger(MediaFormat.KEY_CHANNEL_COUNT);
                    if (of.containsKey(MediaFormat.KEY_PCM_ENCODING))
                        pcmEnc = of.getInteger(MediaFormat.KEY_PCM_ENCODING);
                } else if (outIdx == MediaCodec.INFO_TRY_AGAIN_LATER && inputDone) {
                    if (++idle > 300) break;
                }
            }

            Stereo st = new Stereo();
            st.sampleRate = targetRate;
            st.source = mime + " " + outRate + "Hz/" + outCh + "ch";
            float[] fl = l.toArray();
            st.left = Resampler.resample(fl, outRate, targetRate);
            if (outCh >= 2) {
                float[] fr = r.toArray();
                // 左右两条轨道长度可能差 1 帧，补齐再重采样
                if (fr.length != fl.length) fr = java.util.Arrays.copyOf(fr, fl.length);
                st.right = Resampler.resample(fr, outRate, targetRate);
            }
            return st;
        } finally {
            if (codec != null) {
                try { codec.stop(); } catch (Exception ignored) {}
                try { codec.release(); } catch (Exception ignored) {}
            }
            ex.release();
        }
    }

    /**
     * 解码并直接写成 16 bit PCM WAV 落盘，返回 {@code [帧数, 声道数]}。
     * 与 {@link #decodeStereo} 不同，本方法不把整条波形留在 Java 堆上，
     * 长歌编码时避免多轨同时驻留浮点数组导致 OOM。
     */
    public static int[] decodeStereoToWav(Context ctx, Uri uri, int targetRate, File dst, String name)
            throws Exception {
        Stereo st = decodeStereo(ctx, uri, targetRate, name);
        float[] l = st.left;
        float[] r = st.right;
        int ch = r != null ? 2 : 1;
        int frames = l.length;
        //noinspection ResultOfMethodCallIgnored
        dst.getParentFile().mkdirs();
        long dataLen = (long) frames * ch * 2;
        try (FileOutputStream out = new FileOutputStream(dst)) {
            ByteBuffer hdr = ByteBuffer.allocate(44).order(ByteOrder.LITTLE_ENDIAN);
            hdr.put("RIFF".getBytes("US-ASCII"));
            hdr.putInt(36 + (int) dataLen);
            hdr.put("WAVEfmt ".getBytes("US-ASCII"));
            hdr.putInt(16);
            hdr.putShort((short) 1);
            hdr.putShort((short) ch);
            hdr.putInt(targetRate);
            hdr.putInt(targetRate * ch * 2);
            hdr.putShort((short) (ch * 2));
            hdr.putShort((short) 16);
            hdr.put("data".getBytes("US-ASCII"));
            hdr.putInt((int) dataLen);
            out.write(hdr.array());

            byte[] buf = new byte[8192];
            int bp = 0;
            for (int i = 0; i < frames; i++) {
                short lv = clamp16(l[i]);
                short rv = ch == 2 ? clamp16(r[i]) : lv;
                buf[bp++] = (byte) (lv & 0xff);
                buf[bp++] = (byte) (lv >> 8);
                if (ch == 2) {
                    buf[bp++] = (byte) (rv & 0xff);
                    buf[bp++] = (byte) (rv >> 8);
                }
                if (bp >= buf.length) { out.write(buf, 0, bp); bp = 0; }
            }
            if (bp > 0) out.write(buf, 0, bp);
        }
        return new int[]{frames, ch};
    }

    private static short clamp16(float v) {
        if (v > 1f) v = 1f;
        if (v < -1f) v = -1f;
        return (short) Math.round(v * 32767f);
    }

    private static void splitStereo(FloatList l, FloatList r, ByteBuffer bb, int pcmEnc, int ch) {
        bb.order(ByteOrder.LITTLE_ENDIAN);
        if (pcmEnc == AudioFormat.ENCODING_PCM_FLOAT) {
            int frames = bb.remaining() / 4 / Math.max(1, ch);
            for (int f = 0; f < frames; f++) {
                float a = bb.getFloat();
                l.add(a);
                if (ch >= 2) r.add(bb.getFloat());
                for (int c = 2; c < ch; c++) bb.getFloat();
            }
        } else if (pcmEnc == AudioFormat.ENCODING_PCM_8BIT) {
            int frames = bb.remaining() / Math.max(1, ch);
            for (int f = 0; f < frames; f++) {
                l.add(((bb.get() & 0xff) - 128) / 128f);
                if (ch >= 2) r.add(((bb.get() & 0xff) - 128) / 128f);
                for (int c = 2; c < ch; c++) bb.get();
            }
        } else {
            int frames = bb.remaining() / 2 / Math.max(1, ch);
            for (int f = 0; f < frames; f++) {
                l.add(bb.getShort() / 32768f);
                if (ch >= 2) r.add(bb.getShort() / 32768f);
                for (int c = 2; c < ch; c++) bb.getShort();
            }
        }
    }

    private static Result viaMediaCodec(Context ctx, Uri uri, int targetRate) throws Exception {
        MediaExtractor ex = new MediaExtractor();
        MediaCodec codec = null;
        try {
            ex.setDataSource(ctx, uri, null);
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
            if (track < 0) throw new IllegalArgumentException("文件里没有音频轨道");
            ex.selectTrack(track);

            String mime = fmt.getString(MediaFormat.KEY_MIME);
            int srcRate = fmt.getInteger(MediaFormat.KEY_SAMPLE_RATE);
            int srcCh = fmt.getInteger(MediaFormat.KEY_CHANNEL_COUNT);
            if (fmt.containsKey(MediaFormat.KEY_DURATION)) {
                long durUs = fmt.getLong(MediaFormat.KEY_DURATION);
                if (durUs > 30L * 60 * 1000000) throw new IllegalArgumentException("音频超过 30 分钟，请先裁剪");
            }

            codec = MediaCodec.createDecoderByType(mime);
            codec.configure(fmt, null, null, 0);
            codec.start();

            FloatList acc = new FloatList(1 << 20);
            MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
            boolean inputDone = false, outputDone = false;
            int idle = 0;
            int outRate = srcRate, outCh = srcCh, pcmEnc = AudioFormat.ENCODING_PCM_16BIT;

            while (!outputDone) {
                if (!inputDone) {
                    int inIdx = codec.dequeueInputBuffer(10000);
                    if (inIdx >= 0) {
                        ByteBuffer ib = codec.getInputBuffer(inIdx);
                        int size = ib == null ? -1 : ex.readSampleData(ib, 0);
                        if (size < 0) {
                            codec.queueInputBuffer(inIdx, 0, 0, 0, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                            inputDone = true;
                        } else {
                            codec.queueInputBuffer(inIdx, 0, size, ex.getSampleTime(), 0);
                            ex.advance();
                        }
                    }
                }

                int outIdx = codec.dequeueOutputBuffer(info, 10000);
                if (outIdx >= 0) {
                    ByteBuffer ob = codec.getOutputBuffer(outIdx);
                    if (ob != null && info.size > 0) {
                        ob.position(info.offset);
                        ob.limit(info.offset + info.size);
                        append(acc, ob, pcmEnc, outCh);
                    }
                    codec.releaseOutputBuffer(outIdx, false);
                    if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) outputDone = true;
                } else if (outIdx == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    MediaFormat of = codec.getOutputFormat();
                    outRate = of.getInteger(MediaFormat.KEY_SAMPLE_RATE);
                    outCh = of.getInteger(MediaFormat.KEY_CHANNEL_COUNT);
                    if (of.containsKey(MediaFormat.KEY_PCM_ENCODING))
                        pcmEnc = of.getInteger(MediaFormat.KEY_PCM_ENCODING);
                } else if (outIdx == MediaCodec.INFO_TRY_AGAIN_LATER && inputDone) {
                    if (++idle > 300) break;   // 约 3 秒没有输出，判定解码器已结束
                } else {
                    idle = 0;
                }
            }

            float[] mono = acc.toArray();
            Result r = new Result();
            r.sampleRate = targetRate;
            r.pcm = Resampler.resample(mono, outRate, targetRate);
            r.source = mime + " " + outRate + "Hz/" + outCh + "ch";
            return r;
        } finally {
            if (codec != null) {
                try { codec.stop(); } catch (Exception ignored) {}
                try { codec.release(); } catch (Exception ignored) {}
            }
            ex.release();
        }
    }

    private static void append(FloatList acc, ByteBuffer bb, int pcmEnc, int ch) {
        bb.order(ByteOrder.LITTLE_ENDIAN);
        if (pcmEnc == AudioFormat.ENCODING_PCM_FLOAT) {
            int frames = bb.remaining() / 4 / ch;
            for (int f = 0; f < frames; f++) {
                float s = 0;
                for (int c = 0; c < ch; c++) s += bb.getFloat();
                acc.add(s / ch);
            }
        } else if (pcmEnc == AudioFormat.ENCODING_PCM_8BIT) {
            int frames = bb.remaining() / ch;
            for (int f = 0; f < frames; f++) {
                float s = 0;
                for (int c = 0; c < ch; c++) s += ((bb.get() & 0xff) - 128) / 128f;
                acc.add(s / ch);
            }
        } else {  // 16 bit
            int frames = bb.remaining() / 2 / ch;
            for (int f = 0; f < frames; f++) {
                float s = 0;
                for (int c = 0; c < ch; c++) s += bb.getShort() / 32768f;
                acc.add(s / ch);
            }
        }
    }

    private static float[] toMono(short[] pcm, int ch) {
        if (ch <= 1) {
            float[] o = new float[pcm.length];
            for (int i = 0; i < pcm.length; i++) o[i] = pcm[i] / 32768f;
            return o;
        }
        int n = pcm.length / ch;
        float[] o = new float[n];
        for (int i = 0; i < n; i++) {
            float s = 0;
            for (int c = 0; c < ch; c++) s += pcm[i * ch + c] / 32768f;
            o[i] = s / ch;
        }
        return o;
    }

    private static byte[] readAll(InputStream in) throws Exception {
        java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
        byte[] b = new byte[1 << 16];
        int n;
        while ((n = in.read(b)) > 0) bos.write(b, 0, n);
        return bos.toByteArray();
    }

    /** 轻量可增长 float 数组。 */
    static final class FloatList {
        private float[] a;
        private int n;

        FloatList(int cap) { a = new float[Math.max(16, cap)]; }

        void add(float v) {
            if (n == a.length) {
                float[] b = new float[a.length + (a.length >> 1)];
                System.arraycopy(a, 0, b, 0, n);
                a = b;
            }
            a[n++] = v;
        }

        float[] toArray() {
            float[] o = new float[n];
            System.arraycopy(a, 0, o, 0, n);
            return o;
        }
    }
}
