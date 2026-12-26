package com.cyril.app;

import android.content.Context;
import android.net.Uri;
import android.util.Log;

import com.arthenica.ffmpegkit.FFmpegKit;
import com.arthenica.ffmpegkit.FFmpegKitConfig;
import com.arthenica.ffmpegkit.FFmpegSession;
import com.arthenica.ffmpegkit.FFprobeKit;
import com.arthenica.ffmpegkit.FFprobeSession;
import com.arthenica.ffmpegkit.Level;
import com.arthenica.ffmpegkit.ReturnCode;
import com.multitrack.app.audio.AudioBufferStore;
import com.multitrack.app.audio.PcmBuffer;
import com.multitrack.app.model.Clip;
import com.multitrack.app.model.Project;
import com.multitrack.app.model.Track;
import com.cyril.codec.AudioImport;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Set;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;

import kotlin.Triple;

/**
 * FFmpeg 音频后端：处理除 CYR / CYL 以外的所有格式，并保留原始声道数。
 *
 * 设计要点：
 * - 解码结果落到 16bit / 44.1kHz WAV；PcmBuffer 的 left/right 仍供现有播放引擎使用，
 *   其它声道以 WAV 文件 + 峰值包络的形式挂在 PcmBuffer 上，避免把 5.1/7.1 全量 float
 *   一次性塞进 Java 堆。
 * - 多轨导出时按 PcmBuffer 的源 WAV 逐块混音，写出 N 声道 WAV；flac/m4a 再交给 FFmpeg 编码。
 */
public final class CyrFfmpeg {

    private static final String TAG = "CyrFfmpeg";
    private static final int BLOCK = 1024;
    private static final int OUT_BLOCK = 2048;

    private static final WeakIdentityMap<Source> SOURCES = new WeakIdentityMap<>();
    private static volatile Object activeEngine;
    private static final int MAX_CHANNELS = 16;
    /** 曾经出现过的多声道 bufferId（含派生缓冲），用于识别分割/裁剪产生的子缓冲。 */
    private static final Set<String> MCH_IDS = Collections.newSetFromMap(
            new java.util.concurrent.ConcurrentHashMap<String, Boolean>());
    private static final Map<PcmBuffer, StreamInfo> STREAM_INFOS =
            Collections.synchronizedMap(new WeakHashMap<PcmBuffer, StreamInfo>());
    private static final Map<String, ChannelEdit> CHANNEL_EDITS = new HashMap<>();
    /** 额外添加音频作为声道时的自定义声道名（key=bufferId, value=长度 16 的数组）。 */
    private static final Map<String, String[]> CHANNEL_LABELS = new HashMap<>();
    private static final Object EDIT_LOCK = new Object();
    private static final Object MON_LOCK = new Object();
    private static PcmBuffer monPcm;
    private static String monBufferId;
    private static float[] monOrigL;
    private static float[] monOrigR;
    private static float[] monRaw;
    private static float[] monScaled;
    private static int monCh = -1;

    private CyrFfmpeg() {
    }

    public static void setEngine(Object engine) {
        activeEngine = engine;
    }

    public static Object getEngine() {
        return activeEngine;
    }

    /** 把除 CYR/CYL 外的音频统一转成 44.1kHz/16bit WAV，并保留所有声道。 */
    /** 主播放器旧解码入口：非 CYR/CYL 一律走 FFmpeg，返回 AudioImport$Result（立体声交错）。 */
    public static AudioImport.Result decodeLegacy(Context ctx, Uri uri, String ext) throws Exception {
        String low = ext == null ? "" : ext.toLowerCase(java.util.Locale.US);
        if (low.endsWith(".cyr") || low.endsWith(".cyl") || low.endsWith("cyr") || low.endsWith("cyl")) {
            return null;
        }
        PcmBuffer pcm = decodePcm(ctx, uri, ext);
        if (pcm == null) return null;
        float[] l = pcm.getLeft();
        float[] r = pcm.getRight();
        if (l == null || r == null) return null;
        int frames = Math.min(l.length, r.length);
        float[] out = new float[frames * 2];
        for (int i = 0; i < frames; i++) {
            out[i * 2] = l[i];
            out[i * 2 + 1] = r[i];
        }
        AudioImport.Result result = new AudioImport.Result();
        result.pcm = out;
        result.sampleRate = pcm.getSampleRate();
        result.source = uri == null ? "" : uri.toString();
        return result;
    }

    /** TrueHD / E-AC-3（含 JOC/Atmos）码流探测结果与解码说明。 */
    public static final class StreamInfo {
        public String codec = "";
        public String codecLong = "";
        public String profile = "";
        public String channelLayout = "";
        public String decoder = "";
        public String sourceName = "";
        public int channels;
        public int sampleRate;
        public long bitRate;
        public long durationMs;
        public boolean trueHd;
        public boolean eac3;
        public boolean ac3;
        public boolean atmosJoc;
        public boolean rawBitstream;

        public boolean isTrueHdFamily() { return trueHd; }
        public boolean isEac3Family() { return eac3 || ac3; }

        public String label() {
            StringBuilder sb = new StringBuilder();
            String c = codec == null ? "" : codec.toLowerCase(Locale.US);
            if (c.equals("truehd") || c.equals("mlp")) sb.append(c.equals("mlp") ? "MLP" : "TrueHD");
            else if (c.equals("eac3") || ac3) sb.append("E-AC-3");
            else if (c.equals("ac3")) sb.append("AC-3");
            else if (c.isEmpty()) sb.append("音频码流");
            else sb.append(c.toUpperCase(Locale.US));
            if (atmosJoc) sb.append(atmosJocTag());
            if (channels > 0) sb.append(" · ").append(channels).append("声道");
            if (!channelLayout.isEmpty()) sb.append("（").append(channelLayout).append("）");
            if (sampleRate > 0) sb.append(" · ").append(sampleRate).append("Hz");
            if (!profile.isEmpty() && !profile.equalsIgnoreCase("unknown")) sb.append(" · ").append(profile);
            return sb.toString();
        }

        public String atmosJocTag() {
            // TrueHD 的 Atmos 对象在 MLP 扩展子流中；E-AC-3 的 JOC 在 EMDF 扩展中。
            return trueHd ? " + Atmos" : " JOC/Atmos";
        }
    }

    public static StreamInfo streamInfoOf(PcmBuffer pcm) {
        if (pcm == null) return null;
        synchronized (STREAM_INFOS) {
            return STREAM_INFOS.get(pcm);
        }
    }

    public static File pcmSourceFile(PcmBuffer pcm) {
        Source s = source(pcm);
        return s != null && s.file != null && s.file.exists() ? s.file : null;
    }

    public static long pcmSourceOffset(PcmBuffer pcm) {
        Source s = source(pcm);
        return s != null ? s.offset : 0L;
    }

    public static int pcmSourceChannels(PcmBuffer pcm) {
        Source s = source(pcm);
        if (s != null && s.channels > 0) return s.channels;
        return pcm != null ? pcm.getChannels() : 0;
    }

    public static int pcmSourceFrames(PcmBuffer pcm) {
        Source s = source(pcm);
        if (s != null && s.frames > 0) return s.frames;
        return pcm != null ? pcm.getFrames() : 0;
    }

    private static boolean isRawSpatialExt(String low) {
        return low.endsWith(".thd") || low.endsWith(".truehd") || low.endsWith(".mlp")
                || low.endsWith(".eac3") || low.endsWith(".ec3") || low.endsWith(".ac3");
    }

    private static boolean wantsStreamProbe(String name, String low) {
        if (isRawSpatialExt(low)) return true;
        if (low.contains("atmos") || low.contains("joc") || low.contains("truehd") || low.contains("eac3")) return true;
        return low.endsWith(".mkv") || low.endsWith(".mka") || low.endsWith(".m2ts")
                || low.endsWith(".mts") || low.endsWith(".ts") || low.endsWith(".mp4")
                || low.endsWith(".m4a") || low.endsWith(".mov") || low.endsWith(".webm");
    }

    private static String rawDecoderFor(String low) {
        if (low.endsWith(".mlp")) return "mlp";
        if (low.endsWith(".thd") || low.endsWith(".truehd")) return "truehd";
        if (low.endsWith(".eac3") || low.endsWith(".ec3")) return "eac3";
        if (low.endsWith(".ac3")) return "ac3";
        return "";
    }

    private static void parseProbeOutput(StreamInfo info, String out) {
        if (out == null) return;
        for (String line : out.split("\\r?\\n")) {
            int eq = line.indexOf('=');
            if (eq <= 0) continue;
            String k = line.substring(0, eq).trim();
            String v = line.substring(eq + 1).trim();
            if (k.equals("codec_name")) info.codec = v;
            else if (k.equals("codec_long_name")) info.codecLong = v;
            else if (k.equals("profile")) info.profile = v;
            else if (k.equals("channel_layout")) info.channelLayout = v;
            else if (k.equals("channels")) {
                try { info.channels = Integer.parseInt(v); } catch (Throwable ignored) { }
            } else if (k.equals("sample_rate")) {
                try { info.sampleRate = Integer.parseInt(v); } catch (Throwable ignored) { }
            } else if (k.equals("bit_rate")) {
                try { if (info.bitRate <= 0) info.bitRate = Long.parseLong(v); } catch (Throwable ignored) { }
            } else if (k.equals("duration")) {
                try { info.durationMs = Math.round(Double.parseDouble(v) * 1000.0); } catch (Throwable ignored) { }
            }
        }
    }

    private static void parseFfmpegInfoLog(StreamInfo info, String log) {
        if (log == null) return;
        String lowLog = log.toLowerCase(Locale.US);
        if (lowLog.contains("dolby digital plus + dolby atmos") || lowLog.contains("truehd + dolby atmos")
                || lowLog.contains("dolby atmos") || lowLog.contains(" joc")) {
            if (info.profile.isEmpty() || info.profile.equalsIgnoreCase("unknown")) {
                info.profile = info.profile.isEmpty() ? "Dolby Atmos" : info.profile + " / Dolby Atmos";
            }
            info.atmosJoc = true;
        }
        int ai = log.indexOf("Audio:");
        if (ai < 0) return;
        int nl = log.indexOf('\n', ai);
        String line = nl > ai ? log.substring(ai + 6, nl) : log.substring(ai + 6);
        String t = line.trim();
        int comma = t.indexOf(',');
        String codecTok = (comma > 0 ? t.substring(0, comma) : t).trim().toLowerCase(Locale.US);
        int sp = codecTok.indexOf(' ');
        if (sp > 0) codecTok = codecTok.substring(0, sp);
        if (info.codec.isEmpty()) info.codec = codecTok;
        if (info.sampleRate <= 0) {
            java.util.regex.Matcher m = java.util.regex.Pattern.compile("(\\d{4,6})\\s*Hz").matcher(line);
            if (m.find()) {
                try { info.sampleRate = Integer.parseInt(m.group(1)); } catch (Throwable ignored) { }
            }
        }
        if (info.channels <= 0) {
            if (line.contains("5.1")) info.channels = 6;
            else if (line.contains("7.1")) info.channels = 8;
            else if (line.contains("stereo")) info.channels = 2;
            else if (line.contains("mono")) info.channels = 1;
            else if (line.contains("6.1")) info.channels = 7;
            else if (line.contains("9.1.6")) info.channels = 16;
            if (line.contains("5.1.4")) info.channels = 10;
            if (line.contains("7.1.4")) info.channels = 12;
        }
        if (info.channelLayout.isEmpty()) {
            java.util.regex.Matcher m = java.util.regex.Pattern.compile("(5\\.1|7\\.1|6\\.1|5\\.1\\.4|7\\.1\\.4|5\\.1\\.2|7\\.1\\.2)(\\([a-z]+\\))?")
                    .matcher(line);
            if (m.find()) info.channelLayout = m.group(0);
        }
        if (info.bitRate <= 0) {
            java.util.regex.Matcher m = java.util.regex.Pattern.compile("(\\d+)\\s*kb/s").matcher(line);
            if (m.find()) {
                try { info.bitRate = Long.parseLong(m.group(1)) * 1000L; } catch (Throwable ignored) { }
            }
        }
    }

