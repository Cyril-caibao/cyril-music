package com.cyril.app;

import com.cyril.codec.CylCodec;

import com.multitrack.app.player.data.AudioSpec;
import com.multitrack.app.player.data.SongEntity;
import com.arthenica.ffmpegkit.FFmpegKitConfig;
import com.arthenica.ffmpegkit.FFprobeKit;
import com.arthenica.ffmpegkit.Level;
import com.arthenica.ffmpegkit.MediaInformation;
import com.arthenica.ffmpegkit.MediaInformationSession;
import com.arthenica.ffmpegkit.ReturnCode;
import com.arthenica.ffmpegkit.StreamInformation;

import java.io.File;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** 剖析页专用：直接读 CYL/CYR 头，不再交给 MediaExtractor（它不认识这两种容器）。 */
public final class CyrAnalysis {

    private CyrAnalysis() {
    }

    public static AudioSpec read(SongEntity s) {
        if (s == null) return null;
        String path = s.getPath();
        if (path == null) return null;
        String low = path.toLowerCase(Locale.US);
        try {
            if (low.endsWith(".cyl")) return readCyl(s, path);
            if (low.endsWith(".cyr")) return readCyr(s, path);
            return probe(s, path);
        } catch (Throwable ignored) {
        }
        return null;
    }

    /** 非 CYR/CYL：用 FFprobe/FFmpeg 读取真实声道数，MediaExtractor 不认识的格式也能剖析。 */
    private static AudioSpec probe(SongEntity s, String path) throws Exception {
        File f = new File(path);
        if (!f.exists()) return null;
        FFmpegKitConfig.setLogLevel(Level.AV_LOG_ERROR);
        MediaInformationSession session = FFprobeKit.getMediaInformation(path);
        if (session == null || !ReturnCode.isSuccess(session.getReturnCode())) return null;
        MediaInformation mi = session.getMediaInformation();
        if (mi == null) return null;
        StreamInformation audio = null;
        for (StreamInformation st : mi.getStreams()) {
            if (st.getType() != null && st.getType().equals("audio")) { audio = st; break; }
        }
        if (audio == null) return null;
        int ch = 2;
        int sr = 44100;
        int bits = 16;
        try {
            Long c = audio.getNumberProperty("channels");
            if (c != null && c > 0) ch = c.intValue();
        } catch (Throwable ignored) { }
        try {
            Long r = audio.getNumberProperty("sample_rate");
            if (r == null) r = audio.getNumberProperty("sampleRate");
            if (r != null && r > 0) sr = r.intValue();
        } catch (Throwable ignored) { }
        try {
            Long b = audio.getNumberProperty("bits_per_sample");
            if (b != null && b > 0) bits = b.intValue();
        } catch (Throwable ignored) { }
        long duration = s.getDurationMs();
        try {
            String d = mi.getDuration();
            if (d != null) {
                double sec = Double.parseDouble(d);
                if (sec > 0) duration = (long) (sec * 1000);
            }
        } catch (Throwable ignored) { }
        long bitrate = 0;
        try {
            String br = mi.getBitrate();
            if (br != null) bitrate = Long.parseLong(br);
        } catch (Throwable ignored) { }
        String codec = audio.getCodecLong() != null ? audio.getCodecLong() : audio.getCodec();
        String container = mi.getFormat() != null ? mi.getFormat().toUpperCase(Locale.US) : "FFmpeg";
        List<String> notes = new ArrayList<>();
        notes.add("FFmpeg 解码器 · " + ch + " 声道 · " + sr + " Hz");
        if (audio.getChannelLayout() != null) notes.add("声道布局：" + audio.getChannelLayout());
        return new AudioSpec(container, codec == null ? "FFmpeg" : codec, sr, bits, ch, bitrate, duration,
                f.length(), Boolean.FALSE, Boolean.TRUE, null, notes);
    }

