package com.cyril.app;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;

import com.multitrack.app.player.data.MediaScanner;
import com.multitrack.app.player.data.SongEntity;

import java.io.File;
import java.io.RandomAccessFile;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/** 把 .cyr / .cyl 塞进 MediaScanner 的正常索引流程，后面 upsert / 删除都由原版处理。 */
public final class CyrDisk {

    private static final String TAG = "CyrDisk";
    private static final int MAX_FILES = 30000;
    private static long LAST_COUNT = -1;
    private static boolean TOLD;

    private CyrDisk() {
    }

    public static List<SongEntity> enrich(Context ctx, List<SongEntity> songs) {
        if (ctx == null || songs == null) return songs;
        try {
            CyrFmt.init(ctx);
        } catch (Throwable ignored) {
        }
        try {
            CyrPerm.ensure(ctx);
        } catch (Throwable ignored) {
        }
        try {
            CyrQueueCleanup.ensure(ctx);
        } catch (Throwable ignored) {
        }
        Set<String> have = new HashSet<>();
        for (SongEntity s : songs) {
            try {
                String p = s == null ? null : s.getPath();
                if (p != null) have.add(p);
            } catch (Throwable ignored) {
            }
        }
        int added = 0;
        int cueAdded = 0;
        int failed = 0;
        String firstErr = null;
        int found = 0;
        try {
            List<File> files = find(ctx);
            found = files.size();
            for (File f : files) {
                String p = f.getAbsolutePath();
                if (have.contains(p)) continue;
                try {
                    SongEntity se = build(f);
                    if (se != null) {
                        songs.add(se);
                        have.add(p);
                        added++;
                        if (p.toLowerCase(Locale.US).endsWith(".cyl")) {
                            cueAdded += addCueTracks(songs, se, f);
                        }
                    }
                } catch (Throwable t) {
                    failed++;
                    if (firstErr == null) firstErr = t.getClass().getSimpleName() + ": " + t.getMessage();
                    Log.w(TAG, "build failed: " + p, t);
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "find failed", t);
        }
        if (added > 0 || cueAdded > 0 || LAST_COUNT != songs.size()) {
            LAST_COUNT = songs.size();
            Log.i(TAG, "enrich added=" + added + " cueTracks=" + cueAdded + " total=" + songs.size());
        }
        if (added > 0 && !TOLD && CyrScanGate.showProgress()) {
            TOLD = true;
            final String msg = "CYL/CYR 已入库：新增 " + added + " 首"
                    + (cueAdded > 0 ? "（含 CUE 分轨 " + cueAdded + " 首）" : "")
                    + (failed > 0 ? "，失败 " + failed + "（" + firstErr + "）" : "");
            try {
                new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            android.widget.Toast.makeText(ctx.getApplicationContext(), msg,
                                    android.widget.Toast.LENGTH_LONG).show();
                        } catch (Throwable ignored) {
                        }
                    }
                });
            } catch (Throwable ignored) {
            }
        }
        return CyrDedupe.filter(ctx, songs);
    }

    /** 4.0.77：AI 歌词提取用：列出 CYL / CYR 原生容器文件（复用本应用曲库扫描的查找路径）。 */
    public static List<File> listNativeAudioFiles(Context ctx) {
        List<File> out = new ArrayList<>();
        if (ctx == null) return out;
        try { CyrPerm.ensure(ctx); } catch (Throwable ignored) { }
        try { return find(ctx); } catch (Throwable ignored) { }
        return out;
    }

    /** 4.0.83：只查 MediaStore / Downloads 的 CYL/CYR，不遍历整盘，供 AI 歌词后台快速枚举。 */
    public static List<File> listNativeAudioFilesFast(Context ctx) {
        List<File> out = new ArrayList<>();
        if (ctx == null) return out;
        try {
            Set<String> seen = new HashSet<>();
            queryMediaStore(ctx, out, seen, "%.cyr");
            queryMediaStore(ctx, out, seen, "%.cyl");
            queryDownloads(ctx, out, seen, "%.cyr");
            queryDownloads(ctx, out, seen, "%.cyl");
        } catch (Throwable ignored) { }
        return out;
    }

    /** 4.0.61：CUE / 元数据工具用：列出扫描到的 .cyl 文件（只读列表，不改原文件）。 */
    public static List<File> listCylFiles(Context ctx) {
        List<File> out = new ArrayList<>();
        if (ctx == null) return out;
        try { CyrPerm.ensure(ctx); } catch (Throwable ignored) { }
        try {
            List<File> all = find(ctx);
            for (File f : all) {
                if (f != null && f.getName().toLowerCase(Locale.US).endsWith(".cyl")) out.add(f);
            }
        } catch (Throwable ignored) { }
        return out;
    }

    /** 4.0.61：把 CYL 内嵌 CUESHEET 展开成曲库虚拟分轨（uri=cylcue://track?...），由 CyrPlay 按区间解码播放。 */
    private static int addCueTracks(List<SongEntity> songs, SongEntity base, File f) {
        if (songs == null || base == null || f == null) return 0;
        try {
            byte[] cb = CyrCylMeta.cuesheet(f.getAbsolutePath());
            CyrCueSheet cue = CyrCueSheet.parse(cb);
            if (cue == null || cue.tracks == null || cue.tracks.size() < 2) return 0;
            int rate = 0;
            long total = 0;
            try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
                byte[] h = new byte[64];
                if (r.read(h) < 64 || h[0] != 'C' || h[1] != 'Y' || h[2] != 'L' || h[3] != '1') return 0;
                rate = CyrFmt.le32(h, 12);
                total = CyrFmt.le64(h, 16);
            }
            if (rate <= 0 || total <= 0) return 0;
            int n = cue.tracks.size();
            // 按 offset 升序复制，过滤空轨，保证每首分轨区间有效
            List<CyrCueSheet.Track> ordered = new ArrayList<>();
            for (int i = 0; i < n; i++) {
                CyrCueSheet.Track t = cue.tracks.get(i);
                if (t != null) ordered.add(t);
            }
            java.util.Collections.sort(ordered, new java.util.Comparator<CyrCueSheet.Track>() {
                @Override public int compare(CyrCueSheet.Track a, CyrCueSheet.Track b) {
                    return Long.compare(a.offsetSamples, b.offsetSamples);
                }
            });
            long mtime = base.getMtime();
            long size = base.getSizeBytes();
            String path = base.getPath();
            String p64 = android.util.Base64.encodeToString(path.getBytes(java.nio.charset.StandardCharsets.UTF_8),
                    android.util.Base64.URL_SAFE | android.util.Base64.NO_WRAP | android.util.Base64.NO_PADDING);
            int made = 0;
            for (int i = 0; i < ordered.size(); i++) {
                CyrCueSheet.Track t = ordered.get(i);
                long cs = Math.max(0L, Math.min(t.offsetSamples, total));
                long ce = i + 1 < ordered.size()
                        ? Math.max(0L, Math.min(ordered.get(i + 1).offsetSamples, total)) : total;
                if (ce <= cs) continue;
                long durMs = (ce - cs) * 1000L / rate;
                String trTitle = base.getTitle() + " · 曲目 " + (t.number > 0 ? t.number : (i + 1));
                String uri = new Uri.Builder().scheme("cylcue").authority("track")
                        .appendQueryParameter("p", p64)
                        .appendQueryParameter("m", String.valueOf(mtime))
                        .appendQueryParameter("s", String.valueOf(size))
                        .appendQueryParameter("cs", String.valueOf(cs))
                        .appendQueryParameter("ce", String.valueOf(ce))
                        .appendQueryParameter("t", trTitle)
                        .build().toString();
                long id = 0x3400000000L + (Math.abs((path + "#cue" + cs + "-" + ce).hashCode()) % 0x0FFFFFFFL);
                if (id == 0) id = 1;
                SongEntity vs = new SongEntity(id, uri, path, base.getFolderId(), trTitle,
                        base.getArtist(), base.getAlbum(), base.getAlbumArtist(), base.getComposer(),
                        base.getGenre(), base.getYear(), t.number > 0 ? t.number : (i + 1), base.getDisc(),
                        durMs, size, mtime, base.getArtworkPath(), false, 0, 0, 0L, base.getDateAdded());
                songs.add(vs);
                made++;
            }
            return made;
        } catch (Throwable t) {
            Log.w(TAG, "cue tracks failed: " + f, t);
            return 0;
        }
    }

    // ------------------------------------------------------------ 找文件

    private static List<File> find(Context ctx) {
        List<File> out = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        queryMediaStore(ctx, out, seen, "%.cyr");
        queryMediaStore(ctx, out, seen, "%.cyl");
        queryDownloads(ctx, out, seen, "%.cyr");
        queryDownloads(ctx, out, seen, "%.cyl");

        List<File> roots = new ArrayList<>();
        addDir(roots, ctx.getExternalFilesDir(null));
        try {
            File[] ext = ctx.getExternalFilesDirs(null);
            if (ext != null) for (File d : ext) addDir(roots, d);
        } catch (Throwable ignored) {
        }
        addDir(roots, ctx.getFilesDir());
        try {
            File[] media = ctx.getExternalMediaDirs();
            if (media != null) for (File d : media) addDir(roots, d);
        } catch (Throwable ignored) {
        }
        File root = Environment.getExternalStorageDirectory();
        boolean full = true;
        try {
            full = CyrScanGate.showProgress();
        } catch (Throwable ignored) {
        }
        if (root != null) {
            // 先扫用户最可能放 CYL/CYR 的目录；仅首次启动兜底全盘遍历
            addDir(roots, new File(root, "Cyril's_Files"));
            addDir(roots, new File(root, "Cyril_Files"));
            addDir(roots, new File(root, "CyrilFiles"));
            addDir(roots, new File(root, "Download"));
            addDir(roots, new File(root, "Music"));
            addDir(roots, new File(root, "Documents"));
            addDir(roots, new File(root, "DCIM"));
        }
        if (full) addDir(roots, root);
        for (File r : roots) walk(r, out, seen);
        Log.i(TAG, "find roots=" + roots.size() + " files=" + out.size());
        return out;
    }

    private static void addDir(List<File> roots, File d) {
        try {
            if (d != null && d.exists() && d.isDirectory()) roots.add(d);
        } catch (Throwable ignored) {
        }
    }

    private static void queryMediaStore(Context ctx, List<File> out, Set<String> seen, String like) {
        Uri base = MediaStore.Files.getContentUri("external");
        String[] proj = {MediaStore.Files.FileColumns.DATA, MediaStore.Files.FileColumns.DISPLAY_NAME,
                MediaStore.Files.FileColumns.SIZE};
        try (Cursor c = ctx.getContentResolver().query(base, proj,
                MediaStore.Files.FileColumns.DISPLAY_NAME + " LIKE ?", new String[]{like}, null)) {
            if (c == null) return;
            int iData = c.getColumnIndex(MediaStore.Files.FileColumns.DATA);
            while (c.moveToNext()) {
                String path = iData >= 0 ? c.getString(iData) : null;
                if (path == null) continue;
                File f = new File(path);
                if (!f.exists() || f.length() <= 0) continue;
                if (seen.add(f.getAbsolutePath())) out.add(f);
            }
        } catch (Throwable t) {
            Log.w(TAG, "MediaStore query " + like + " failed: " + t);
        }
    }

    private static void queryDownloads(Context ctx, List<File> out, Set<String> seen, String like) {
        try {
            Uri base = MediaStore.Downloads.EXTERNAL_CONTENT_URI;
            String[] proj = {"_data", "display_name"};
            try (Cursor c = ctx.getContentResolver().query(base, proj,
                    "display_name" + " LIKE ?", new String[]{like}, null)) {
                if (c == null) return;
                int iData = c.getColumnIndex("_data");
                while (c.moveToNext()) {
                    String path = iData >= 0 ? c.getString(iData) : null;
                    if (path == null) continue;
                    File f = new File(path);
                    if (!f.exists() || f.length() <= 0) continue;
                    if (seen.add(f.getAbsolutePath())) out.add(f);
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "Downloads query " + like + " failed: " + t);
        }
    }

    private static void walk(File root, List<File> out, Set<String> seen) {
        if (root == null) return;
        ArrayDeque<File> q = new ArrayDeque<>();
        q.add(root);
        int files = 0;
        while (!q.isEmpty() && files < MAX_FILES) {
            File d = q.poll();
            File[] list;
            try {
                list = d.listFiles();
            } catch (Throwable t) {
                continue;
            }
            if (list == null) continue;
            for (File f : list) {
                if (files >= MAX_FILES) break;
                String n = f.getName();
                if (n.startsWith(".")) continue;
                boolean dir;
                try {
                    dir = f.isDirectory();
                } catch (Throwable t) {
                    continue;
                }
                if (dir) {
                    if (n.equalsIgnoreCase("Android") || n.equalsIgnoreCase("obb")
                            || n.equalsIgnoreCase("LOST.DIR") || n.equalsIgnoreCase("cache")) continue;
                    q.add(f);
                } else {
                    files++;
                    String low = n.toLowerCase(Locale.US);
                    if (low.endsWith(".cyr") || low.endsWith(".cyl")) {
                        String key = f.getAbsolutePath();
                        try {
                            if (f.length() > 0 && seen.add(key)) out.add(f);
                        } catch (Throwable ignored) {
                        }
                    }
                }
            }
        }
    }

    // ------------------------------------------------------------ 造 SongEntity

    private static SongEntity build(File f) {
        String path = f.getAbsolutePath();
        String low = f.getName().toLowerCase(Locale.US);
        boolean cyl = low.endsWith(".cyl");
        String dir = f.getParent() == null ? "" : f.getParent();
        long folderId = folderIdOf(dir);
        String title = f.getName();
        int dot = title.lastIndexOf('.');
        if (dot > 0) title = title.substring(0, dot);
        String artist = "未知";
        String album = new File(dir).getName();
        if (album == null || album.length() == 0) album = cyl ? "CYL" : "CYR";
        String albumArtist = "";
        String composer = "";
        String genre = "";
        int year = 0, track = 0, disc = 0;
        long dur = 0;
        String artwork = null;
        boolean hasLyrics = false;

        try {
            Map<String, String> tags = CyrTag.read(path);
            if (tags != null) {
                String v = tags.get("TITLE");
                if (v != null && v.length() > 0) title = v;
                v = tags.get("ARTIST");
                if (v != null && v.length() > 0) artist = v;
                v = tags.get("ALBUM");
                if (v != null && v.length() > 0) album = v;
                v = tags.get("ALBUMARTIST");
                if (v != null) albumArtist = v;
                v = tags.get("COMPOSER");
                if (v != null) composer = v;
                v = tags.get("GENRE");
                if (v != null) genre = v;
                year = parseInt(tags.get("DATE"), 0);
                if (year <= 0) year = parseInt(tags.get("YEAR"), 0);
                track = parseInt(tags.get("TRACKNUMBER"), 0);
                disc = parseInt(tags.get("DISCNUMBER"), 0);
                hasLyrics = CyrTag.lyricsFor(path) != null;
                try {
                    File cv = CyrTag.coverFile(AppCtxProvider.app(), path);
                    if (cv != null) artwork = cv.getAbsolutePath();
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "tag read failed: " + path, t);
        }

        if (cyl) {
            dur = cylDuration(f);
        } else {
            dur = cyrDuration(f);
        }

        long id = 0x3000000000L + (Math.abs(path.hashCode()) % 0x0FFFFFFFL);
        if (id == 0) id = 1;
        String uri = Uri.fromFile(f).toString();
        String spec = null;
        try {
            spec = CyrFmt.specOf(path);
        } catch (Throwable ignored) {
        }
        try {
            CyrFmt.put(path, spec == null ? (cyl ? "CYL" : "CYR") : spec);
        } catch (Throwable ignored) {
        }

        long mtime;
        try {
            mtime = f.lastModified();
        } catch (Throwable t) {
            mtime = 0L;
        }
        return new SongEntity(id, uri, path, folderId, title, artist, album,
                albumArtist, composer, genre, year, track, disc, dur, f.length(), mtime,
                artwork, hasLyrics, 0, 0, 0L, mtime);
    }

    private static int parseInt(String s, int def) {
        try {
            if (s == null) return def;
            String t = s.trim();
            int i = 0;
            while (i < t.length() && Character.isDigit(t.charAt(i))) i++;
            return i == 0 ? def : Integer.parseInt(t.substring(0, i));
        } catch (Throwable ignored) {
            return def;
        }
    }

    private static java.lang.reflect.Method FOLDER_ID;
    private static Object FOLDER_COMP;

    /** MediaScanner 是 Kotlin object + companion，Java 里字段名与内部类同名，只能反射取。 */
    private static long folderIdOf(String dir) {
        try {
            if (FOLDER_ID == null) {
                FOLDER_COMP = MediaScanner.class.getField("Companion").get(null);
                FOLDER_ID = FOLDER_COMP.getClass().getMethod("folderIdOf", String.class);
            }
            Object v = FOLDER_ID.invoke(FOLDER_COMP, dir);
            return v instanceof Long ? (Long) v : 0L;
        } catch (Throwable t) {
            return 0L;
        }
    }

    private static long cylDuration(File f) {
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            byte[] h = new byte[64];
            if (r.read(h) < 64) return 0;
            int rate = CyrFmt.le32(h, 12);
            long total = CyrFmt.le64(h, 16);
            if (rate <= 0 || total <= 0) return 0;
            return total * 1000L / rate;
        } catch (Throwable t) {
            return 0;
        }
    }

    private static long cyrDuration(File f) {
        try (RandomAccessFile r = new RandomAccessFile(f, "r")) {
            byte[] h = new byte[48];
            if (r.read(h) < 48) return 0;
            int ver = CyrFmt.le16(h, 4);
            int rate, samples;
            if (ver == 2) {
                rate = CyrFmt.le32(h, 10);
                samples = CyrFmt.le32(h, 26);
            } else {
                rate = CyrFmt.le32(h, 8);
                samples = CyrFmt.le32(h, 28);
            }
            if (rate <= 0 || samples <= 0) return 0;
            int ch = ver == 2 ? CyrFmt.le16(h, 14) : CyrFmt.le16(h, 12);
            if (ch < 1) ch = 1;
            return (long) samples / ch * 1000L / rate;
        } catch (Throwable t) {
            return 0;
        }
    }
}
