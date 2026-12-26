package com.cyril.codec;

import android.content.Context;
import android.media.MediaCodec;
import android.media.MediaCodecInfo;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaMuxer;
import android.net.Uri;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * 高保真档：把源音频装进 .cyr。
 *
 * 两条路线：
 * <ul>
 * <li><b>直通</b>：源本身已经是压缩音频（mp3 / aac / opus …）→ 原始字节原样封装，
 * 播放时与源文件**逐字节一致**，零损失、零耗时。</li>
 * <li><b>AAC 192k 转码</b>：源是无损（wav / flac）或码率 ≥ 256 kbps 时，用系统 AAC-LC
 * 编码器转成 m4a 再封装，体积约为 WAV 的 1/7，听感接近原文件。</li>
 * </ul>
 * 转码失败会**自动退回直通**，保证任何情况下都能听到声音。
 */
public final class HiFi {

    public interface Progress {
        void onProgress(String msg);
    }

    public static final class Result {
        public byte[] cyr;
        public String mode;       // "AAC 192k" / "原样直通"
        public String source;     // 源描述
        public double seconds;
        public int rate;
        public int channels;
    }

    public static final int AAC_BITRATE = 192000;
    private static final int AAC_CHUNK = 4096;     // 每次喂给编码器的帧数

    private HiFi() {}

    // ------------------------------------------------------------------ 判定

