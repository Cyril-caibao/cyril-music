package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import org.json.JSONArray;

/**
 * 记录专业编辑器里“最近一次导入的 CYL”。
 * 导入器会把源文件复制到 cache 作为可解码副本；这里同时保存原始 URI / 可用直路径，
 * 让 3D/EQ 面板能直接识别当前 CYL，并在写入后同步回原始文件。
 */
final class CylTarget {
    private static final String PREFS = "cyril_current_cyl";
    private static final String K_URI = "uri";
    private static final String K_PATH = "path";
    private static final String K_DIRECT = "direct";
    private static final String K_MIRROR = "mirror";
    private static final String K_NAME = "name";
    private static final String K_TIME = "time";
    private static final String K_BUFFERS = "buffers";

    private CylTarget() {
    }

    static final class Info {
        String uri;
        String path;
        String direct;
        String mirror;
        String name;
        long time;
        List<String> buffers = new ArrayList<>();

        String readablePath() {
            if (direct != null) {
                File f = new File(direct);
                if (f.isFile()) return direct;
            }
            if (path != null) {
                File f = new File(path);
                if (f.isFile()) return path;
            }
            if (mirror != null) {
                File f = new File(mirror);
                if (f.isFile()) return mirror;
            }
            return null;
        }

        String display() {
            if (name != null && name.trim().length() > 0) return name.trim();
            String p = readablePath();
            return p == null ? "CYL" : baseName(p);
        }

        boolean matches(String file) {
            if (file == null) return false;
            String c = canon(file);
            for (String s : new String[]{direct, path, mirror}) {
                if (s != null && c.equals(canon(s))) return true;
            }
            return false;
        }
    }

    /** DawImport 复制完文件后调用：只有真正的 CYL1 文件才登记为当前 CYL。 */
    static synchronized void setFromImport(Context ctx, Uri uri, File copy, String displayName) {
        if (ctx == null || copy == null || !copy.isFile()) return;
        if (!isCylFile(copy, displayName)) return;
        Info in = new Info();
        in.uri = uri == null ? null : uri.toString();
        in.mirror = copy.getAbsolutePath();
        in.path = in.mirror;
        in.direct = resolveDirectPath(ctx, uri);
        if (in.direct != null && new File(in.direct).isFile()) {
            in.path = in.direct;
        } else {
            in.direct = null;
        }
        String nm = displayName == null ? "" : displayName.trim();
        if (nm.length() == 0) nm = baseName(in.direct != null ? in.direct : in.mirror);
        in.name = nm;
        in.time = System.currentTimeMillis();
        in.buffers = new ArrayList<>();
        save(ctx, in);
        CyrEditorDsp.clearOriginals(ctx);
        String rp = in.readablePath();
        if (rp != null) DspButton.setCylPath(rp);
        DspButton.onCylImported();
    }

    static synchronized Info current(Context ctx) {
        if (ctx == null) return null;
        try {
            SharedPreferences p = ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            String path = p.getString(K_PATH, null);
            String mirror = p.getString(K_MIRROR, null);
            String direct = p.getString(K_DIRECT, null);
            if (path == null && mirror == null && direct == null) return null;
            Info in = new Info();
            in.uri = p.getString(K_URI, null);
            in.path = path;
            in.mirror = mirror;
            in.direct = direct;
            in.name = p.getString(K_NAME, null);
            in.time = p.getLong(K_TIME, 0L);
            in.buffers = parseBuffers(p.getString(K_BUFFERS, null));
            return in.readablePath() == null ? null : in;
        } catch (Throwable ignored) {
            return null;
        }
    }

    static String readablePath(Context ctx) {
        Info in = current(ctx);
        return in == null ? null : in.readablePath();
    }

    static String displayName(Context ctx) {
        Info in = current(ctx);
        return in == null ? null : in.display();
    }

    static boolean matches(Context ctx, String path) {
        Info in = current(ctx);
        return in != null && in.matches(path);
    }