    private static void finalizeStreamInfo(StreamInfo info, String name) {
        String low = name == null ? "" : name.toLowerCase(Locale.US);
        if (info.codec == null) info.codec = "";
        String c = info.codec.toLowerCase(Locale.US);
        if (c.isEmpty()) {
            if (rawDecoderFor(low).equals("truehd") || rawDecoderFor(low).equals("mlp")) c = rawDecoderFor(low);
            else if (rawDecoderFor(low).equals("eac3")) c = "eac3";
            else if (rawDecoderFor(low).equals("ac3")) c = "ac3";
            info.codec = c;
        }
        info.trueHd = c.equals("truehd") || c.equals("mlp");
        info.eac3 = c.equals("eac3");
        info.ac3 = c.equals("ac3");
        String rd = rawDecoderFor(low);
        info.rawBitstream = !rd.isEmpty();
        if (!rd.isEmpty()) info.decoder = rd;
        else if (info.trueHd) info.decoder = "truehd";
        else if (info.eac3) info.decoder = "eac3";
        else if (info.ac3) info.decoder = "ac3";
        else info.decoder = c;
        String prof = info.profile == null ? "" : info.profile.toLowerCase(Locale.US);
        if (prof.contains("atmos") || prof.contains("joc") || low.contains("atmos") || low.contains("joc")) {
            info.atmosJoc = true;
        }
        if (info.atmosJoc) {
            if (info.profile.isEmpty() || info.profile.equalsIgnoreCase("unknown")) {
                info.profile = info.trueHd ? "TrueHD + Dolby Atmos" : "Dolby Digital Plus + Dolby Atmos";
            }
        }
    }

    /**
     * 探测 TrueHD / E-AC-3（含 JOC / Dolby Atmos）码流信息。
     * 优先使用 FFprobeKit；若当前 FFmpeg 包不含 ffprobe 可执行体，则回退解析 ffmpeg -i 日志。
     */
    public static StreamInfo probeAudioStream(Context context, Uri uri, String displayName) {
        File copied = null;
        boolean temp = false;
        try {
            if (context == null || uri == null) return null;
            initFfmpeg();
            copied = materialize(context, uri);
            if (copied == null || !copied.exists()) return null;
            String name = displayName != null && !displayName.trim().isEmpty() ? displayName : copied.getName();
            temp = !("file".equalsIgnoreCase(uri.getScheme()) && copied.getAbsolutePath().equals(uri.getPath()));
            return probeFile(copied, name);
        } catch (Throwable t) {
            Log.w(TAG, "probeAudioStream failed", t);
            return null;
        } finally {
            if (temp) safeDelete(copied);
        }
    }

    private static StreamInfo probeFile(File in, String name) {
        try {
            StreamInfo info = new StreamInfo();
            info.sourceName = name;
            String path = in.getAbsolutePath();
            String out = null;
            try {
                FFprobeSession ps = FFprobeKit.executeWithArguments(new String[]{
                        "-v", "error", "-select_streams", "a:0",
                        "-show_entries", "stream=codec_name,codec_long_name,profile,channels,channel_layout,sample_rate,bit_rate:format=duration,bit_rate",
                        "-of", "default=noprint_wrappers=1", path
                });
                if (ps != null) out = ps.getOutput();
            } catch (Throwable ignored) { }
            parseProbeOutput(info, out);
            if (info.codec.isEmpty() || info.channels <= 0) {
                try {
                    FFmpegSession fs = FFmpegKit.executeWithArguments(new String[]{"-hide_banner", "-i", path});
                    String log = fs != null ? fs.getOutput() : null;
                    parseFfmpegInfoLog(info, log);
                } catch (Throwable ignored) { }
            }
            finalizeStreamInfo(info, name);
            return info;
        } catch (Throwable t) {
            Log.w(TAG, "probeFile failed", t);
            return null;
        }
    }

    public static PcmBuffer decodePcm(Context context, Uri uri, String displayName) {
        return decodePcm(context, uri, displayName, false);
    }

    /**
     * 解码音频为 PCM。downmixStereo=true 时用 FFmpeg -ac 2 把任意声道数（5.1 / 7.1 / 7.1.4 等）
     * 下混为双声道，供「全景声 · 把一段音频当做一个声源」使用。
     */
    public static PcmBuffer decodePcm(Context context, Uri uri, String displayName, boolean downmixStereo) {
        File in = null;
        File out = null;
        File copied = null;
        boolean tempInput = false;
        try {
            if (context == null || uri == null) return null;
            initFfmpeg();
            copied = materialize(context, uri);
            in = copied;
            tempInput = !("file".equalsIgnoreCase(uri.getScheme()) && copied != null && copied.getAbsolutePath().equals(uri.getPath()));
            out = new File(context.getCacheDir(), "cyr_ff_" + System.nanoTime() + ".wav");
            String nm = displayName != null ? displayName : in.getName();
            String lowName = (nm + " " + in.getName()).toLowerCase(Locale.US);
            boolean bitstreamCandidate = wantsStreamProbe(nm, lowName);
            StreamInfo streamInfo = null;
            if (bitstreamCandidate) {
                try { streamInfo = probeFile(in, nm); } catch (Throwable ignored) { }
            }
            String forced = rawDecoderFor(lowName);
            java.util.ArrayList<String> argList = new java.util.ArrayList<>();
            argList.add("-y");
            argList.add("-v");
            argList.add("error");
            if (!forced.isEmpty()) {
                // 输入侧显式指定解码器：TrueHD / MLP / E-AC-3 JOC / AC-3
                argList.add("-c:a");
                argList.add(forced);
            }
            argList.add("-i");
            argList.add(in.getAbsolutePath());
            argList.add("-map");
            argList.add("0:a:0");
            argList.add("-vn");
            argList.add("-sn");
            argList.add("-dn");
            argList.add("-c:a");
            argList.add("pcm_s16le");
            argList.add("-ar");
            argList.add("44100");
            if (downmixStereo) {
                argList.add("-ac");
                argList.add("2");
            }
            argList.add(out.getAbsolutePath());
            String[] args = argList.toArray(new String[0]);
            FFmpegSession session = FFmpegKit.executeWithArguments(args);
            if (session == null || !ReturnCode.isSuccess(session.getReturnCode())) {
                Log.w(TAG, "ffmpeg decode failed: " + (session == null ? "null session" : session.getFailStackTrace()));
                safeDelete(out);
                return null;
            }
            WavData w = parseWav(out);
            if (w == null || w.frames <= 0 || w.channels <= 0) {
                safeDelete(out);
                return null;
            }
            Source src = readSource(out, w);
            if (src == null) {
                safeDelete(out);
                return null;
            }
            PcmBuffer pcm = new PcmBuffer(44100, w.channels, src.left, src.right, w.frames, (Triple) null);
            synchronized (SOURCES) {
                SOURCES.put(pcm, src);
            }
            if (streamInfo != null) {
                if (streamInfo.channels <= 0) streamInfo.channels = w.channels;
                if (streamInfo.sampleRate <= 0) streamInfo.sampleRate = 44100;
                synchronized (STREAM_INFOS) { STREAM_INFOS.put(pcm, streamInfo); }
                Log.i(TAG, "bitstream decoded: " + streamInfo.label() + " decoder=" + streamInfo.decoder
                        + " -> " + w.channels + "ch/" + w.frames + "f");
            }
            if (w.channels > 2) {
                // 真正的 bufferId 会在 ImportAudio 调用 AudioBufferStore.put 时登记
            }
            Log.i(TAG, "decoded " + displayName + " -> " + w.channels + "ch/" + w.frames + " frames (" + out.getName() + ")");
            return pcm;
        } catch (Throwable t) {
            Log.w(TAG, "decodePcm failed", t);
            safeDelete(out);
            return null;
        } finally {
            if (tempInput) safeDelete(copied);
        }
    }

    /** 把已经是 16 bit / 目标采样率的多声道 WAV 登记为 PcmBuffer 的 Source（CYL 多声道导入用）。 */
    public static PcmBuffer loadWavFile(File wav, int expectRate, int expectCh) {
        try {
            if (wav == null || !wav.exists() || expectCh <= 2) return null;
            WavData w = parseWav(wav);
            if (w == null || w.bits != 16 || w.channels != expectCh || w.channels <= 2) return null;
            if (expectRate > 0 && w.sampleRate != expectRate) return null;
            Source src = readSource(wav, w);
            if (src == null || src.validFrames <= 0) return null;
            PcmBuffer pcm = new PcmBuffer(w.sampleRate, w.channels, src.left, src.right, w.frames, (Triple) null);
            synchronized (SOURCES) {
                SOURCES.put(pcm, src);
            }
            return pcm;
        } catch (Throwable t) {
            Log.w(TAG, "loadWavFile failed", t);
            return null;
        }
    }

    /**
     * 4.0.61：CUE 分轨导入工程用。读取 16bit WAV（1~8 声道）生成 2 声道 PcmBuffer：
     * 单声道复制到 L/R，多声道把第 3 声道以后平均叠加到 L/R（简单折成立体声）。
     */
    public static PcmBuffer loadStereoWav(File wav) {
        try {
            if (wav == null || !wav.exists()) return null;
            WavData w = parseWav(wav);
            if (w == null || w.bits != 16 || w.channels < 1 || w.frames <= 0) return null;
            int frames = w.frames;
            int ch = w.channels;
            int frameBytes = ch * 2;
            float[] left = new float[frames];
            float[] right = new float[frames];
            byte[] buf = new byte[Math.min(65536, Math.max(frameBytes, 4096 * frameBytes))];
            try (RandomAccessFile raf = new RandomAccessFile(wav, "r")) {
                raf.seek(w.dataOffset);
                int done = 0;
                while (done < frames) {
                    int n = Math.min(frames - done, buf.length / frameBytes);
                    if (n <= 0) break;
                    int need = n * frameBytes;
                    int got = 0;
                    while (got < need) {
                        int r = raf.read(buf, got, need - got);
                        if (r <= 0) break;
                        got += r;
                    }
                    int gotFrames = got / frameBytes;
                    if (gotFrames <= 0) break;
                    int bp = 0;
                    for (int i = 0; i < gotFrames; i++) {
                        float l, rr;
                        short s0 = (short) ((buf[bp] & 0xff) | (buf[bp + 1] << 8));
                        if (ch == 1) {
                            l = rr = s0 / 32768f;
                        } else {
                            short s1 = (short) ((buf[bp + 2] & 0xff) | (buf[bp + 3] << 8));
                            l = s0 / 32768f;
                            rr = s1 / 32768f;
                            if (ch > 2) {
                                float extra = 0f;
                                for (int c = 2; c < ch; c++) {
                                    int q = bp + c * 2;
                                    short sv = (short) ((buf[q] & 0xff) | (buf[q + 1] << 8));
                                    extra += sv / 32768f;
                                }
                                extra /= (ch - 2);
                                l += extra;
                                rr += extra;
                            }
                        }
                        if (l > 1f) l = 1f; else if (l < -1f) l = -1f;
                        if (rr > 1f) rr = 1f; else if (rr < -1f) rr = -1f;
                        left[done + i] = l;
                        right[done + i] = rr;
                        bp += frameBytes;
                    }
                    done += gotFrames;
                    if (gotFrames < n) break;
                }
            }
            return new PcmBuffer(w.sampleRate > 0 ? w.sampleRate : 44100, 2, left, right, frames, (Triple) null);
        } catch (Throwable t) {
            Log.w(TAG, "loadStereoWav failed", t);
            return null;
        }
    }

    /** 创建 3~8 声道的后台结果：N 声道 WAV 源 + 复用原 L/R 的 PcmBuffer。 */
    public static final class MultiChannelResult {
        public PcmBuffer pcm;
        public File wav;
        public int frames;
        public int sampleRate;
        public int channels;
    }

    /**
     * 渲染写盘完成后，从输出 WAV 流式读取第 1/2 声道为浮点数组。
     * 渲染阶段不需要预分配这两条整段浮点数组，可显著降低 16 声道 / 长音频渲染峰值内存，
     * 避免旧流程在 UI 线程先分配 outL/outR 导致 OOM 闪退。
     */
    public static float[][] readSpatialStereo(File wav, int expectFrames) throws IOException {
        try {
            WavData w = parseWav(wav);
            if (w == null) throw new IOException("渲染 WAV 解析失败");
            int frames = expectFrames > 0 ? Math.min(expectFrames, w.frames) : w.frames;
            if (frames <= 0) throw new IOException("渲染 WAV 没有音频帧");
            float[] left = new float[frames];
            float[] right = new float[frames];
            final int ch = w.channels;
            final int frameBytes = ch * 2;
            final int blockFrames = Math.max(1, Math.min(4096, (1 << 16) / Math.max(2, frameBytes)));
            byte[] buf = new byte[blockFrames * frameBytes];
            try (RandomAccessFile raf = new RandomAccessFile(wav, "r")) {
                raf.seek(w.dataOffset);
                int done = 0;
                while (done < frames) {
                    int n = Math.min(blockFrames, frames - done);
                    raf.readFully(buf, 0, n * frameBytes);
                    int bp = 0;
                    for (int i = 0; i < n; i++) {
                        int sl = (buf[bp] & 0xFF) | (buf[bp + 1] << 8);
                        left[done + i] = sl / 32768f;
                        if (ch > 1) {
                            int sr = (buf[bp + 2] & 0xFF) | (buf[bp + 3] << 8);
                            right[done + i] = sr / 32768f;
                        } else {
                            right[done + i] = sl / 32768f;
                        }
                        bp += frameBytes;
                    }
                    done += n;
                }
            }
            return new float[][]{left, right};
        } catch (IOException e) {
            throw e;
        } catch (Throwable t) {
            throw new IOException("读取渲染 WAV 失败：" + (t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName()));
        }
    }