    /** 只看头 8 字节，判断这是不是高保真档的 .cyr。 */
    public static boolean isHiFi(Context ctx, Uri uri) {
        InputStream in = null;
        try {
            in = ctx.getContentResolver().openInputStream(uri);
            if (in == null) return false;
            byte[] h = new byte[8];
            int n = 0;
            while (n < 8) {
                int k = in.read(h, n, 8 - n);
                if (k < 0) break;
                n += k;
            }
            if (n < 8) return false;
            if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'R' || h[3] != '1') return false;
            int flags = (h[6] & 0xff) | ((h[7] & 0xff) << 8);
            return (flags & NeuralContainer.FLAG_HIFI) != 0;
        } catch (Exception e) {
            return false;
        } finally {
            close(in);
        }
    }

    // ------------------------------------------------------------------ 编码

    public static Result encode(Context ctx, Uri uri, String name, File cacheDir, Progress p) throws Exception {
        return encode(ctx, uri, name, cacheDir, 0, p);
    }

    /**
     * @param aacBitrate 0 = 原样直通（零损失）；>0 = AAC-LC 转码到该码率
     */
    public static Result encode(Context ctx, Uri uri, String name, File cacheDir, int aacBitrate, Progress p) throws Exception {
        MediaExtractor ex = new MediaExtractor();
        MediaFormat fmt = null;
        String mime = null;
        int rate = 0, ch = 0, bitrate = 0;
        try {
            ex.setDataSource(ctx, uri, null);
            for (int i = 0; i < ex.getTrackCount(); i++) {
                MediaFormat f = ex.getTrackFormat(i);
                String m = f.getString(MediaFormat.KEY_MIME);
                if (m != null && m.startsWith("audio/")) {
                    fmt = f;
                    mime = m;
                    break;
                }
            }
        } finally {
            ex.release();
        }
        if (fmt == null) throw new IllegalStateException("这个文件里没有音频轨");

        if (fmt.containsKey(MediaFormat.KEY_SAMPLE_RATE)) rate = fmt.getInteger(MediaFormat.KEY_SAMPLE_RATE);
        if (fmt.containsKey(MediaFormat.KEY_CHANNEL_COUNT)) ch = fmt.getInteger(MediaFormat.KEY_CHANNEL_COUNT);
        if (fmt.containsKey(MediaFormat.KEY_BIT_RATE)) bitrate = fmt.getInteger(MediaFormat.KEY_BIT_RATE);

        // 用户选了"直接封装"就零损失直通；选了具体码率就转 AAC
        if (aacBitrate <= 0 || rate <= 0 || ch <= 0) {
            return passthrough(ctx, uri, name, mime, rate, ch, p, "原样直通（零损失）");
        }

        File tmpPcm = new File(cacheDir, "hifi_dec.pcm");
        File tmpM4a = new File(cacheDir, "hifi_enc.m4a");
        try {
            if (p != null) p.onProgress("高保真：解码源音轨…");
            int[] rc = decodeToPcmFile(ctx, uri, tmpPcm, p);
            int outRate = rc[0], outCh = rc[1];
            if (outRate <= 0 || outCh <= 0) throw new IllegalStateException("解码源音轨失败");

            if (p != null) p.onProgress("高保真：AAC " + (aacBitrate / 1000) + " kbps 编码…");
            encodeAac(tmpPcm, tmpM4a, outRate, outCh, aacBitrate);

            byte[] media = readAll(tmpM4a);
            if (media.length < 512) throw new IllegalStateException("编码结果异常");

            long decodedSamples = tmpPcm.length() / (2L * Math.max(1, outCh));
            Result r = new Result();
            r.cyr = NeuralContainer.writeHiFi(media, "m4a", outRate, outCh, (int) Math.min(Integer.MAX_VALUE, decodedSamples));
            r.mode = "AAC " + (aacBitrate / 1000) + " kbps";
            r.source = mime + " " + outRate + "Hz/" + outCh + "ch";
            r.rate = outRate;
            r.channels = outCh;
            r.seconds = 0;
            return r;
        } catch (Throwable e) {
            // 任何异常都退回直通，保证一定能出声
            if (p != null) p.onProgress("高保真：转码失败（" + e.getMessage() + "），改用原样直通");
            return passthrough(ctx, uri, name, mime, rate, ch, p, "原样直通（转码回退）");
        } finally {
            //noinspection ResultOfMethodCallIgnored
            tmpPcm.delete();
            //noinspection ResultOfMethodCallIgnored
            tmpM4a.delete();
        }
    }

    private static Result passthrough(Context ctx, Uri uri, String name, String mime,
                                      int rate, int ch, Progress p, String mode) throws Exception {
        if (p != null) p.onProgress("高保真：原样封装（零损失）…");
        InputStream in = ctx.getContentResolver().openInputStream(uri);
        if (in == null) throw new IllegalStateException("打不开源文件");
        ByteArrayOutputStream bos = new ByteArrayOutputStream(1 << 20);
        try {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) bos.write(buf, 0, n);
        } finally {
            close(in);
        }
        byte[] media = bos.toByteArray();
        String ext = extOf(mime, name);
        Result r = new Result();
        r.cyr = NeuralContainer.writeHiFi(media, ext, rate, ch, 0);
        r.mode = mode;
        r.source = (mime == null ? "?" : mime) + " " + rate + "Hz/" + ch + "ch";
        r.rate = rate;
        r.channels = ch;
        return r;
    }

    private static boolean isRawPcm(String mime) {
        if (mime == null) return false;
        String m = mime.toLowerCase();
        return m.contains("raw") || m.contains("wav") || m.contains("wave") || m.contains("pcm");
    }

    private static String extOf(String mime, String name) {
        if (name != null) {
            int i = name.lastIndexOf('.');
            if (i > 0 && i < name.length() - 1 && name.length() - i <= 6) {
                return name.substring(i + 1).toLowerCase();
            }
        }
        if (mime != null) {
            String m = mime.toLowerCase();
            if (m.contains("mpeg")) return "mp3";
            if (m.contains("mp4a") || m.contains("aac")) return "m4a";
            if (m.contains("opus")) return "opus";
            if (m.contains("ogg") || m.contains("vorbis")) return "ogg";
            if (m.contains("flac")) return "flac";
            if (m.contains("wav")) return "wav";
        }
        return "bin";
    }

    // ------------------------------------------------------- 源解码 → 裸 PCM

    /** 解码整条音轨为 16 bit LE 裸 PCM 写到 file，返回 {rate, channels}。 */
    private static int[] decodeToPcmFile(Context ctx, Uri uri, File file, Progress p) throws Exception {
        MediaExtractor ex = new MediaExtractor();
        MediaCodec codec = null;
        OutputStream os = null;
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
            if (track < 0) throw new IllegalStateException("没有音频轨");
            ex.selectTrack(track);
            String mime = fmt.getString(MediaFormat.KEY_MIME);
            codec = MediaCodec.createDecoderByType(mime);
            codec.configure(fmt, null, null, 0);
            codec.start();

            os = new FileOutputStream(file);
            ByteBuffer out = ByteBuffer.allocate(1 << 16).order(ByteOrder.LITTLE_ENDIAN);
            MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
            int outRate = fmt.containsKey(MediaFormat.KEY_SAMPLE_RATE) ? fmt.getInteger(MediaFormat.KEY_SAMPLE_RATE) : 0;
            int outCh = fmt.containsKey(MediaFormat.KEY_CHANNEL_COUNT) ? fmt.getInteger(MediaFormat.KEY_CHANNEL_COUNT) : 0;
            int pcmEnc = android.media.AudioFormat.ENCODING_PCM_16BIT;
            boolean inputDone = false, outputDone = false;
            int idle = 0;
            long written = 0;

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
                        if (out.remaining() < ob.remaining() + 8) {   // 先落盘再继续攒
                            os.write(out.array(), 0, out.position());
                            out.clear();
                        }
                        written += appendPcm(out, ob, pcmEnc);
                        os.write(out.array(), 0, out.position());
                        out.clear();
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
                    if (++idle > 300) break;      // 约 3 s 无输出，判定结束
                }
            }
            os.flush();
            if (written <= 0) throw new IllegalStateException("源音轨解不出 PCM");
            return new int[]{outRate, outCh};
        } finally {
            close(os);
            if (codec != null) {
                try { codec.stop(); } catch (Exception ignored) {}
                try { codec.release(); } catch (Exception ignored) {}
            }
            ex.release();
        }
    }

    /** 把一块解码输出转成 16 bit LE 塞进 out，返回写入的采样数。 */
    private static long appendPcm(ByteBuffer out, ByteBuffer bb, int pcmEnc) {
        bb.order(ByteOrder.LITTLE_ENDIAN);
        int n;
        if (pcmEnc == android.media.AudioFormat.ENCODING_PCM_FLOAT) {
            n = bb.remaining() / 4;
            for (int i = 0; i < n; i++) {
                float f = bb.getFloat();
                if (f > 1f) f = 1f;
                if (f < -1f) f = -1f;
                out.putShort((short) Math.round(f * 32767f));
            }
        } else {
            n = bb.remaining() / 2;
            for (int i = 0; i < n; i++) out.putShort(bb.getShort());
        }
        return n;
    }

    // --------------------------------------------------------- PCM → m4a

    private static void encodeAac(File pcmFile, File m4a, int rate, int ch, int bitrate) throws Exception {
        if (rate <= 0) throw new IllegalStateException("采样率未知");
        if (ch <= 0) ch = 1;
        if (ch > 2) ch = 2;   // AudioFormat 只支持到立体声，>2 声道的源降为双声道

        MediaCodec codec = null;
        MediaMuxer muxer = null;
        FileInputStream in = null;
        try {
            MediaFormat fmt = MediaFormat.createAudioFormat(MediaFormat.MIMETYPE_AUDIO_AAC, rate, ch);
            fmt.setInteger(MediaFormat.KEY_AAC_PROFILE, MediaCodecInfo.CodecProfileLevel.AACObjectLC);
            fmt.setInteger(MediaFormat.KEY_BIT_RATE, bitrate);
            fmt.setInteger(MediaFormat.KEY_MAX_INPUT_SIZE, 1 << 17);

            codec = MediaCodec.createEncoderByType(MediaFormat.MIMETYPE_AUDIO_AAC);
            codec.configure(fmt, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE);
            codec.start();

            muxer = new MediaMuxer(m4a.getAbsolutePath(), MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4);
            in = new FileInputStream(pcmFile);

            MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
            byte[] chunk = new byte[AAC_CHUNK * ch * 2];
            int track = -1;
            boolean muxStarted = false, inputDone = false, outputDone = false;
            long ptsUs = 0;
            long lastMove = System.currentTimeMillis();

            while (!outputDone) {
                if (System.currentTimeMillis() - lastMove > 30000)
                    throw new IllegalStateException("AAC 编码超时");

                if (!inputDone) {
                    int inIdx = codec.dequeueInputBuffer(10000);
                    if (inIdx >= 0) {
                        ByteBuffer ib = codec.getInputBuffer(inIdx);
                        int want = ib == null ? 0 : ib.capacity();
                        int n = Math.min(want, chunk.length);
                        int read = in.read(chunk, 0, n);
                        if (read <= 0) {
                            codec.queueInputBuffer(inIdx, 0, 0, ptsUs, MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                            inputDone = true;
                        } else {
                            ib.clear();
                            ib.put(chunk, 0, read);
                            int frames = read / (2 * ch);
                            codec.queueInputBuffer(inIdx, 0, read, ptsUs, 0);
                            ptsUs += (long) (frames * 1_000_000L / rate);
                        }
                        lastMove = System.currentTimeMillis();
                    }
                }

                int outIdx = codec.dequeueOutputBuffer(info, 10000);
                if (outIdx == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                    track = muxer.addTrack(codec.getOutputFormat());
                    muxer.start();
                    muxStarted = true;
                    lastMove = System.currentTimeMillis();
                } else if (outIdx >= 0) {
                    ByteBuffer ob = codec.getOutputBuffer(outIdx);
                    if (ob != null && info.size > 0 && muxStarted
                            && (info.flags & MediaCodec.BUFFER_FLAG_CODEC_CONFIG) == 0) {
                        ob.position(info.offset);
                        ob.limit(info.offset + info.size);
                        muxer.writeSampleData(track, ob, info);
                    }
                    codec.releaseOutputBuffer(outIdx, false);
                    if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) outputDone = true;
                    lastMove = System.currentTimeMillis();
                }
            }
        } finally {
            close(in);
            if (codec != null) {
                try { codec.stop(); } catch (Exception ignored) {}
                try { codec.release(); } catch (Exception ignored) {}
            }
            if (muxer != null) {
                try { muxer.stop(); } catch (Exception ignored) {}
                try { muxer.release(); } catch (Exception ignored) {}
            }
        }
    }

    /** 把一段 PCM 编成 m4a 字节（细节层用）。 */
    public static byte[] encodePcmToAac(Context ctx, short[] pcm, int rate, int ch, int bitrate) throws Exception {
        File tmpPcm = new File(ctx.getCacheDir(), "layer.pcm");
        File tmpM4a = new File(ctx.getCacheDir(), "layer.m4a");
        try {
            try (FileOutputStream fo = new FileOutputStream(tmpPcm)) {
                byte[] buf = new byte[1 << 16];
                int i = 0, n = 0;
                while (i < pcm.length) {
                    short v = pcm[i++];
                    buf[n++] = (byte) v;
                    buf[n++] = (byte) (v >> 8);
                    if (n == buf.length) {
                        fo.write(buf, 0, n);
                        n = 0;
                    }
                }
                if (n > 0) fo.write(buf, 0, n);
            }
            encodeAac(tmpPcm, tmpM4a, rate, ch, bitrate);
            return readAll(tmpM4a);
        } finally {
            //noinspection ResultOfMethodCallIgnored
            tmpPcm.delete();
            //noinspection ResultOfMethodCallIgnored
            tmpM4a.delete();
        }
    }

    // ------------------------------------------------------------------ 播放

    /** 把 .cyr 里的原始媒体抽到磁盘缓存，返回可直接交给 MediaPlayer 的文件。 */
    public static File extract(Context ctx, Uri uri, File dir) throws Exception {
        InputStream in = ctx.getContentResolver().openInputStream(uri);
        if (in == null) throw new IllegalStateException("打不开 .cyr");
        byte[] all;
        try {
            ByteArrayOutputStream bos = new ByteArrayOutputStream(1 << 20);
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) bos.write(buf, 0, n);
            all = bos.toByteArray();
        } finally {
            close(in);
        }
        NeuralContainer.Parsed p = NeuralContainer.read(all);
        if (p.header == null || p.media == null) throw new IllegalArgumentException("不是高保真档的 .cyr");
        String ext = p.header.mediaExt == null ? "bin" : p.header.mediaExt;
        String key = Integer.toHexString((p.header.pcmSamples + ":" + all.length + ":" + ext).hashCode());
        File out = new File(dir, "hifi_" + key + "." + ext);
        if (!out.exists() || out.length() != p.media.length) {
            File tmp = new File(dir, "hifi_" + key + ".tmp");
            try (FileOutputStream fo = new FileOutputStream(tmp)) {
                fo.write(p.media);
            }
            if (out.exists()) {
                //noinspection ResultOfMethodCallIgnored
                out.delete();
            }
            if (!tmp.renameTo(out)) {
                try (FileOutputStream fo = new FileOutputStream(out)) {
                    fo.write(p.media);
                }
                //noinspection ResultOfMethodCallIgnored
                tmp.delete();
            }
        }
        return out;
    }

    // ------------------------------------------------------------------ 工具

    private static byte[] readAll(File f) throws Exception {
        try (FileInputStream in = new FileInputStream(f)) {
            ByteArrayOutputStream bos = new ByteArrayOutputStream((int) Math.min(1 << 22, f.length() + 16));
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) bos.write(buf, 0, n);
            return bos.toByteArray();
        }
    }

    private static void close(java.io.Closeable c) {
        if (c != null) {
            try { c.close(); } catch (Exception ignored) {}
        }
    }
}