    private static void save(Context ctx, Info in) {
        try {
            SharedPreferences.Editor e = ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit();
            e.putString(K_URI, in.uri);
            e.putString(K_PATH, in.path);
            e.putString(K_DIRECT, in.direct);
            e.putString(K_MIRROR, in.mirror);
            e.putString(K_NAME, in.name);
            e.putLong(K_TIME, in.time);
            e.putString(K_BUFFERS, buffersJson(in.buffers));
            e.apply();
        } catch (Throwable ignored) {
        }
    }

    /** DawImport 给当前 CYL 建好每条轨道的 PcmBuffer 后调用，记录 bufferId。 */
    static synchronized void addImportedBuffer(String id) {
        if (id == null || id.length() == 0) return;
        try {
            Context ctx = AppCtxProvider.app();
            if (ctx == null) return;
            SharedPreferences p = ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            List<String> list = parseBuffers(p.getString(K_BUFFERS, null));
            if (!list.contains(id)) list.add(id);
            p.edit().putString(K_BUFFERS, buffersJson(list)).apply();
            DspButton.onCylImported();
        } catch (Throwable ignored) {
        }
    }

    static synchronized void setBuffers(Context ctx, List<String> ids) {
        if (ctx == null) return;
        try {
            SharedPreferences p = ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            p.edit().putString(K_BUFFERS, buffersJson(ids)).apply();
            DspButton.onCylImported();
        } catch (Throwable ignored) {
        }
    }

    private static List<String> parseBuffers(String s) {
        List<String> out = new ArrayList<>();
        if (s == null || s.length() == 0) return out;
        try {
            JSONArray a = new JSONArray(s);
            for (int i = 0; i < a.length(); i++) {
                String id = a.optString(i, null);
                if (id != null && id.length() > 0 && !out.contains(id)) out.add(id);
            }
        } catch (Throwable ignored) {
        }
        return out;
    }

    private static String buffersJson(List<String> ids) {
        JSONArray a = new JSONArray();
        if (ids != null) {
            for (String id : ids) {
                if (id != null && id.length() > 0) a.put(id);
            }
        }
        return a.toString();
    }

    /** 写回当前导入的 CYL：能直写原路径就直写，否则写缓存镜像再回写原 URI。 */
    static void writeInto(Context ctx, CyrDspCfg cfg, CyrDspTag.Progress cb) throws Exception {
        Info in = current(ctx);
        if (in == null) throw new Exception("当前没有已导入的 CYL");
        File direct = in.direct == null ? null : new File(in.direct);
        File mirror = in.mirror == null ? null : new File(in.mirror);
        boolean directWritable = direct != null && direct.isFile() && direct.canWrite()
                && (direct.getParentFile() == null || direct.getParentFile().canWrite());
        if (directWritable) {
            if (cb != null) cb.onStep("写入当前 CYL：" + in.display(), 5);
            CyrDspTag.writeInto(direct, cfg, cb);
            if (mirror != null && mirror.isFile()) {
                try { copyFile(direct, mirror); } catch (Throwable ignored) { }
            }
            in.path = direct.getAbsolutePath();
            save(ctx, in);
            return;
        }
        File work = mirror;
        if (work == null || !work.isFile()) {
            String rp = in.readablePath();
            if (rp != null) work = new File(rp);
        }
        if (work == null || !work.isFile()) throw new Exception("找不到当前导入的 CYL 文件");
        if (cb != null) cb.onStep("写入当前 CYL：" + in.display(), 5);
        CyrDspTag.writeInto(work, cfg, cb);

        Uri uri = null;
        if (in.uri != null) {
            try { uri = Uri.parse(in.uri); } catch (Throwable ignored) { }
        }
        if (uri != null && !"file".equalsIgnoreCase(uri.getScheme())) {
            if (cb != null) cb.onStep("同步回原 CYL 文件…", 96);
            pushToUri(ctx, uri, work);
        } else if (direct != null && direct.isFile() && !directWritable) {
            throw new Exception("没有写入该 CYL 所在位置的权限");
        }
        in.mirror = work.getAbsolutePath();
        if (in.path == null || new File(in.path).getAbsolutePath().equals(work.getAbsolutePath())) {
            in.path = work.getAbsolutePath();
        }
        save(ctx, in);
    }