    private static AudioSpec readCyl(SongEntity s, String path) throws Exception {
        File f = new File(path);
        byte[] h = new byte[64];
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            if (r.read(h) < 64) return null;
        }
        if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'L' || h[3] != '1') return null;
        int version = le16(h, 4);
        int rate = le32(h, 12);
        int bits = h[8] & 0xff;
        int ch = h[9] & 0xff;
        int stems = le16(h, 30);
        int block = le32(h, 24);
        int profile = h[28] & 0xff;
        long total = le64(h, 16);
        long duration = rate > 0 && total > 0 ? total * 1000L / rate : s.getDurationMs();
        long bitrate = (long) Math.max(1, rate) * Math.max(1, bits) * Math.max(1, ch);
        String codec = "CYL 无损多轨" + (stems > 1 ? " · " + stems + " 轨" : "");
        List<String> notes = new ArrayList<>();
        notes.add("CYL v" + version + " · profile " + profile + " · block " + block + " 样本");
        try {
            String sm = CylCodec.nativeMetaSummary(path);
            if (sm != null && !sm.isEmpty()) notes.add(sm);
        } catch (Throwable ignored) {
        }
        notes.add("多轨原生解码；首次播放生成 WAV 缓存，剖析不依赖 MediaExtractor");
        return new AudioSpec("CYL", codec, rate, bits, ch, bitrate, duration,
                f.length(), Boolean.TRUE, Boolean.FALSE, null, notes);
    }

    private static AudioSpec readCyr(SongEntity s, String path) throws Exception {
        File f = new File(path);
        byte[] h = new byte[48];
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            if (r.read(h) < 48) return null;
        }
        if (h[0] != 'C' || h[1] != 'Y' || h[2] != 'R' || h[3] != '1') return null;
        int version = le16(h, 4);
        int flags = le16(h, 6);
        int rate = version == 2 ? le32(h, 10) : le32(h, 8);
        int ch = version == 2 ? le16(h, 14) : 2;
        int bits = 16;
        long duration = s.getDurationMs();
        long bitrate = 0;
        boolean lossless = false;
        boolean vbr = true;
        String codec;
        List<String> notes = new ArrayList<>();

        if (version == 2 && (flags & 2) != 0) {
            codec = "CYR HiFi";
            lossless = true;
            vbr = false;
            notes.add("内嵌完整媒体（FLAC/MP3/WAV），播放时直接解包，不经过神经解码");
        } else if (version == 2) {
            int k = le16(h, 18);
            int payload = le32(h, 30);
            long samples = le32(h, 26) & 0xffffffffL;
            if (rate > 0 && samples > 0) duration = samples * 1000L / rate;
            if (duration > 0) bitrate = payload * 8000L / duration;
            codec = "CYR Neural · RVQ " + k;
            notes.add("神经码流，首次播放解码到 WAV 缓存；剖析显示的是容器头参数");
        } else {
            codec = "CYR v1";
            if (duration > 0) bitrate = f.length() * 8000L / duration;
            notes.add("CYR v1 神经码流");
        }
        if (rate <= 0) rate = 0;
        if (ch <= 0) ch = 2;
        notes.add("CYR 头 48 字节；独立解码器，不交给 MediaExtractor");
        return new AudioSpec("CYR", codec, rate, bits, ch, bitrate, duration,
                f.length(), lossless ? Boolean.TRUE : Boolean.FALSE, vbr ? Boolean.TRUE : Boolean.FALSE, null, notes);
    }

    private static int le16(byte[] b, int o) {
        return (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8);
    }

    private static int le32(byte[] b, int o) {
        return (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8) | ((b[o + 2] & 0xff) << 16) | ((b[o + 3] & 0xff) << 24);
    }

    private static long le64(byte[] b, int o) {
        long v = 0;
        for (int i = 7; i >= 0; i--) v = (v << 8) | (b[o + i] & 0xffL);
        return v;
    }
}