    /**
     * 登记离线 3D 全景声生成的 16bit WAV（2~16 声道），复用渲染器已算好的 L/R 浮点与分段包络，
     * 不再整文件回读，避免长片段多声道结果重复占用内存。WAV 可包含 cyrO 对象元数据块。
     */
    public static PcmBuffer registerSpatialWav(File wav, float[] left, float[] right, float[][] env) {
        try {
            if (wav == null || !wav.exists() || left == null || right == null) return null;
            WavData w = parseWav(wav);
            if (w == null || w.bits != 16 || w.channels <= 0 || w.channels > MAX_CHANNELS) return null;
            int frames = Math.min(w.frames, Math.min(left.length, right.length));
            if (frames <= 0) return null;
            Source src = new Source();
            src.file = wav;
            src.offset = w.dataOffset;
            src.channels = w.channels;
            src.sampleRate = w.sampleRate;
            src.frames = w.frames;
            src.validFrames = frames;
            src.left = left;
            src.right = right;
            src.env = env != null ? env : new float[w.channels][(frames + BLOCK - 1) / BLOCK];
            src.cacheBlock = -1;
            PcmBuffer pcm = new PcmBuffer(w.sampleRate, w.channels, left, right, frames, (Triple) null);
            synchronized (SOURCES) {
                SOURCES.put(pcm, src);
            }
            return pcm;
        } catch (Throwable t) {
            Log.w(TAG, "registerSpatialWav failed", t);
            return null;
        }
    }

    /** 兼容旧调用：创建三声道。 */
    public static MultiChannelResult buildThreeChannelBuffer(File dir, PcmBuffer src) throws Exception {
        return buildMultiChannelBuffer(dir, src, 3);
    }

    /** 3~8 声道的标准布局顺序（与 channelName / layoutName 对齐）。 */
    public static String[] layoutRoles(int total) {
        switch (total) {
            case 1: return new String[]{"M"};
            case 2: return new String[]{"L", "R"};
            case 3: return new String[]{"L", "R", "C"};
            case 4: return new String[]{"L", "R", "Ls", "Rs"};
            case 5: return new String[]{"L", "R", "C", "Ls", "Rs"};
            case 6: return new String[]{"L", "R", "C", "LFE", "Ls", "Rs"};
            case 7: return new String[]{"L", "R", "C", "LFE", "Ls", "Rs", "Cs"};
            case 8: return new String[]{"L", "R", "C", "LFE", "Ls", "Rs", "Lb", "Rb"};
            default: {
                int n = Math.max(0, total);
                String[] a = new String[n];
                for (int i = 0; i < n; i++) a[i] = "CH" + (i + 1);
                return a;
            }
        }
    }

    /**
     * 把单声道 / 立体声 / 多声道缓冲转换为 3~8 声道 WAV。
     * 规则：
     * - 源片段已有的声道角色（例如 6 声道里的 L/R/C/LFE/Ls/Rs）原样保留，方便 6.1→7.1 或 7.1→5.1；
     * - 缺少的角色由 L/R 上混生成：C=(L+R)/2，LFE=120Hz 低通，Ls/Rs/Lb/Rb/Cs 按左右比例生成；
     * - 输出 16bit WAV 登记到 SOURCES，PcmBuffer 共享原 L/R float 数组，峰值包络一次性算好。
     * 可在后台线程调用；导出、电平表、监听、分割派生缓冲均通过源 WAV 读取全部声道。
     */
    public static MultiChannelResult buildMultiChannelBuffer(File dir, PcmBuffer src, int targetCh) throws Exception {
        if (src == null) throw new Exception("没有音频缓冲");
        if (targetCh < 3 || targetCh > 8) throw new Exception("仅支持 3~8 声道（当前 " + targetCh + "）");
        float[] l = src.getLeft();
        float[] r = src.getRight();
        if (l == null || l.length == 0) throw new Exception("音频数据为空");
        if (r == null) r = l;
        int n = src.getFrames();
        if (n <= 0 || n > l.length) n = l.length;
        if (r.length < n) n = r.length;
        if (n <= 0) throw new Exception("音频为空");
        int rate = src.getSampleRate() > 0 ? src.getSampleRate() : 44100;
        int srcCh = channels(src);
        if (srcCh < 1) srcCh = 1;
        if (srcCh > MAX_CHANNELS) srcCh = MAX_CHANNELS;
        String[] srcRoles = layoutRoles(srcCh);
        String[] dstRoles = layoutRoles(targetCh);
        int[] roleMap = new int[targetCh];
        for (int c = 0; c < targetCh; c++) {
            roleMap[c] = -1;
            if (c == 0) { roleMap[c] = 0; continue; }
            if (c == 1) { roleMap[c] = srcCh > 1 ? 1 : 0; continue; }
            for (int sc = 0; sc < srcRoles.length; sc++) {
                if (dstRoles[c].equals(srcRoles[sc])) { roleMap[c] = sc; break; }
            }
        }
        if (dir != null && !dir.exists()) dir.mkdirs();
        File wav = new File(dir, "cyr_" + targetCh + "ch_" + System.nanoTime() + ".wav");
        long dataBytes = (long) n * targetCh * 2L;
        int blocks = (n + BLOCK - 1) / BLOCK;
        float[][] env = new float[targetCh][blocks];
        byte[] blockBuf = new byte[4096 * targetCh * 2];
        float lfeAlpha = (float) (1.0 - Math.exp(-2.0 * Math.PI * 120.0 / Math.max(8000, rate)));
        float lfeState = 0f;
        try (FileOutputStream fos = new FileOutputStream(wav);
             BufferedOutputStream out = new BufferedOutputStream(fos, 1 << 16)) {
            out.write(wavHeader(targetCh, dataBytes, rate));
            int base = 0;
            while (base < n) {
                int cnt = Math.min(4096, n - base);
                float[][] sb = readBlock(src, base, cnt, srcCh);
                int p = 0;
                for (int k = 0; k < cnt; k++) {
                    int fi = base + k;
                    int blk = fi / BLOCK;
                    float lv = sb.length > 0 && sb[0] != null ? sb[0][k] : 0f;
                    float rv = srcCh > 1 && sb.length > 1 && sb[1] != null ? sb[1][k] : lv;
                    float mid = (lv + rv) * 0.5f;
                    lfeState += lfeAlpha * (mid - lfeState);
                    for (int c = 0; c < targetCh; c++) {
                        int sc = roleMap[c];
                        float v;
                        if (sc >= 0 && sc < sb.length && sb[sc] != null) {
                            v = sb[sc][k];
                        } else if (c < 2) {
                            v = c == 0 ? lv : rv;
                        } else {
                            String role = dstRoles[c];
                            if ("C".equals(role)) v = mid;
                            else if ("LFE".equals(role)) v = lfeState;
                            else if ("Ls".equals(role)) v = lv * 0.6f + rv * 0.4f;
                            else if ("Rs".equals(role)) v = lv * 0.4f + rv * 0.6f;
                            else if ("Cs".equals(role)) v = mid * 0.8f;
                            else if ("Lb".equals(role)) v = lv * 0.35f + rv * 0.15f;
                            else if ("Rb".equals(role)) v = lv * 0.15f + rv * 0.35f;
                            else v = 0f;
                        }
                        float a = v < 0 ? -v : v;
                        if (a > env[c][blk]) env[c][blk] = a;
                        p = putPcm16(blockBuf, p, v);
                    }
                }
                out.write(blockBuf, 0, cnt * targetCh * 2);
                base += cnt;
            }
            out.flush();
        }
        Source s = new Source();
        s.file = wav;
        s.offset = 44;
        s.channels = targetCh;
        s.sampleRate = rate;
        s.frames = n;
        s.validFrames = n;
        s.env = env;
        s.cacheBlock = -1;
        PcmBuffer pcm = new PcmBuffer(rate, targetCh, l, r, n, (Triple) null);
        synchronized (SOURCES) {
            SOURCES.put(pcm, s);
        }
        MultiChannelResult res = new MultiChannelResult();
        res.pcm = pcm;
        res.wav = wav;
        res.frames = n;
        res.sampleRate = rate;
        res.channels = targetCh;
        return res;
    }

    /**
     * 在现有多声道缓冲末尾追加一个新声道（N → N+1，最多 16 声道）。
     * added 可以是任意 1~16 声道 PcmBuffer（例如工程里另一首歌、外部导入的古典乐），
     * 自动下混为单声道、按目标采样率线性重采样，并裁剪/补静音对齐到当前片段长度。
     * 原有声道数据（含 PcmBuffer 当前 L/R 编辑结果）完整保留，写为新的 (N+1) 声道 16bit WAV。
     */
    /**
     * 4.0.60：多声道片段新增的「全部声道降噪」生成器。
     * 与原来的立体声降噪同一算法（80Hz 高通 + -50dB 硬门限，逐声道独立状态），
     * 但流式逐块读写，不把 3~16 声道全部展开到内存；原立体声/FLAC 降噪路径完全不动。
     */
    public static MultiChannelResult denoiseMultiChannelBuffer(File dir, PcmBuffer src) throws Exception {
        return denoiseMultiChannelBuffer(dir, src, 80f, -50f);
    }

    public static MultiChannelResult denoiseMultiChannelBuffer(File dir, PcmBuffer src,
                                                              float highpassHz, float gateDb) throws Exception {
        if (src == null) throw new Exception("没有音频缓冲");
        int ch = channels(src);
        if (ch < 3 || ch > MAX_CHANNELS) throw new Exception("仅支持 3~16 声道（当前 " + ch + "）");
        float[] srcL = src.getLeft();
        float[] srcR = src.getRight();
        if (srcL == null || srcL.length == 0) throw new Exception("音频数据为空");
        if (srcR == null) srcR = srcL;
        int n = src.getFrames();
        if (n <= 0 || n > srcL.length) n = srcL.length;
        if (n > srcR.length) n = srcR.length;
        if (n <= 0) throw new Exception("音频为空");
        int rate = src.getSampleRate() > 0 ? src.getSampleRate() : 44100;

        Source s = source(src);
        File srcFile = s != null ? s.file : null;
        int srcFileCh = s != null && s.channels > 0 ? s.channels : ch;
        long srcOffset = s != null ? s.offset : 44L;
        if (srcFile == null || !srcFile.exists() || ch > srcFileCh) {
            throw new Exception("缺少多声道源 WAV，无法读取第 3 声道以后的数据");
        }
        if (dir != null && !dir.exists()) dir.mkdirs();
        File wav = new File(dir, "cyr_denoise_" + ch + "ch_" + System.nanoTime() + ".wav");
        long dataBytes = (long) n * ch * 2L;
        int blocks = (n + BLOCK - 1) / BLOCK;
        float[][] env = new float[ch][blocks];
        float[] newL = new float[n];
        float[] newR = new float[n];
        double hp = Math.max(20.0, highpassHz);
        double rc = 1.0 / (hp * 2.0 * Math.PI);
        double dt = 1.0 / Math.max(1, rate);
        double alpha = rc / (rc + dt);
        double gate = Math.pow(10.0, gateDb / 20.0);
        double[] prevIn = new double[ch];
        double[] prevOut = new double[ch];
        int bpfOut = ch * 2;
        int bpfSrc = srcFileCh * 2;
        byte[] outBuf = new byte[4096 * bpfOut];
        byte[] srcBuf = new byte[4096 * bpfSrc];
        final int sourceFrames = s != null && s.frames > 0 ? Math.min(n, s.frames) : n;
        try (RandomAccessFile raf = new RandomAccessFile(srcFile, "r");
             BufferedOutputStream out = new BufferedOutputStream(new FileOutputStream(wav), 1 << 16)) {
            out.write(wavHeader(ch, dataBytes, rate));
            raf.seek(srcOffset);
            int base = 0;
            while (base < n) {
                int cnt = Math.min(4096, n - base);
                int gotFrames = 0;
                int wantFrames = Math.max(0, Math.min(cnt, sourceFrames - base));
                if (wantFrames > 0) {
                    int need = wantFrames * bpfSrc;
                    int got = 0;
                    while (got < need) {
                        int r = raf.read(srcBuf, got, need - got);
                        if (r <= 0) break;
                        got += r;
                    }
                    gotFrames = got / bpfSrc;
                }
                if (gotFrames < cnt) java.util.Arrays.fill(srcBuf, gotFrames * bpfSrc, cnt * bpfSrc, (byte) 0);
                int p = 0;
                for (int k = 0; k < cnt; k++) {
                    int fi = base + k;
                    int blk = fi / BLOCK;
                    for (int c = 0; c < ch; c++) {
                        float x;
                        if (c == 0) {
                            x = srcL[fi];
                        } else if (c == 1) {
                            x = srcR[fi];
                        } else if (c < srcFileCh && k < gotFrames) {
                            int q = k * bpfSrc + c * 2;
                            short v = (short) ((srcBuf[q] & 0xff) | ((srcBuf[q + 1] & 0xff) << 8));
                            x = v / 32768f;
                        } else {
                            x = 0f;
                        }
                        // 与 DspKt.applyDenoise 同一公式：一阶高通 + 绝对门限，逐声道独立状态
                        double xd = x;
                        double y = alpha * (xd + prevOut[c] - prevIn[c]);
                        prevIn[c] = xd;
                        prevOut[c] = y;
                        float ov = Math.abs(y) < gate ? 0f : (float) y;
                        float a = ov < 0 ? -ov : ov;
                        if (a > env[c][blk]) env[c][blk] = a;
                        if (c == 0) newL[fi] = ov;
                        else if (c == 1) newR[fi] = ov;
                        p = putPcm16(outBuf, p, ov);
                    }
                }
                out.write(outBuf, 0, p);
                base += cnt;
            }
            out.flush();
        }
        Source ns = new Source();
        ns.file = wav;
        ns.offset = 44;
        ns.channels = ch;
        ns.sampleRate = rate;
        ns.frames = n;
        ns.validFrames = n;
        ns.env = env;
        ns.cacheBlock = -1;
        ns.left = newL;
        ns.right = newR;
        PcmBuffer pcm = new PcmBuffer(rate, ch, newL, newR, n, (Triple) null);
        synchronized (SOURCES) {
            SOURCES.put(pcm, ns);
        }
        MultiChannelResult res = new MultiChannelResult();
        res.pcm = pcm;
        res.wav = wav;
        res.frames = n;
        res.sampleRate = rate;
        res.channels = ch;
        return res;
    }