    private static void pushToUri(Context ctx, Uri uri, File src) throws Exception {
        OutputStream out = null;
        Throwable last = null;
        for (String mode : new String[]{"wt", "w", "rwt"}) {
            try {
                out = ctx.getContentResolver().openOutputStream(uri, mode);
                if (out != null) break;
            } catch (Throwable t) {
                last = t;
            }
        }
        if (out == null) {
            throw new Exception("无法写回原 CYL 文件" + (last == null || last.getMessage() == null ? "" : "：" + last.getMessage()));
        }
        try (InputStream in = new FileInputStream(src)) {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            out.flush();
        } finally {
            try { out.close(); } catch (Throwable ignored) { }
        }
    }

    private static void copyFile(File from, File to) throws Exception {
        try (InputStream in = new FileInputStream(from); OutputStream out = new FileOutputStream(to)) {
            byte[] buf = new byte[1 << 16];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        }
    }

    private static boolean isCylFile(File f, String displayName) {
        try (InputStream in = new FileInputStream(f)) {
            byte[] h = new byte[4];
            int n = in.read(h);
            if (n == 4) {
                String s = new String(h, "ISO-8859-1");
                if ("CYL1".equals(s)) return true;
                if ("CYR1".equals(s)) return false;
            }
        } catch (Throwable ignored) {
        }
        String nm = displayName == null ? "" : displayName.toLowerCase(Locale.ROOT);
        return nm.endsWith(".cyl");
    }

    private static String resolveDirectPath(Context ctx, Uri uri) {
        if (ctx == null || uri == null) return null;
        try {
            if ("file".equalsIgnoreCase(uri.getScheme())) {
                String p = uri.getPath();
                return p != null && new File(p).isFile() ? p : null;
            }
            try {
                Cursor c = ctx.getContentResolver().query(uri, new String[]{"_data"}, null, null, null);
                if (c != null) {
                    try {
                        if (c.moveToFirst()) {
                            String p = c.getString(0);
                            if (p != null && new File(p).isFile()) return p;
                        }
                    } finally {
                        c.close();
                    }
                }
            } catch (Throwable ignored) {
            }
            String enc = uri.getEncodedPath();
            if (enc == null) return null;
            String s = Uri.decode(enc);
            int idx = s.lastIndexOf("/document/");
            if (idx < 0) return null;
            String doc = s.substring(idx + "/document/".length());
            int slash = doc.indexOf('/');
            String id = slash > 0 ? doc.substring(0, slash) : doc;
            // 常见 SAF document id: primary:Music/a.cyl / 1234-5678:Music/a.cyl / raw:/...
            int colon = id.indexOf(':');
            if (colon > 0) {
                String vol = id.substring(0, colon);
                String rel = Uri.decode(doc.substring(colon + 1));
                String base;
                if ("primary".equalsIgnoreCase(vol)) {
                    base = Environment.getExternalStorageDirectory().getAbsolutePath();
                } else if ("raw".equalsIgnoreCase(vol)) {
                    return new File(rel).isFile() ? rel : null;
                } else {
                    base = "/storage/" + vol;
                }
                File f = new File(base, rel);
                if (f.isFile()) return f.getAbsolutePath();
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static String canon(String p) {
        try {
            return new File(p).getCanonicalPath();
        } catch (Throwable ignored) {
            return new File(p).getAbsolutePath();
        }
    }

    private static String baseName(String p) {
        if (p == null) return "CYL";
        String s = p.replace('\\', '/');
        int i = s.lastIndexOf('/');
        return i >= 0 ? s.substring(i + 1) : s;
    }
}