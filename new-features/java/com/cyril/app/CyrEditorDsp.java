package com.cyril.app;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;

import com.multitrack.app.audio.AudioBufferStore;
import com.multitrack.app.audio.PcmBuffer;
import com.multitrack.app.audio.PeakExtractor;
import com.multitrack.app.model.Clip;
import com.multitrack.app.model.Project;
import com.multitrack.app.model.Track;

import java.io.DataOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

import kotlin.Triple;

/**
 * 把 3D/均衡器参数应用到专业多轨编辑器当前工程的音频缓冲：
 * 原始 PCM 备份在 files/dsp_orig，每次按当前参数从原始 PCM 重新处理，
 * 处理后更新波形峰值并 notifyChanged，波形和播放都会立即体现变化。
 */
final class CyrEditorDsp {
    private static final int MAGIC = 0x43445031; // "CDP1"
    private static final int CHUNK_FRAMES = 8192;

    private CyrEditorDsp() {
    }

    /** 新导入 CYL 时清掉上一份工程的原始 PCM 备份。 */
    static void clearOriginals(Context ctx) {
        if (ctx == null) return;
        try {
            deleteTree(new File(ctx.getFilesDir(), "dsp_orig"));
        } catch (Throwable ignored) {
        }
    }

    private static void deleteTree(File f) {
        if (f == null || !f.exists()) return;
        if (f.isDirectory()) {
            File[] fs = f.listFiles();
            if (fs != null) for (File c : fs) deleteTree(c);
        }
        //noinspection ResultOfMethodCallIgnored
        f.delete();
    }

    static boolean apply(Context ctx, CyrDspCfg cfg, CyrDspTag.Progress cb) {
        if (ctx == null) return false;
        try {
            Project project = Project.INSTANCE;
            List<Track> tracks = project == null ? null : (List<Track>) (Object) project.getTracks();
            if (tracks == null || tracks.isEmpty()) return false;

            Map<String, List<Clip>> clipsByBuf = new LinkedHashMap<>();
            Map<String, Integer> offsetByBuf = new LinkedHashMap<>();
            for (int ti = 0; ti < tracks.size(); ti++) {
                Track tr = tracks.get(ti);
                if (tr == null) continue;
                Object clipsObj = tr.getClips();
                if (clipsObj == null) continue;
                List<Clip> clips = (List<Clip>) (Object) clipsObj;
                for (int ci = 0; ci < clips.size(); ci++) {
                    Clip cl = clips.get(ci);
                    if (cl == null || cl.getBufferId() == null) continue;
                    String id = cl.getBufferId();
                    List<Clip> list = clipsByBuf.get(id);
                    if (list == null) {
                        list = new ArrayList<>();
                        clipsByBuf.put(id, list);
                    }
                    list.add(cl);
                    int start = Math.max(0, cl.getTimelineStart());
                    Integer old = offsetByBuf.get(id);
                    if (old == null || start < old) offsetByBuf.put(id, start);
                }
            }
            if (clipsByBuf.isEmpty()) return false;

            List<String> targetIds = new ArrayList<>();
            CylTarget.Info info = CylTarget.current(ctx);
            if (info != null && info.buffers != null && !info.buffers.isEmpty()) {
                for (String id : info.buffers) {
                    if (clipsByBuf.containsKey(id) && !targetIds.contains(id)) targetIds.add(id);
                }
            }
            if (targetIds.isEmpty()) {
                // 旧版本（4.0.29）导入时没登记 bufferId：把当前工程所有轨道当作这次 CYL 的轨道，并记住
                targetIds.addAll(clipsByBuf.keySet());
                CylTarget.setBuffers(ctx, targetIds);
            }

            List<Task> tasks = new ArrayList<>();
            long totalFrames = 0;
            for (String id : targetIds) {
                PcmBuffer buf = AudioBufferStore.INSTANCE.get(id);
                if (buf == null) continue;
                int fr = buf.getFrames();
                if (fr <= 0 || buf.getLeft() == null || buf.getRight() == null) continue;
                Task t = new Task();
                t.id = id;
                t.buffer = buf;
                t.clips = clipsByBuf.get(id);
                Integer off = offsetByBuf.get(id);
                t.offsetFrames = off == null ? 0 : off;
                tasks.add(t);
                totalFrames += fr;
            }
            if (tasks.isEmpty()) return false;

            File origDir = new File(ctx.getFilesDir(), "dsp_orig");
            if (!origDir.exists()) origDir.mkdirs();
            long doneFrames = 0;
            List<Peaks> peakUpdates = new ArrayList<>();
            for (int ti = 0; ti < tasks.size(); ti++) {
                Task t = tasks.get(ti);
                if (cb != null) cb.onStep("处理多轨波形 " + (ti + 1) + "/" + tasks.size() + "…",
                        90 + (int) (7L * ti / Math.max(1, tasks.size())));
                File backup = new File(origDir, safeName(t.id) + ".pcm");
                ensureBackup(backup, t.buffer);
                processBuffer(backup, t, cfg, project.getSampleRate());
                doneFrames += t.buffer.getFrames();
                if (doneFrames > 0 && totalFrames > 0 && cb != null) {
                    int pct = 90 + (int) (7L * doneFrames / totalFrames);
                    if (pct > 97) pct = 97;
                    cb.onStep("处理多轨波形 " + (ti + 1) + "/" + tasks.size() + "…", pct);
                }
                
                Triple triple = PeakExtractor.INSTANCE.computeAll(t.buffer);
                if (triple != null) {
                    Peaks pu = new Peaks();
                    pu.buffer = t.buffer;
                    pu.clips = t.clips;
                    pu.triple = triple;
                    peakUpdates.add(pu);
                }
            }

            // 峰值与 notifyChanged 在主线程写回，保证 Compose 立即刷新波形
            final boolean[] ok = {false};
            Runnable r = () -> {
                try {
                    for (Peaks pu : peakUpdates) {
                        pu.buffer.setPeaks(pu.triple);
                        float[] pl = (float[]) pu.triple.getFirst();
                        float[] pr = (float[]) pu.triple.getThird();
                        if (pu.clips != null) {
                            for (Clip cl : pu.clips) {
                                if (cl == null) continue;
                                cl.setPeaks(pl);
                                cl.setPeaksR(pr);
                            }
                        }
                    }
                    Project.INSTANCE.notifyChanged();
                    ok[0] = true;
                } catch (Throwable ignored) {
                }
            };
            if (Looper.myLooper() == Looper.getMainLooper()) {
                r.run();
            } else {
                CountDownLatch latch = new CountDownLatch(1);
                new Handler(Looper.getMainLooper()).post(() -> {
                    try {
                        r.run();
                    } finally {
                        latch.countDown();
                    }
                });
                try { latch.await(8, TimeUnit.SECONDS); } catch (Throwable ignored) { }
            }
            if (cb != null) cb.onStep("多轨波形已按当前参数更新", 98);
            return ok[0];
        } catch (Throwable t) {
            return false;
        }
    }