    public static MultiChannelResult appendAudioChannel(File dir, PcmBuffer src, PcmBuffer added) throws Exception {
        if (src == null) throw new Exception("当前片段没有音频数据");
        if (added == null) throw new Exception("找不到要添加的音频");
        int srcCh = channels(src);
        if (srcCh < 1) throw new Exception("当前片段声道数无效");
        if (srcCh >= MAX_CHANNELS) throw new Exception("已达 " + MAX_CHANNELS + " 声道上限，无法继续添加");
        float[] sl = src.getLeft();
        float[] sr = src.getRight() != null ? src.getRight() : sl;
        if (sl == null || sl.length == 0) throw new Exception("当前片段音频为空");
        int frames = src.getFrames();
        if (frames <= 0 || frames > sl.length) frames = Math.min(sl.length, sr.length);
        if (frames <= 0) throw new Exception("当前片段音频为空");
        int rate = src.getSampleRate() > 0 ? src.getSampleRate() : 44100;
        float[] al = added.getLeft();
        float[] ar = added.getRight() != null ? added.getRight() : al;
        if (al == null || al.length == 0) throw new Exception("要添加的音频为空");
        int addFrames = added.getFrames();
        if (addFrames <= 0 || addFrames > al.length) addFrames = Math.min(al.length, ar != null ? ar.length : al.length);
        if (ar == null || ar.length < addFrames) ar = al;
        int addRate = added.getSampleRate() > 0 ? added.getSampleRate() : rate;
        double step = addRate / (double) Math.max(1, rate);
        final float[] addL = al, addR = ar;
        final int addTotal = addFrames;
        int targetCh = srcCh + 1;
        if (dir != null && !dir.exists()) dir.mkdirs();
        File wav = new File(dir, "cyr_" + targetCh + "ch_add_" + System.nanoTime() + ".wav");
        long dataBytes = (long) frames * targetCh * 2L;
        int blocks = (frames + BLOCK - 1) / BLOCK;
        float[][] env = new float[targetCh][blocks];
        byte[] blockBuf = new byte[4096 * targetCh * 2];
        try (FileOutputStream fos = new FileOutputStream(wav);
             BufferedOutputStream out = new BufferedOutputStream(fos, 1 << 16)) {
            out.write(wavHeader(targetCh, dataBytes, rate));
            int base = 0;
            while (base < frames) {
                int cnt = Math.min(4096, frames - base);
                float[][] sb = readBlock(src, base, cnt, srcCh);
                int p = 0;
                for (int k = 0; k < cnt; k++) {
                    int fi = base + k;
                    int blk = fi / BLOCK;
                    for (int c = 0; c < srcCh; c++) {
                        float v = (c < sb.length && sb[c] != null && k < sb[c].length) ? sb[c][k] : 0f;
                        float av = v < 0 ? -v : v;
                        if (av > env[c][blk]) env[c][blk] = av;
                        p = putPcm16(blockBuf, p, v);
                    }
                    // 添加的音频按需逐帧读取 + 线性重采样/下混，不为整首音频额外分配 float[frames]（降低 OOM 风险）
                    float vAdd = 0f;
                    double apos = fi * step;
                    int aj = (int) apos;
                    if (aj >= 0 && aj < addTotal) {
                        float a0 = 0.5f * (addL[aj] + addR[aj]);
                        if (aj + 1 < addTotal) {
                            float af = (float) (apos - aj);
                            float a1 = 0.5f * (addL[aj + 1] + addR[aj + 1]);
                            vAdd = a0 + (a1 - a0) * af;
                        } else {
                            vAdd = a0;
                        }
                    }
                    float av = vAdd < 0 ? -vAdd : vAdd;
                    if (av > env[srcCh][blk]) env[srcCh][blk] = av;
                    p = putPcm16(blockBuf, p, vAdd);
                }
                out.write(blockBuf, 0, cnt * targetCh * 2);
                base += cnt;
            }
            out.flush();
        }
        Source s = new Source();
        s.file = wav;
        s.offset = 44;
        s.channels = targetCh;
        s.sampleRate = rate;
        s.frames = frames;
        s.validFrames = frames;
        s.env = env;
        s.cacheBlock = -1;
        PcmBuffer pcm = new PcmBuffer(rate, targetCh, sl, sr, frames, (Triple) null);
        synchronized (SOURCES) {
            SOURCES.put(pcm, s);
        }
        MultiChannelResult res = new MultiChannelResult();
        res.pcm = pcm;
        res.wav = wav;
        res.frames = frames;
        res.sampleRate = rate;
        res.channels = targetCh;
        return res;
    }

    private static int putPcm16(byte[] b, int p, float v) {
        if (v > 0.9999f) v = 0.9999f;
        if (v < -1f) v = -1f;
        int x = Math.round(v * 32767f);
        if (x > 32767) x = 32767;
        if (x < -32768) x = -32768;
        b[p] = (byte) (x & 0xff);
        b[p + 1] = (byte) ((x >> 8) & 0xff);
        return p + 2;
    }

    public static int channels(PcmBuffer pcm) {
        if (pcm == null) return 0;
        try {
            Source s = source(pcm);
            if (s != null && s.channels > 0) return s.channels;
            int c = pcm.getChannels();
            return c > 0 ? c : 2;
        } catch (Throwable ignored) {
            return 2;
        }
    }

    // ------------------------------------------------------ 多声道编辑数据

    /**
     * AudioBufferStore.put 钩子：Project 的 splitClipAt / deleteRange / copyRange 会用
     * 新的立体声 PcmBuffer 复制左右声道，导致第 3 声道以后丢失。这里根据子缓冲 id
     * 前缀（parent_L / parent_R / parent_kl / parent_kr / parent_cp）找到父缓冲的
     * 多声道 WAV，把 Source 平移到对应样本区间，继续保留全部声道。
     */
    public static void onBufferPut(String id, PcmBuffer pcm) {
        if (id == null || pcm == null) return;
        try {
            int ownCh = pcm.getChannels();
            if (ownCh > 2) MCH_IDS.add(id);
            synchronized (SOURCES) {
                if (SOURCES.get(pcm) != null) return;
            }
            String best = null;
            PcmBuffer parentPcm = null;
            Source parentSrc = null;
            for (String pid : MCH_IDS) {
                if (pid.equals(id)) continue;
                if (id.length() <= pid.length() + 1) continue;
                if (!id.startsWith(pid) || id.charAt(pid.length()) != '_') continue;
                if (best != null && pid.length() <= best.length()) continue;
                PcmBuffer pp = null;
                try {
                    pp = AudioBufferStore.INSTANCE.get(pid);
                } catch (Throwable ignored) {
                }
                if (pp == null) continue;
                Source ps = source(pp);
                if (ps == null || ps.file == null || ps.channels <= 2) continue;
                best = pid;
                parentPcm = pp;
                parentSrc = ps;
            }
            if (parentSrc == null || parentPcm == null) return;
            int newLen = pcm.getFrames();
            if (newLen <= 0) return;
            int offset = -1;
            if (id.startsWith(best + "_L") || id.startsWith(best + "_kl")) {
                offset = 0;
            } else if (id.startsWith(best + "_R") || id.startsWith(best + "_kr")) {
                int plen = clipLengthForBuffer(best);
                if (plen > 0) {
                    int cand = plen - newLen;
                    if (cand >= 0 && cand + newLen <= parentPcm.getFrames()
                            && sliceMatches(parentPcm, pcm, cand)) {
                        offset = cand;
                    }
                }
            }
            if (offset < 0) offset = findSliceOffset(parentPcm, pcm);
            if (offset < 0) return;
            int maxFrames = Math.max(0, parentSrc.frames - offset);
            int frames = Math.min(newLen, maxFrames);
            if (frames <= 0) return;
            Source ns = new Source();
            ns.file = parentSrc.file;
            ns.offset = parentSrc.offset + (long) offset * parentSrc.channels * 2L;
            ns.channels = parentSrc.channels;
            ns.sampleRate = parentSrc.sampleRate;
            ns.frames = frames;
            ns.validFrames = frames;
            // 派生缓冲复用父缓冲的峰值包络（按块偏移近似切片），避免电平表在 UI 线程反复读磁盘。
            if (parentSrc.env != null && parentSrc.env.length >= ns.channels) {
                int blocks = (frames + BLOCK - 1) / BLOCK;
                int pb = offset / BLOCK;
                float[][] sliced = new float[ns.channels][blocks];
                for (int c = 0; c < ns.channels; c++) {
                    float[] pe = parentSrc.env[c];
                    if (pe == null) continue;
                    for (int b = 0; b < blocks; b++) {
                        int idx = pb + b;
                        sliced[c][b] = idx >= 0 && idx < pe.length ? pe[idx] : 0f;
                    }
                }
                ns.env = sliced;
            } else {
                ns.env = null;
            }
            ns.cacheBlock = -1;
            synchronized (SOURCES) {
                SOURCES.put(pcm, ns);
            }
            MCH_IDS.add(id);
            synchronized (EDIT_LOCK) {
                ChannelEdit pe = CHANNEL_EDITS.get(best);
                if (pe != null) CHANNEL_EDITS.put(id, pe.copy());
            }
            Log.i(TAG, "derived multichannel buffer " + id + " from " + best + " offset=" + offset
                    + " frames=" + frames + " ch=" + ns.channels);
        } catch (Throwable ignored) {
        }
    }

