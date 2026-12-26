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
        // 4.0.59：把 CYL 里与 FLAC 同构的元数据块（SEEKTABLE / CUE / APPLICATION / PICTURE）接到剖析页。
        try {
            long[] sp = CyrCylMeta.seekPoints(path);
            int n = sp == null ? 0 : sp.length / 3;
            if (n > 0) {
                long first = sp[0], last = sp[(n - 1) * 3];
                notes.add("SEEKTABLE：" + n + " 个定位点 · " + secText(first, rate) + "–" + secText(last, rate));
            }
        } catch (Throwable ignored) {
        }
        try {
            byte[] cueBytes = CyrCylMeta.cuesheet(path);
            CyrCueSheet cue = CyrCueSheet.parse(cueBytes);
            if (cue != null) {
                StringBuilder sb = new StringBuilder();
                sb.append("CUE 提示表：").append(cue.isCd ? "CD" : "非 CD")
                  .append(" · ").append(cue.tracks.size()).append(" 轨");
                if (cue.leadInSamples > 0 && rate > 0) {
                    sb.append(" · lead-in ").append(secText(cue.leadInSamples, rate));
                }
                if (!cue.tracks.isEmpty() && rate > 0) {
                    CyrCueSheet.Track t0 = cue.tracks.get(0);
                    CyrCueSheet.Track tz = cue.tracks.get(cue.tracks.size() - 1);
                    sb.append(" · 首轨 ").append(secText(t0.offsetSamples, rate))
                      .append(" / 末轨 ").append(secText(tz.offsetSamples, rate));
                }
                notes.add(sb.toString());
            }
        } catch (Throwable ignored) {
        }
        try {
            byte[] app = CyrCylMeta.application(path);
            if (app != null && app.length >= 4) {
                String id = CyrCylMeta.applicationId(app);
                notes.add("APPLICATION：" + (id.isEmpty() ? "????" : id) + " · " + Math.max(0, app.length - 4) + " B 负载");
            }
        } catch (Throwable ignored) {
        }
        try {
            byte[] pic = CyrCylMeta.picture(path);
            if (pic != null && pic.length >= 32) {
                int type = le32(pic, 0);
                int ml = le32(pic, 4);
                if (ml >= 0 && ml <= 64 && 8 + ml + 4 <= pic.length) {
                    String mime = new String(pic, 8, ml, java.nio.charset.StandardCharsets.US_ASCII);
                    int p = 8 + ml;
                    int descLen = le32(pic, p);
                    p += 4;
                    if (descLen >= 0 && p + descLen + 20 <= pic.length) {
                        int dl = le32(pic, p + descLen + 16);
                        notes.add("PICTURE：type " + type + " · " + (mime.isEmpty() ? "未知 MIME" : mime)
                                + " · " + Math.max(0, dl) + " B");
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        if (duration > 0 && f.length() > 0) {
            notes.add("容器实际平均码率：" + (f.length() * 8000L / duration) + " kbps（FLAC 语义参考）");
        }
        notes.add("多轨原生解码；首次播放生成 WAV 缓存，剖析不依赖 MediaExtractor");
        notes.add("CUE 分轨播放/导入 · SEEKTABLE 直接寻址 · CUESHEET/APPLICATION 写入：主界面「CYL 工具」入口");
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

    private static String secText(long samples, int rate) {
        if (rate <= 0) return "0.00s";
        return String.format(Locale.US, "%.2fs", samples / (double) rate);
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