    private static final class Task {
        String id;
        PcmBuffer buffer;
        List<Clip> clips;
        int offsetFrames;
    }

    private static final class Peaks {
        PcmBuffer buffer;
        List<Clip> clips;
        Triple triple;
    }

    private static String safeName(String id) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < id.length() && sb.length() < 40; i++) {
            char c = id.charAt(i);
            if ((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || (c >= '0' && c <= '9') || c == '_' || c == '-') {
                sb.append(c);
            } else {
                sb.append('_');
            }
        }
        return sb + "_" + Integer.toHexString(id.hashCode());
    }

    private static void ensureBackup(File backup, PcmBuffer buf) throws Exception {
        int frames = buf.getFrames();
        int rate = buf.getSampleRate();
        if (backup.isFile() && backup.length() >= 16) {
            try (RandomAccessFile r = new RandomAccessFile(backup, "r")) {
                if (r.readInt() == MAGIC && r.readInt() == frames && r.readInt() == rate && r.readInt() == 2) {
                    if (r.length() >= 16L + (long) frames * 4L) return;
                }
            } catch (Throwable ignored) {
            }
        }
        float[] l = buf.getLeft();
        float[] rr = buf.getRight();
        if (l == null || rr == null || frames <= 0) return;
        int n = Math.min(frames, Math.min(l.length, rr.length));
        File tmp = new File(backup.getAbsolutePath() + ".tmp");
        File parent = backup.getParentFile();
        if (parent != null && !parent.exists()) parent.mkdirs();
        try (FileOutputStream fos = new FileOutputStream(tmp);
             DataOutputStream out = new DataOutputStream(new java.io.BufferedOutputStream(fos, 1 << 16))) {
            out.writeInt(MAGIC);
            out.writeInt(frames);
            out.writeInt(rate);
            out.writeInt(2);
            byte[] b = new byte[4];
            for (int i = 0; i < n; i++) {
                putS16(b, 0, clamp16(l[i]));
                putS16(b, 2, clamp16(rr[i]));
                out.write(b);
            }
            for (int i = n; i < frames; i++) {
                b[0] = 0; b[1] = 0; b[2] = 0; b[3] = 0;
                out.write(b);
            }
        }
        if (backup.exists()) //noinspection ResultOfMethodCallIgnored
            backup.delete();
        if (!tmp.renameTo(backup)) {
            try (java.io.InputStream in = new java.io.FileInputStream(tmp);
                 java.io.OutputStream os = new FileOutputStream(backup)) {
                byte[] bb = new byte[1 << 16];
                int n2;
                while ((n2 = in.read(bb)) > 0) os.write(bb, 0, n2);
            }
            //noinspection ResultOfMethodCallIgnored
            tmp.delete();
        }
    }

    private static int clamp16(float v) {
        float x = v * 32768f;
        if (x > 32767f) x = 32767f;
        if (x < -32768f) x = -32768f;
        return Math.round(x);
    }

    private static void putS16(byte[] b, int off, int v) {
        b[off] = (byte) (v & 255);
        b[off + 1] = (byte) ((v >> 8) & 255);
    }

    private static float[] bandParams(CyrDspCfg cfg) {
        CyrDspCfg.Band[] bs = cfg == null ? null : cfg.bands;
        if (bs == null || bs.length == 0) bs = CyrDspCfg.defaults();
        float[] p = new float[bs.length * 6];
        for (int i = 0; i < bs.length; i++) {
            CyrDspCfg.Band b = bs[i];
            if (b == null) b = CyrDspCfg.defaults()[Math.min(i, CyrDspCfg.defaults().length - 1)];
            p[i * 6] = b.freq;
            p[i * 6 + 1] = b.gain;   // dB，正增益 / 负衰减
            p[i * 6 + 2] = 0f;
            p[i * 6 + 3] = 0f;
            p[i * 6 + 4] = 0f;
            p[i * 6 + 5] = 0f;
        }
        return p;
    }

    private static void processBuffer(File backup, Task t, CyrDspCfg cfg, int projectRate) throws Exception {
        PcmBuffer buf = t.buffer;
        float[] left = buf.getLeft();
        float[] right = buf.getRight();
        int frames = buf.getFrames();
        if (left == null || right == null || frames <= 0) return;
        int n = Math.min(frames, Math.min(left.length, right.length));
        int rate = buf.getSampleRate() > 0 ? buf.getSampleRate() : projectRate;
        if (rate <= 0) rate = 44100;
        boolean enabled = cfg != null && cfg.enabled;

        long handle = 0;
        List<CyrDspCfg.Piece> pieces = null;
        int pieceIdx = 0;
        try (RandomAccessFile r = new RandomAccessFile(backup, "r")) {
            r.seek(16);
            byte[] bytes = new byte[CHUNK_FRAMES * 4];
            int done = 0;
            if (enabled) {
                long totalTimeline = (long) Math.max(0, t.offsetFrames) + n;
                pieces = cfg.buildPieces(rate, totalTimeline);
                if (pieces == null || pieces.isEmpty()) {
                    pieces = new ArrayList<>();
                    pieces.add(new CyrDspCfg.Piece(0, totalTimeline, cfg.withoutSegments()));
                }
                while (pieceIdx + 1 < pieces.size() && pieces.get(pieceIdx).endFrame <= t.offsetFrames) pieceIdx++;
                CyrDspCfg pc = pieces.get(pieceIdx).cfg;
                handle = CyrDspNative.nativeCreate(rate, pc.mix / 100f, pc.spatial, pc.width, bandParams(pc));
                if (handle == 0) throw new Exception("DSP 初始化失败");
            }
            while (done < n) {
                int chunk = Math.min(CHUNK_FRAMES, n - done);
                long tl = (long) t.offsetFrames + done;
                if (enabled && pieces != null) {
                    while (pieceIdx + 1 < pieces.size() && pieces.get(pieceIdx).endFrame <= tl) {
                        pieceIdx++;
                        CyrDspCfg pc = pieces.get(pieceIdx).cfg;
                        CyrDspNative.nativeSetParams(handle, pc.mix / 100f, pc.spatial, pc.width, bandParams(pc));
                    }
                    if (pieceIdx < pieces.size()) {
                        long boundary = pieces.get(pieceIdx).endFrame;
                        if (boundary > tl) chunk = (int) Math.min(chunk, boundary - tl);
                    }
                }
                int byteLen = chunk * 4;
                r.seek(16L + (long) done * 4L);
                r.readFully(bytes, 0, byteLen);
                if (enabled) {
                    CyrDspNative.nativeProcess(handle, bytes, 0, byteLen);
                }
                for (int i = 0; i < chunk; i++) {
                    int lo = ((bytes[i * 4] & 0xff) | (bytes[i * 4 + 1] << 8));
                    int ro = ((bytes[i * 4 + 2] & 0xff) | (bytes[i * 4 + 3] << 8));
                    short ls = (short) lo;
                    short rs = (short) ro;
                    left[done + i] = ls / 32768f;
                    right[done + i] = rs / 32768f;
                }
                done += chunk;
            }
        } finally {
            if (handle != 0) CyrDspNative.nativeDestroy(handle);
        }
    }
}