    private static boolean sliceMatches(PcmBuffer parent, PcmBuffer sub, int offset) {
        try {
            float[] pl = parent.getLeft();
            float[] pr = parent.getRight();
            float[] sl = sub.getLeft();
            float[] sr = sub.getRight();
            int n = sl.length;
            if (pl == null || offset < 0 || offset + n > pl.length) return false;
            int m = sr == null ? n : Math.min(n, sr.length);
            for (int i = 0; i < n; i++) {
                if (pl[offset + i] != sl[i]) return false;
                if (pr != null && offset + i < pr.length && i < m && pr[offset + i] != sr[i]) return false;
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static int findSliceOffset(PcmBuffer parent, PcmBuffer sub) {
        try {
            float[] pl = parent.getLeft();
            float[] pr = parent.getRight();
            float[] sl = sub.getLeft();
            float[] sr = sub.getRight();
            if (pl == null || sl == null) return -1;
            int n = sl.length;
            if (n == 0) return 0;
            int limit = pl.length - n;
            if (limit < 0) return -1;
            int pivot = -1;
            for (int i = 0; i < n; i++) {
                if (sl[i] != 0f || (sr != null && i < sr.length && sr[i] != 0f)) {
                    pivot = i;
                    break;
                }
            }
            if (pivot < 0) {
                int run = 0;
                for (int i = 0; i < pl.length; i++) {
                    boolean z = pl[i] == 0f && (pr == null || i >= pr.length || pr[i] == 0f);
                    if (z) {
                        run++;
                        if (run >= n) return i - n + 1;
                    } else run = 0;
                }
                return -1;
            }
            float lv = sl[pivot];
            float rv = (sr != null && pivot < sr.length) ? sr[pivot] : 0f;
            for (int i = 0; i <= limit; i++) {
                if (pl[i + pivot] != lv) continue;
                if (sr != null && pr != null && i + pivot < pr.length && pr[i + pivot] != rv) continue;
                if (sliceMatches(parent, sub, i)) return i;
            }
        } catch (Throwable ignored) {
        }
        return -1;
    }

    private static int clipLengthForBuffer(String bufId) {
        try {
            Object project = project();
            if (project == null) return -1;
            List<?> tracks = tracks(project);
            int found = -1;
            for (Object tr : tracks) {
                for (Object cl : clips(tr)) {
                    Object bid = call(cl, "getBufferId");
                    if (bufId.equals(bid)) {
                        int len = integer(cl, "getLength");
                        if (found >= 0 && found != len) return -1;
                        found = len;
                    }
                }
            }
            return found;
        } catch (Throwable ignored) {
            return -1;
        }
    }

    /** 给多声道编辑 / 创建三声道面板用：工程里所有带有 PCM 的片段。 */
    public static List<Object> editableClips() {
        List<Object> out = new ArrayList<>();
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null) return out;
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr == null) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (int ci = 0; ci < cls.size(); ci++) {
                    Clip cl = cls.get(ci);
                    if (cl != null && directClipPcm(cl) != null) out.add(cl);
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    /** 给多声道编辑面板用：工程里所有 >2 声道的片段（直接访问模型，避免 UI 线程反射扫描）。 */
    public static List<Object> multiChannelClips() {
        List<Object> out = new ArrayList<>();
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null) return out;
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr == null) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (int ci = 0; ci < cls.size(); ci++) {
                    Clip cl = cls.get(ci);
                    if (cl == null) continue;
                    PcmBuffer pcm = directClipPcm(cl);
                    if (channels(pcm) > 2) out.add(cl);
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    /** 全景声「切换音源轨道」用：工程里所有单声道/双声道片段（当前可改写的双声道轨道）。 */
    public static List<Object> stereoClips() {
        List<Object> out = new ArrayList<>();
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null) return out;
            for (Track tr : ts) {
                if (tr == null) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (Clip cl : cls) {
                    if (cl == null) continue;
                    PcmBuffer pcm = directClipPcm(cl);
                    int ch = channels(pcm);
                    if (ch >= 1 && ch <= 2) out.add(cl);
                }
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    /** 返回片段所属音轨名（带序号），用于全景声音源/输出提示。 */
    public static String trackNameOfClip(Object clip) {
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null || clip == null) return "";
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr == null) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (Clip cl : cls) {
                    if (cl == clip) {
                        String n = tr.getName();
                        if (n == null || n.trim().isEmpty()) n = "音轨 " + (ti + 1);
                        return n;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return "";
    }

    public static Object selectedClip(Object editorState) {
        if (editorState == null) return null;
        try {
            Object id = call(editorState, "getSelectedClipId");
            if (!(id instanceof String) || ((String) id).length() == 0) return null;
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null) return null;
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr == null) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (int ci = 0; ci < cls.size(); ci++) {
                    Clip cl = cls.get(ci);
                    if (cl != null && id.equals(cl.getId())) return cl;
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    public static String clipIdOf(Object clip) {
        try { Object v = call(clip, "getId"); return v instanceof String ? (String) v : null; } catch (Throwable ignored) { return null; }
    }

    public static String clipNameOf(Object clip) {
        try { Object v = call(clip, "getName"); return v instanceof String ? (String) v : "音频"; } catch (Throwable ignored) { return "音频"; }
    }

    public static String clipBufferIdOf(Object clip) {
        try { Object v = call(clip, "getBufferId"); return v instanceof String ? (String) v : null; } catch (Throwable ignored) { return null; }
    }

    public static int clipChannelsOf(Object clip) {
        try {
            if (!(clip instanceof Clip)) return 0;
            return channels(directClipPcm((Clip) clip));
        } catch (Throwable ignored) { return 0; }
    }

    public static PcmBuffer clipPcmOf(Object clip) {
        return clip instanceof Clip ? directClipPcm((Clip) clip) : null;
    }

    public static float[] channelGainsDb(String bufferId, int n) {
        float[] out = new float[Math.max(0, n)];
        synchronized (EDIT_LOCK) {
            ChannelEdit e = bufferId == null ? null : CHANNEL_EDITS.get(bufferId);
            if (e != null) {
                for (int c = 0; c < out.length && c < MAX_CHANNELS; c++) out[c] = e.gainDb[c];
            }
        }
        return out;
    }

    public static boolean[] channelMutes(String bufferId, int n) {
        boolean[] out = new boolean[Math.max(0, n)];
        synchronized (EDIT_LOCK) {
            ChannelEdit e = bufferId == null ? null : CHANNEL_EDITS.get(bufferId);
            if (e != null) {
                for (int c = 0; c < out.length && c < MAX_CHANNELS; c++) out[c] = e.mute[c];
            }
        }
        return out;
    }

    public static boolean[] channelSolos(String bufferId, int n) {
        boolean[] out = new boolean[Math.max(0, n)];
        synchronized (EDIT_LOCK) {
            ChannelEdit e = bufferId == null ? null : CHANNEL_EDITS.get(bufferId);
            if (e != null) {
                for (int c = 0; c < out.length && c < MAX_CHANNELS; c++) out[c] = e.solo[c];
            }
        }
        return out;
    }

    public static float[] channelGainsLinear(String bufferId, int n) {
        float[] out = new float[Math.max(0, n)];
        synchronized (EDIT_LOCK) {
            ChannelEdit e = bufferId == null ? null : CHANNEL_EDITS.get(bufferId);
            boolean anySolo = false;
            if (e != null) {
                for (int c = 0; c < out.length && c < MAX_CHANNELS; c++) {
                    if (e.solo[c]) { anySolo = true; break; }
                }
            }
            for (int c = 0; c < out.length; c++) {
                if (e != null && c < MAX_CHANNELS) {
                    boolean off = e.mute[c] || (anySolo && !e.solo[c]);
                    out[c] = off ? 0f : dbToLinear(e.gainDb[c]);
                } else if (anySolo) {
                    out[c] = 0f;
                } else {
                    out[c] = 1f;
                }
            }
        }
        return out;
    }

    public static void setChannelSolo(String bufferId, int index, boolean solo) {
        if (bufferId == null || index < 0 || index >= MAX_CHANNELS) return;
        synchronized (EDIT_LOCK) {
            ChannelEdit e = CHANNEL_EDITS.get(bufferId);
            if (e == null) {
                e = new ChannelEdit();
                CHANNEL_EDITS.put(bufferId, e);
            }
            e.solo[index] = solo;
        }
    }

    public static void setChannelGainDb(String bufferId, int index, float db) {
        if (bufferId == null || index < 0 || index >= MAX_CHANNELS) return;
        if (db < -24f) db = -24f;
        if (db > 24f) db = 24f;
        synchronized (EDIT_LOCK) {
            ChannelEdit e = CHANNEL_EDITS.get(bufferId);
            if (e == null) {
                e = new ChannelEdit();
                CHANNEL_EDITS.put(bufferId, e);
            }
            e.gainDb[index] = db;
        }
    }

    public static void setChannelMute(String bufferId, int index, boolean mute) {
        if (bufferId == null || index < 0 || index >= MAX_CHANNELS) return;
        synchronized (EDIT_LOCK) {
            ChannelEdit e = CHANNEL_EDITS.get(bufferId);
            if (e == null) {
                e = new ChannelEdit();
                CHANNEL_EDITS.put(bufferId, e);
            }
            e.mute[index] = mute;
            if (!mute && e.gainDb[index] == 0f && e.mute[index]) {
                // no-op
            }
        }
    }

    public static void setChannelLabel(String bufferId, int index, String label) {
        if (bufferId == null || index < 0 || index >= MAX_CHANNELS || label == null) return;
        String clean = label.trim();
        if (clean.isEmpty()) return;
        if (clean.length() > 8) clean = clean.substring(0, 8);
        synchronized (EDIT_LOCK) {
            String[] arr = CHANNEL_LABELS.get(bufferId);
            if (arr == null) {
                arr = new String[MAX_CHANNELS];
                CHANNEL_LABELS.put(bufferId, arr);
            }
            arr[index] = clean;
        }
    }

    public static String channelNameFor(String bufferId, int index, int total) {
        if (bufferId != null) {
            synchronized (EDIT_LOCK) {
                String[] arr = CHANNEL_LABELS.get(bufferId);
                if (arr != null && index >= 0 && index < arr.length && arr[index] != null && !arr[index].isEmpty()) {
                    return arr[index];
                }
            }
        }
        return channelName(index, total);
    }

    public static void copyChannelEdits(String oldId, String newId) {
        if (oldId == null || newId == null || oldId.equals(newId)) return;
        synchronized (EDIT_LOCK) {
            ChannelEdit old = CHANNEL_EDITS.get(oldId);
            if (old != null) {
                ChannelEdit e = new ChannelEdit();
                System.arraycopy(old.gainDb, 0, e.gainDb, 0, MAX_CHANNELS);
                System.arraycopy(old.mute, 0, e.mute, 0, MAX_CHANNELS);
                System.arraycopy(old.solo, 0, e.solo, 0, MAX_CHANNELS);
                CHANNEL_EDITS.put(newId, e);
            }
            String[] oldLabels = CHANNEL_LABELS.get(oldId);
            if (oldLabels != null) {
                String[] copy = new String[MAX_CHANNELS];
                System.arraycopy(oldLabels, 0, copy, 0, MAX_CHANNELS);
                CHANNEL_LABELS.put(newId, copy);
            }
        }
    }

    /** 当前工程最多声道的片段对应的逐声道显示名（含用户添加歌曲时设置的自定义声道名）。 */
    public static String[] projectChannelNames() {
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null) return new String[0];
            int max = 0;
            Clip best = null;
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr == null) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (int ci = 0; ci < cls.size(); ci++) {
                    Clip cl = cls.get(ci);
                    if (cl == null) continue;
                    int c = channels(directClipPcm(cl));
                    if (c > max) { max = c; best = cl; }
                }
            }
            if (max <= 2 || best == null) return new String[0];
            String[] out = new String[max];
            String bid = clipBufferIdOf(best);
            for (int i = 0; i < max; i++) out[i] = channelNameFor(bid, i, max);
            return out;
        } catch (Throwable ignored) {
            return new String[0];
        }
    }

    public static void resetChannelEdits(String bufferId) {
        if (bufferId == null) return;
        synchronized (EDIT_LOCK) {
            CHANNEL_EDITS.remove(bufferId);
        }
    }

    public static Map<String, float[]> snapshotChannelEdits() {
        Map<String, float[]> out = new HashMap<>();
        synchronized (EDIT_LOCK) {
            for (Map.Entry<String, ChannelEdit> e : CHANNEL_EDITS.entrySet()) {
                out.put(e.getKey(), e.getValue().toArray());
            }
        }
        return out;
    }

    public static void restoreChannelEdits(Object snap) {
        synchronized (EDIT_LOCK) {
            CHANNEL_EDITS.clear();
            if (!(snap instanceof Map)) return;
            try {
                for (Map.Entry<?, ?> en : ((Map<?, ?>) snap).entrySet()) {
                    if (!(en.getKey() instanceof String) || !(en.getValue() instanceof float[])) continue;
                    ChannelEdit e = new ChannelEdit();
                    e.fromArray((float[]) en.getValue());
                    CHANNEL_EDITS.put((String) en.getKey(), e);
                }
            } catch (Throwable ignored) {
            }
        }
    }

    private static float dbToLinear(float db) {
        if (db == 0f) return 1f;
        return (float) Math.pow(10.0, db / 20.0);
    }

    private static float linearGainFor(String bufferId, int ch) {
        if (bufferId == null || ch < 0 || ch >= MAX_CHANNELS) return 1f;
        synchronized (EDIT_LOCK) {
            ChannelEdit e = CHANNEL_EDITS.get(bufferId);
            if (e == null) return 1f;
            if (e.mute[ch]) return 0f;
            return dbToLinear(e.gainDb[ch]);
        }
    }

    // ------------------------------------------------------ 多声道监听

    public static int monitorChannelFor(String bufferId) {
        synchronized (MON_LOCK) {
            if (monPcm == null || monCh < 0) return -1;
            if (bufferId == null || !bufferId.equals(monBufferId)) return -1;
            return monCh;
        }
    }

    /** 用立体声播放通道试听指定声道；ch < 0 或 bufferId 为空则恢复原始 L/R。 */
    public static void setMonitorChannel(String bufferId, int ch) {
        synchronized (MON_LOCK) {
            PcmBuffer pcm = null;
            try {
                pcm = bufferId == null ? null : AudioBufferStore.INSTANCE.get(bufferId);
            } catch (Throwable ignored) {
            }
            if (pcm == null || ch < 0) {
                stopMonitorLocked();
                return;
            }
            if (pcm == monPcm && ch == monCh) return;
            stopMonitorLocked();
            int n = channels(pcm);
            if (ch >= n) return;
            Source s = source(pcm);
            float[] origL = null;
            float[] origR = null;
            try {
                origL = pcm.getLeft();
                origR = pcm.getRight();
            } catch (Throwable ignored) {
            }
            if (origL == null) return;
            float[] raw;
            if (ch == 0) {
                raw = origL;
            } else if (ch == 1) {
                raw = origR != null ? origR : origL;
            } else {
                raw = loadChannel(s, ch);
            }
            if (raw == null) return;
            float g = linearGainFor(bufferId, ch);
            float[] scaled = new float[raw.length];
            if (g == 1f) {
                System.arraycopy(raw, 0, scaled, 0, raw.length);
            } else {
                for (int i = 0; i < raw.length; i++) scaled[i] = raw[i] * g;
            }
            try {
                pcm.setLeft(scaled);
                pcm.setRight(scaled);
            } catch (Throwable ignored) {
                return;
            }
            monPcm = pcm;
            monBufferId = bufferId;
            monOrigL = origL;
            monOrigR = origR;
            monRaw = raw;
            monScaled = scaled;
            monCh = ch;
        }
    }

    public static void refreshMonitorGain(String bufferId, int ch) {
        synchronized (MON_LOCK) {
            if (monPcm == null || monRaw == null || monScaled == null) return;
            if (ch != monCh || bufferId == null || !bufferId.equals(monBufferId)) return;
            float g = linearGainFor(bufferId, ch);
            for (int i = 0; i < monRaw.length && i < monScaled.length; i++) {
                monScaled[i] = monRaw[i] * g;
            }
        }
    }

    public static void stopMonitor() {
        synchronized (MON_LOCK) {
            stopMonitorLocked();
        }
    }

    private static void stopMonitorLocked() {
        if (monPcm != null) {
            try {
                if (monOrigL != null) monPcm.setLeft(monOrigL);
                if (monOrigR != null) monPcm.setRight(monOrigR);
            } catch (Throwable ignored) {
            }
        }
        monPcm = null;
        monBufferId = null;
        monOrigL = null;
        monOrigR = null;
        monRaw = null;
        monScaled = null;
        monCh = -1;
    }

    private static float[] loadChannel(Source s, int ch) {
        if (s == null || s.file == null || ch < 0 || ch >= s.channels || s.frames <= 0) return null;
        float[] out = new float[s.frames];
        int bpf = s.channels * 2;
        try (RandomAccessFile raf = new RandomAccessFile(s.file, "r")) {
            raf.seek(s.offset);
            byte[] buf = new byte[Math.min(BLOCK, s.frames) * bpf];
            int done = 0;
            while (done < s.frames) {
                int want = Math.min(BLOCK, s.frames - done);
                int need = want * bpf;
                int got = 0;
                while (got < need) {
                    int k = raf.read(buf, got, need - got);
                    if (k <= 0) break;
                    got += k;
                }
                if (got < bpf) break;
                int frames = got / bpf;
                for (int i = 0; i < frames; i++) {
                    int p = i * bpf + ch * 2;
                    short v = (short) ((buf[p] & 0xff) | ((buf[p + 1] & 0xff) << 8));
                    out[done + i] = v / 32768f;
                }
                done += frames;
            }
        } catch (Throwable ignored) {
            return null;
        }
        return out;
    }

    /** 单轨/单 clip 的逐声道电平（线性 0..1），供多声道电平表使用。 */
    public static float[] levels(PcmBuffer pcm, int frame) {
        Source s = source(pcm);
        int ch = channels(pcm);
        if (s == null) {
            float[] out = new float[Math.max(1, ch)];
            float[] l = pcm == null ? null : pcm.getLeft();
            float[] r = pcm == null ? null : pcm.getRight();
            // 与单轨包络一致：取当前 BLOCK 窗口内峰值，避免逐采样抖动
            int b = Math.max(0, frame / BLOCK);
            out[0] = livePeak(l, b * BLOCK, (b + 1) * BLOCK);
            if (out.length > 1) out[1] = r == null ? out[0] : livePeak(r, b * BLOCK, (b + 1) * BLOCK);
            return out;
        }
        float[] out = new float[Math.max(1, s.channels)];
        if (s.env == null || s.env.length < s.channels || s.env[0] == null || s.env[0].length == 0) {
            // 无包络缓存时仍回退文件块读取；L/R 稍后用内存数组覆盖
            float[] fv = levelsFromFile(s, frame);
            for (int c = 0; c < out.length && c < fv.length; c++) out[c] = fv[c];
        } else {
            int b = clamp(frame / BLOCK, 0, s.env[0].length - 1);
            for (int c = 0; c < s.channels; c++) out[c] = s.env[c][b];
        }
        // FLAC/CYL 多声道导入后，L/R 可能被淡入淡出、增益、分割、降噪等内存编辑修改；
        // 第 1/2 声道改为从 PcmBuffer 的实时 float 数组取峰值，第 3 声道起继续使用源 WAV 包络。
        float[] pl = pcm == null ? null : pcm.getLeft();
        float[] pr = pcm == null ? null : pcm.getRight();
        int b = Math.max(0, frame / BLOCK);
        if (pl != null && pl.length > 0) {
            out[0] = livePeak(pl, b * BLOCK, (b + 1) * BLOCK);
            if (out.length > 1) out[1] = pr == null ? out[0] : livePeak(pr, b * BLOCK, (b + 1) * BLOCK);
        }
        return out;
    }

    private static float livePeak(float[] a, int from, int to) {
        if (a == null || a.length == 0) return 0f;
        if (from < 0) from = 0;
        if (from >= a.length) return 0f;
        if (to > a.length) to = a.length;
        float peak = 0f;
        for (int i = from; i < to; i++) {
            float v = a[i];
            if (v < 0f) v = -v;
            if (v > peak) peak = v;
        }
        return peak;
    }

    private static float[] levelsFromFile(Source s, int frame) {
        float[] out = new float[Math.max(1, s.channels)];
        if (s == null || s.file == null || frame < 0 || frame >= s.frames) return out;
        int b = frame / BLOCK;
        synchronized (s) {
            if (s.cacheBlock != b || s.cacheLevels == null || s.cacheLevels.length != s.channels) {
                int start = b * BLOCK;
                int n = Math.min(BLOCK, s.frames - start);
                if (n <= 0) return out;
                int bpf = s.channels * 2;
                byte[] buf = new byte[n * bpf];
                try (RandomAccessFile raf = new RandomAccessFile(s.file, "r")) {
                    raf.seek(s.offset + (long) start * bpf);
                    int got = 0;
                    while (got < buf.length) {
                        int k = raf.read(buf, got, buf.length - got);
                        if (k <= 0) break;
                        got += k;
                    }
                    int frames = got / bpf;
                    if (frames <= 0) return out;
                    float[] lv = new float[s.channels];
                    for (int i = 0; i < frames; i++) {
                        int base = i * bpf;
                        for (int c = 0; c < s.channels; c++) {
                            int p = base + c * 2;
                            short v = (short) ((buf[p] & 0xff) | ((buf[p + 1] & 0xff) << 8));
                            float a = Math.abs(v / 32768f);
                            if (a > lv[c]) lv[c] = a;
                        }
                    }
                    s.cacheLevels = lv;
                    s.cacheBlock = b;
                } catch (Throwable ignored) {
                    return out;
                }
            }
            if (s.cacheLevels != null) System.arraycopy(s.cacheLevels, 0, out, 0, Math.min(out.length, s.cacheLevels.length));
        }
        return out;
    }

    /** 当前工程最大声道数；没有多声道工程时返回 0。直接访问模型，供 UI 热路径调用。 */
    public static int projectChannels() {
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null) return 0;
            int max = 0;
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr == null) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (int ci = 0; ci < cls.size(); ci++) {
                    Clip cl = cls.get(ci);
                    if (cl == null) continue;
                    PcmBuffer pcm = directClipPcm(cl);
                    int c = channels(pcm);
                    if (c > max) max = c;
                }
            }
            return max;
        } catch (Throwable ignored) {
            return 0;
        }
    }

    /** 当前播放头处，各轨叠加后的逐声道电平（直接访问模型，避免每帧反射）。 */
    public static float[] projectLevels(int frame) {
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null) return new float[0];
            int max = 0;
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr == null) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (int ci = 0; ci < cls.size(); ci++) {
                    Clip cl = cls.get(ci);
                    if (cl != null) max = Math.max(max, channels(directClipPcm(cl)));
                }
            }
            if (max <= 2) return new float[0];
            float[] sum = new float[max];
            boolean solo = false;
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr != null && tr.getSolo()) { solo = true; break; }
            }
            for (int ti = 0; ti < ts.size(); ti++) {
                Track tr = ts.get(ti);
                if (tr == null || tr.getMute()) continue;
                if (solo && !tr.getSolo()) continue;
                float tv = tr.getVolume();
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (int ci = 0; ci < cls.size(); ci++) {
                    Clip cl = cls.get(ci);
                    if (cl == null) continue;
                    int start = cl.getTimelineStart();
                    int len = cl.getLength();
                    if (len <= 0 || frame < start || frame >= start + len) continue;
                    PcmBuffer pcm = directClipPcm(cl);
                    if (pcm == null) continue;
                    float[] lv = levels(pcm, frame - start);
                    float gain = tv * cl.getGain();
                    String bid = cl.getBufferId();
                    float[] cg = channelGainsLinear(bid, max);
                    for (int c = 0; c < max && c < lv.length; c++) {
                        float mult = c < cg.length ? cg[c] : 1f;
                        if (mult != 0f) sum[c] += lv[c] * Math.abs(gain) * mult;
                    }
                }
            }
            return sum;
        } catch (Throwable ignored) {
            return new float[0];
        }
    }

    public static String channelName(int index, int total) {
        if (index < 0) return "CH";
        String[] roles = layoutRoles(total);
        if (index < roles.length) return roles[index];
        if (total <= 2) {
            if (index == 0) return "L";
            if (index == 1) return "R";
        }
        return "CH" + (index + 1);
    }

    /**
     * 多轨工程导出：工程里只要存在 >2 声道的 clip 就接管，保留 N 声道。
     * 返回 true 表示已经处理；false 交回原来的立体声导出路径。
     */
    public static boolean exportProject(Object editorState, Uri destination, String format) {
        if (destination == null || format == null) return false;
        final String f = format.toLowerCase(Locale.US);
        if (f.equals("cyl") || f.equals("cyr")) return false;
        final Context ctx = AppCtxProvider.app();
        if (ctx == null) return false;
        try {
            final Object project = project();
            if (project == null) return false;
            final int ch = projectChannels();
            if (ch <= 2) return false;
            android.widget.Toast.makeText(ctx, "多声道导出：正在混音 " + ch + " 声道…", android.widget.Toast.LENGTH_SHORT).show();
            new Thread(new Runnable() {
                @Override
                public void run() {
                    runExport(ctx, project, destination, f, ch);
                }
            }, "cyr-mch-export").start();
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "exportProject start failed", t);
            return false;
        }
    }

    private static void runExport(Context ctx, Object project, Uri destination, String f, int ch) {
        File wav = null;
        File encoded = null;
        String msg = "多声道导出失败";
        try {
            wav = new File(ctx.getCacheDir(), "cyr_mch_" + System.nanoTime() + ".wav");
            if (!writeMixWav(project, wav, ch)) throw new Exception("无法生成 WAV");
            File deliver;
            if (f.equals("wav")) {
                deliver = wav;
            } else if (f.equals("flac") || f.equals("m4a")) {
                encoded = new File(ctx.getCacheDir(), "cyr_mch_" + System.nanoTime() + "." + f);
                String[] args = f.equals("flac")
                        ? new String[]{"-y", "-v", "error", "-i", wav.getAbsolutePath(), "-c:a", "flac", encoded.getAbsolutePath()}
                        : new String[]{"-y", "-v", "error", "-i", wav.getAbsolutePath(), "-c:a", "aac", "-b:a", "320k", encoded.getAbsolutePath()};
                FFmpegSession session = FFmpegKit.executeWithArguments(args);
                if (session == null || !ReturnCode.isSuccess(session.getReturnCode())) {
                    throw new Exception("FFmpeg 编码错误");
                }
                deliver = encoded;
            } else {
                throw new Exception("不支持 " + f);
            }
            copyTo(ctx, destination, deliver);
            msg = "多声道导出完成 · " + ch + " 声道";
            Log.i(TAG, "exported " + ch + "ch -> " + destination);
        } catch (Throwable t) {
            Log.w(TAG, "runExport failed", t);
            msg = "多声道导出失败：" + (t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage());
        } finally {
            safeDelete(encoded);
            if (wav != null && !"wav".equals(f)) safeDelete(wav);
        }
        android.widget.Toast.makeText(ctx, msg, android.widget.Toast.LENGTH_SHORT).show();
    }

    // ------------------------------------------------------------------ decode

    private static void initFfmpeg() {
        try {
            FFmpegKitConfig.setLogLevel(Level.AV_LOG_ERROR);
        } catch (Throwable ignored) {
        }
    }

    private static File materialize(Context context, Uri uri) throws Exception {
        if ("file".equalsIgnoreCase(uri.getScheme())) {
            File f = new File(uri.getPath());
            if (f.exists()) return f;
        }
        String ext = ".bin";
        String path = uri.getPath();
        if (path != null) {
            int dot = path.lastIndexOf('.');
            if (dot >= 0 && dot < path.length() - 1) ext = path.substring(dot);
        }
        File f = new File(context.getCacheDir(), "cyr_in_" + System.nanoTime() + ext);
        InputStream in = context.getContentResolver().openInputStream(uri);
        if (in == null) throw new Exception("openInputStream returned null");
        try (OutputStream out = new FileOutputStream(f)) {
            byte[] b = new byte[8192];
            int n;
            while ((n = in.read(b)) > 0) out.write(b, 0, n);
        } finally {
            try { in.close(); } catch (Throwable ignored) { }
        }
        return f;
    }

    private static WavData parseWav(File f) throws Exception {
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            if (r.length() < 12) return null;
            byte[] h = new byte[12];
            r.readFully(h);
            if (!"RIFF".equals(str(h, 0, 4)) || !"WAVE".equals(str(h, 8, 4))) return null;
            WavData w = new WavData();
            long off = 12;
            while (off + 8 <= r.length()) {
                r.seek(off);
                byte[] c = new byte[8];
                r.readFully(c);
                String id = str(c, 0, 4);
                long size = u32(c, 4);
                long body = off + 8;
                if ("fmt ".equals(id)) {
                    r.seek(body);
                    byte[] fmt = new byte[(int) Math.min(size, 40)];
                    r.readFully(fmt);
                    w.channels = u16(fmt, 2);
                    w.sampleRate = (int) u32(fmt, 4);
                    w.bits = u16(fmt, 14);
                } else if ("data".equals(id)) {
                    w.dataOffset = body;
                    w.dataSize = size > 0 ? size : r.length() - body;
                    if (w.channels > 0) break;
                }
                off = body + size + (size & 1L);
            }
            if (w.channels <= 0 || w.sampleRate <= 0 || w.dataOffset <= 0) return null;
            if (w.bits != 16) return null;
            w.frames = (int) Math.min(Integer.MAX_VALUE, w.dataSize / (2L * w.channels));
            return w.frames > 0 ? w : null;
        }
    }

    private static Source readSource(File wav, WavData w) throws Exception {
        Source s = new Source();
        s.file = wav;
        s.offset = w.dataOffset;
        s.channels = w.channels;
        s.sampleRate = w.sampleRate;
        s.frames = w.frames;
        s.left = new float[w.frames];
        s.right = new float[w.frames];
        int blocks = (w.frames + BLOCK - 1) / BLOCK;
        s.env = new float[w.channels][blocks];
        int bpf = w.channels * 2;
        byte[] buf = new byte[BLOCK * bpf];
        try (BufferedInputStream in = new BufferedInputStream(new FileInputStream(wav))) {
            skipFully(in, w.dataOffset);
            int done = 0;
            while (done < w.frames) {
                int n = Math.min(BLOCK, w.frames - done);
                int need = n * bpf;
                int got = readFully(in, buf, need);
                if (got < need) break;
                int block = done / BLOCK;
                for (int i = 0; i < n; i++) {
                    float[] chv = new float[w.channels];
                    int base = i * bpf;
                    for (int c = 0; c < w.channels; c++) {
                        int p = base + c * 2;
                        short v = (short) ((buf[p] & 0xff) | ((buf[p + 1] & 0xff) << 8));
                        float fv = v / 32768f;
                        chv[c] = fv;
                        float a = Math.abs(fv);
                        if (a > s.env[c][block]) s.env[c][block] = a;
                    }
                    s.left[done + i] = chv[0];
                    s.right[done + i] = w.channels > 1 ? chv[1] : chv[0];
                }
                done += n;
            }
            s.validFrames = done;
        }
        return s;
    }

    private static Source source(PcmBuffer pcm) {
        if (pcm == null) return null;
        synchronized (SOURCES) {
            return SOURCES.get(pcm);
        }
    }

    // ------------------------------------------------------------------ export mix

    /** 多声道 CYL 导出用：每轨一个 N 声道 WAV，保留轨名/时间线起止。 */
    public static final class StemOut {
        public String path;
        public String name;
        public long start;
        public long length;
    }

    /**
     * 按工程轨道逐条写出 N 声道 16bit WAV（混入 clip 增益/淡入淡出/逐声道编辑/轨道音量）。
     * 跳过静音轨和无片段的空轨；返回 null 表示没有可导出的轨。
     */
    public static List<StemOut> writeProjectStems(File dir, int outCh) {
        try {
            if (dir == null || outCh <= 2 || outCh > MAX_CHANNELS) return null;
            Object project = project();
            if (project == null) return null;
            int rate = integer(project, "getSampleRate");
            if (rate <= 0) rate = 44100;
            List<?> tracks = tracks(project);
            boolean anySolo = false;
            for (Object tr : tracks) if (bool(tr, "getSolo")) { anySolo = true; break; }
            List<StemOut> outs = new ArrayList<>();
            int idx = 0;
            for (Object tr : tracks) {
                if (bool(tr, "getMute")) continue;
                if (anySolo && !bool(tr, "getSolo")) continue;
                List<?> cls = clips(tr);
                long minStart = Long.MAX_VALUE, maxEnd = Long.MIN_VALUE;
                for (Object cl : cls) {
                    int clen = integer(cl, "getLength");
                    if (clen <= 0) continue;
                    if (clipPcm(project, cl) == null) continue;
                    long cs = integer(cl, "getTimelineStart");
                    minStart = Math.min(minStart, cs);
                    maxEnd = Math.max(maxEnd, cs + clen);
                }
                if (maxEnd <= minStart) continue;
                long span = maxEnd - minStart;
                if (span <= 0) continue;
                String nm = null;
                try { Object nv = call(tr, "getName"); if (nv != null) nm = nv.toString(); } catch (Throwable ignored) { }
                if (nm == null || nm.isEmpty()) nm = "轨 " + (idx + 1);
                File f = new File(dir, "stem-" + idx + "-" + System.nanoTime() + ".wav");
                if (!writeTrackWav(project, tr, f, rate, outCh, minStart, span)) continue;
                StemOut so = new StemOut();
                so.path = f.getAbsolutePath();
                so.name = nm;
                so.start = minStart;
                so.length = span;
                outs.add(so);
                idx++;
            }
            return outs.isEmpty() ? null : outs;
        } catch (Throwable t) {
            Log.w(TAG, "writeProjectStems failed", t);
            return null;
        }
    }

    private static boolean writeTrackWav(Object project, Object tr, File out, int rate, int outCh,
                                         long base, long total) throws Exception {
        if (total <= 0 || outCh <= 2) return false;
        long dataBytes = total * outCh * 2L;
        float tv = 1f;
        try { tv = ((Number) call(tr, "getVolume")).floatValue(); } catch (Throwable ignored) { }
        try (FileOutputStream fos = new FileOutputStream(out)) {
            fos.write(wavHeader(outCh, dataBytes, rate));
            byte[] bytes = new byte[OUT_BLOCK * outCh * 2];
            List<?> cls = clips(tr);
            for (long off = 0; off < total; off += OUT_BLOCK) {
                int n = (int) Math.min(OUT_BLOCK, total - off);
                long start = base + off;
                float[][] mix = new float[outCh][n];
                for (Object cl : cls) {
                    long cs = integer(cl, "getTimelineStart");
                    int clen = integer(cl, "getLength");
                    if (clen <= 0) continue;
                    long ce = cs + clen;
                    if (ce <= start || cs >= start + n) continue;
                    PcmBuffer pcm = clipPcm(project, cl);
                    if (pcm == null) continue;
                    float gain = tv;
                    try { gain *= ((Number) call(cl, "getGain")).floatValue(); } catch (Throwable ignored) { }
                    String editBufId = null;
                    try { Object bv = call(cl, "getBufferId"); if (bv instanceof String) editBufId = (String) bv; } catch (Throwable ignored) { }
                    float[] chGains = channelGainsLinear(editBufId, outCh);
                    long from = Math.max(start, cs);
                    long to = Math.min(start + n, ce);
                    int localStart = (int) (from - cs);
                    int count = (int) (to - from);
                    float[][] src = readBlock(pcm, localStart, count, outCh);
                    int fadeIn = integer(cl, "getFadeIn");
                    int fadeOut = integer(cl, "getFadeOut");
                    for (int i = 0; i < count; i++) {
                        int local = localStart + i;
                        float g = gain;
                        if (fadeIn > 0 && local < fadeIn) g *= local / (float) fadeIn;
                        if (fadeOut > 0 && clen - local < fadeOut) g *= Math.max(0f, clen - local) / (float) fadeOut;
                        int oi = (int) (from + i - start);
                        for (int c = 0; c < outCh; c++) {
                            float mult = c < chGains.length ? chGains[c] : 1f;
                            if (mult == 0f) continue;
                            float v = c < src.length && i < src[c].length ? src[c][i] : 0f;
                            mix[c][oi] += v * g * mult;
                        }
                    }
                }
                int p = 0;
                for (int i = 0; i < n; i++) {
                    for (int c = 0; c < outCh; c++) {
                        float v = mix[c][i];
                        if (v > 1f) v = 1f;
                        if (v < -1f) v = -1f;
                        short sv = (short) Math.round(v * 32767f);
                        bytes[p++] = (byte) (sv & 0xff);
                        bytes[p++] = (byte) ((sv >> 8) & 0xff);
                    }
                }
                fos.write(bytes, 0, p);
            }
        }
        return true;
    }

    private static boolean writeMixWav(Object project, File out, int outCh) throws Exception {
        List<?> tracks = tracks(project);
        int total = integer(project, "projectLength");
        if (total <= 0) {
            for (Object tr : tracks) {
                for (Object cl : clips(tr)) {
                    total = Math.max(total, integer(cl, "getTimelineStart") + integer(cl, "getLength"));
                }
            }
        }
        if (total <= 0 || outCh <= 2) return false;
        boolean solo = false;
        for (Object tr : tracks) if (bool(tr, "getSolo")) solo = true;

        long dataBytes = (long) total * outCh * 2L;
        try (FileOutputStream fos = new FileOutputStream(out)) {
            fos.write(wavHeader(outCh, dataBytes));
            byte[] bytes = new byte[OUT_BLOCK * outCh * 2];
            for (int start = 0; start < total; start += OUT_BLOCK) {
                int n = Math.min(OUT_BLOCK, total - start);
                float[][] mix = new float[outCh][n];
                for (Object tr : tracks) {
                    if (bool(tr, "getMute")) continue;
                    if (solo && !bool(tr, "getSolo")) continue;
                    float tv = 1f;
                    try { tv = ((Number) call(tr, "getVolume")).floatValue(); } catch (Throwable ignored) { }
                    for (Object cl : clips(tr)) {
                        int cs = integer(cl, "getTimelineStart");
                        int clen = integer(cl, "getLength");
                        if (clen <= 0) continue;
                        int ce = cs + clen;
                        if (ce <= start || cs >= start + n) continue;
                        PcmBuffer pcm = clipPcm(project, cl);
                        if (pcm == null) continue;
                        float gain = tv;
                        try { gain *= ((Number) call(cl, "getGain")).floatValue(); } catch (Throwable ignored) { }
                        String editBufId = null;
                        try { Object bv = call(cl, "getBufferId"); if (bv instanceof String) editBufId = (String) bv; } catch (Throwable ignored) { }
                        float[] chGains = channelGainsLinear(editBufId, outCh);
                        int from = Math.max(start, cs);
                        int to = Math.min(start + n, ce);
                        int localStart = from - cs;
                        int count = to - from;
                        float[][] src = readBlock(pcm, localStart, count, outCh);
                        int fadeIn = integer(cl, "getFadeIn");
                        int fadeOut = integer(cl, "getFadeOut");
                        for (int i = 0; i < count; i++) {
                            int abs = from + i;
                            float g = gain;
                            if (fadeIn > 0 && localStart + i < fadeIn) g *= (localStart + i) / (float) fadeIn;
                            if (fadeOut > 0 && clen - (localStart + i) < fadeOut) g *= Math.max(0f, clen - (localStart + i)) / (float) fadeOut;
                            int oi = abs - start;
                            for (int c = 0; c < outCh; c++) {
                                float mult = c < chGains.length ? chGains[c] : 1f;
                                if (mult == 0f) continue;
                                float v = c < src.length && i < src[c].length ? src[c][i] : 0f;
                                mix[c][oi] += v * g * mult;
                            }
                        }
                    }
                }
                int p = 0;
                for (int i = 0; i < n; i++) {
                    for (int c = 0; c < outCh; c++) {
                        float v = mix[c][i];
                        if (v > 1f) v = 1f;
                        if (v < -1f) v = -1f;
                        short s = (short) Math.round(v * 32767f);
                        bytes[p++] = (byte) (s & 0xff);
                        bytes[p++] = (byte) ((s >> 8) & 0xff);
                    }
                }
                fos.write(bytes, 0, p);
            }
        }
        return true;
    }

    private static float[][] readBlock(PcmBuffer pcm, int startFrame, int count, int outCh) throws Exception {
        float[][] out = new float[outCh][count];
        Source s = source(pcm);
        if (s == null) {
            float[] l = pcm.getLeft();
            float[] r = pcm.getRight();
            for (int i = 0; i < count; i++) {
                int k = startFrame + i;
                if (l != null && k < l.length) out[0][i] = l[k];
                if (outCh > 1 && r != null && k < r.length) out[1][i] = r[k];
            }
            return out;
        }
        if (s.file == null || !s.file.exists()) return out;
        int bpf = s.channels * 2;
        byte[] buf = new byte[count * bpf];
        try (RandomAccessFile raf = new RandomAccessFile(s.file, "r")) {
            long pos = s.offset + (long) startFrame * bpf;
            if (pos >= raf.length()) return out;
            raf.seek(pos);
            int got = 0;
            while (got < buf.length) {
                int n = raf.read(buf, got, buf.length - got);
                if (n <= 0) break;
                got += n;
            }
            int frames = got / bpf;
            for (int i = 0; i < frames && i < count; i++) {
                int base = i * bpf;
                for (int c = 0; c < outCh; c++) {
                    if (c >= s.channels) break;
                    int p = base + c * 2;
                    short v = (short) ((buf[p] & 0xff) | ((buf[p + 1] & 0xff) << 8));
                    out[c][i] = v / 32768f;
                }
            }
        }
        // 第 1/2 声道以 PcmBuffer 的左右声道为准，这样淡入淡出、增益、效果、分割后的
        // L/R 编辑会进入多声道导出；第 3 声道以后继续读取源 WAV。
        float[] pl;
        float[] pr;
        synchronized (MON_LOCK) {
            if (pcm == monPcm && monOrigL != null) {
                pl = monOrigL;
                pr = monOrigR;
            } else {
                pl = pcm.getLeft();
                pr = pcm.getRight();
            }
        }
        for (int i = 0; i < count; i++) {
            int k = startFrame + i;
            if (pl != null && k >= 0 && k < pl.length) out[0][i] = pl[k];
            if (outCh > 1 && pr != null && k >= 0 && k < pr.length) out[1][i] = pr[k];
        }
        return out;
    }

    private static byte[] wavHeader(int ch, long dataBytes) {
        return wavHeader(ch, dataBytes, 44100);
    }

    private static byte[] wavHeader(int ch, long dataBytes, int rate) {
        if (rate <= 0) rate = 44100;
        ByteArrayOutputStream b = new ByteArrayOutputStream(44);
        putStr(b, "RIFF");
        putInt(b, (int) (36 + dataBytes));
        putStr(b, "WAVEfmt ");
        putInt(b, 16);
        putShort(b, 1);
        putShort(b, ch);
        putInt(b, rate);
        putInt(b, rate * ch * 2);
        putShort(b, ch * 2);
        putShort(b, 16);
        putStr(b, "data");
        putInt(b, (int) dataBytes);
        return b.toByteArray();
    }

    private static PcmBuffer directClipPcm(Clip cl) {
        if (cl == null) return null;
        try { return Project.INSTANCE.getClipPcm(cl); } catch (Throwable ignored) { return null; }
    }

    // ------------------------------------------------------------------ reflection helpers

    private static Object project() throws Exception {
        Class<?> c = Class.forName("com.multitrack.app.model.Project");
        Field f = c.getField("INSTANCE");
        return f.get(null);
    }

    private static List<?> tracks(Object project) throws Exception {
        return (List<?>) project.getClass().getMethod("getTracks").invoke(project);
    }

    private static List<?> clips(Object track) throws Exception {
        return (List<?>) track.getClass().getMethod("getClips").invoke(track);
    }

    private static PcmBuffer clipPcm(Object project, Object clip) {
        try {
            Object p = project.getClass().getMethod("getClipPcm", Class.forName("com.multitrack.app.model.Clip")).invoke(project, clip);
            return p instanceof PcmBuffer ? (PcmBuffer) p : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Object call(Object target, String method) throws Exception {
        return target.getClass().getMethod(method).invoke(target);
    }

    private static int integer(Object target, String method) {
        try { return ((Number) call(target, method)).intValue(); } catch (Throwable ignored) { return 0; }
    }

    private static boolean bool(Object target, String method) {
        try { return (Boolean) call(target, method); } catch (Throwable ignored) { return false; }
    }

    // ------------------------------------------------------------------ io helpers

    private static void copyTo(Context ctx, Uri destination, File source) throws Exception {
        if ("file".equalsIgnoreCase(destination.getScheme())) {
            File dst = new File(destination.getPath());
            File parent = dst.getParentFile();
            if (parent != null) parent.mkdirs();
            try (InputStream in = new FileInputStream(source); OutputStream out = new FileOutputStream(dst)) {
                copy(in, out);
            }
        } else {
            try (InputStream in = new FileInputStream(source); OutputStream out = ctx.getContentResolver().openOutputStream(destination)) {
                if (out == null) throw new Exception("openOutputStream null");
                copy(in, out);
            }
        }
    }

    private static void copy(InputStream in, OutputStream out) throws Exception {
        byte[] b = new byte[8192];
        int n;
        while ((n = in.read(b)) > 0) out.write(b, 0, n);
    }

    private static void skipFully(InputStream in, long n) throws Exception {
        while (n > 0) {
            long k = in.skip(n);
            if (k <= 0) {
                if (in.read() < 0) return;
                n--;
            } else n -= k;
        }
    }

    private static int readFully(InputStream in, byte[] buf, int need) throws Exception {
        int got = 0;
        while (got < need) {
            int n = in.read(buf, got, need - got);
            if (n <= 0) break;
            got += n;
        }
        return got;
    }

    private static void safeDelete(File f) {
        try { if (f != null) f.delete(); } catch (Throwable ignored) { }
    }

    private static int clamp(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    private static String str(byte[] b, int o, int n) {
        StringBuilder s = new StringBuilder(n);
        for (int i = 0; i < n; i++) s.append((char) (b[o + i] & 0xff));
        return s.toString();
    }

    private static int u16(byte[] b, int o) {
        return (b[o] & 0xff) | ((b[o + 1] & 0xff) << 8);
    }

    private static long u32(byte[] b, int o) {
        return (b[o] & 0xffL) | ((b[o + 1] & 0xffL) << 8) | ((b[o + 2] & 0xffL) << 16) | ((b[o + 3] & 0xffL) << 24);
    }

    private static void putStr(ByteArrayOutputStream b, String s) {
        for (int i = 0; i < s.length(); i++) b.write(s.charAt(i) & 0xff);
    }

    private static void putShort(ByteArrayOutputStream b, int v) {
        b.write(v & 0xff);
        b.write((v >> 8) & 0xff);
    }

    private static void putInt(ByteArrayOutputStream b, int v) {
        b.write(v & 0xff);
        b.write((v >> 8) & 0xff);
        b.write((v >> 16) & 0xff);
        b.write((v >> 24) & 0xff);
    }

    private static final class WavData {
        int sampleRate;
        int channels;
        int bits;
        int frames;
        long dataOffset;
        long dataSize;
    }

    private static final class Source {
        File file;
        long offset;
        int channels;
        int sampleRate;
        int frames;
        int validFrames;
        float[] left;
        float[] right;
        float[][] env;
        int cacheBlock = -1;
        float[] cacheLevels;

        ChannelEdit channelEdit;
    }

    private static final class ChannelEdit {
        final float[] gainDb = new float[MAX_CHANNELS];
        final boolean[] mute = new boolean[MAX_CHANNELS];
        final boolean[] solo = new boolean[MAX_CHANNELS];

        ChannelEdit copy() {
            ChannelEdit e = new ChannelEdit();
            System.arraycopy(gainDb, 0, e.gainDb, 0, MAX_CHANNELS);
            System.arraycopy(mute, 0, e.mute, 0, MAX_CHANNELS);
            System.arraycopy(solo, 0, e.solo, 0, MAX_CHANNELS);
            return e;
        }

        float[] toArray() {
            float[] a = new float[MAX_CHANNELS * 3];
            System.arraycopy(gainDb, 0, a, 0, MAX_CHANNELS);
            for (int i = 0; i < MAX_CHANNELS; i++) a[MAX_CHANNELS + i] = mute[i] ? 1f : 0f;
            for (int i = 0; i < MAX_CHANNELS; i++) a[MAX_CHANNELS * 2 + i] = solo[i] ? 1f : 0f;
            return a;
        }

        void fromArray(float[] a) {
            if (a == null) return;
            int n = Math.min(MAX_CHANNELS, a.length);
            System.arraycopy(a, 0, gainDb, 0, n);
            for (int i = 0; i < MAX_CHANNELS && MAX_CHANNELS + i < a.length; i++) {
                mute[i] = a[MAX_CHANNELS + i] != 0f;
            }
            for (int i = 0; i < MAX_CHANNELS && MAX_CHANNELS * 2 + i < a.length; i++) {
                solo[i] = a[MAX_CHANNELS * 2 + i] != 0f;
            }
        }
    }

    /**
     * 以对象身份（而不是 PcmBuffer 的 data class 内容 equals/hashCode）为键的弱引用表。
     * 均衡、融合效果、多声道增益改写左/右数组或回退替换数组后，内容哈希会变化；
     * 若用 WeakHashMap 会把多声道源 WAV 的映射丢掉，还会在每次 blocks 读取时重算整段数组哈希。
     */
    private static final class WeakIdentityMap<V> {
        private static final class Entry<V> extends java.lang.ref.WeakReference<Object> {
            final int hash;
            V value;

            Entry(Object key, java.lang.ref.ReferenceQueue<Object> q, V v) {
                super(key, q);
                this.hash = System.identityHashCode(key);
                this.value = v;
            }
        }

        private final java.lang.ref.ReferenceQueue<Object> queue = new java.lang.ref.ReferenceQueue<>();
        private final Map<Integer, java.util.List<Entry<V>>> buckets = new HashMap<>();

        private void expunge() {
            Object r;
            while ((r = queue.poll()) != null) {
                Entry<?> e = (Entry<?>) r;
                java.util.List<Entry<V>> list = buckets.get(e.hash);
                if (list != null) {
                    list.remove(e);
                    if (list.isEmpty()) buckets.remove(e.hash);
                }
            }
        }

        V get(Object key) {
            if (key == null) return null;
            expunge();
            java.util.List<Entry<V>> list = buckets.get(System.identityHashCode(key));
            if (list != null) {
                for (int i = 0; i < list.size(); i++) {
                    Entry<V> e = list.get(i);
                    if (e.get() == key) return e.value;
                }
            }
            return null;
        }

        void put(Object key, V value) {
            if (key == null) return;
            expunge();
            int h = System.identityHashCode(key);
            java.util.List<Entry<V>> list = buckets.get(h);
            if (list == null) {
                list = new java.util.ArrayList<>();
                buckets.put(h, list);
            } else {
                for (int i = 0; i < list.size(); i++) {
                    Entry<V> e = list.get(i);
                    if (e.get() == key) {
                        e.value = value;
                        return;
                    }
                }
            }
            list.add(new Entry<>(key, queue, value));
        }
    }
}
