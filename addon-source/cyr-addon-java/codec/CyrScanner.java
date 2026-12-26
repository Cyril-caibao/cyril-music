package com.cyril.codec;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.provider.MediaStore;
import android.webkit.MimeTypeMap;

import java.io.File;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/** 查找设备上的 .cyr 文件：MediaStore 索引、全盘目录遍历、SAF 目录树。 */
public final class CyrScanner {

    public static final class Item {
        public final Uri uri;
        public final String name;
        public final long size;
        public final long modified;

        public Item(Uri uri, String name, long size, long modified) {
            this.uri = uri;
            this.name = name;
            this.size = size;
            this.modified = modified;
        }

        public String sub() {
            return human(size) + "  ·  " + name;
        }
    }

    public interface Progress {
        void onProgress(int found, String path);
    }

    /** 边扫边回调，用于列表实时出结果。 */
    public interface OnFound {
        void onFound(Item it);
    }

    /** 让调用方随时中止扫描，不阻塞其他操作。 */
    public interface Stop {
        boolean stopped();
    }

    private CyrScanner() {}

    private static boolean isCyr(String name) {
        return name != null && name.toLowerCase(Locale.US).endsWith(".cyr");
    }

    public static String human(long b) {
        if (b < 1024) return b + " B";
        if (b < 1024 * 1024) return String.format(Locale.US, "%.1f KB", b / 1024.0);
        return String.format(Locale.US, "%.1f MB", b / 1048576.0);
    }

    /** MediaStore 索引里的 .cyr（Android 10 及以下全盘可见；11+ 只能看到本应用或其他应用主动登记的条目）。 */
    public static List<Item> scanMediaStore(Context ctx) {
        List<Item> out = new ArrayList<>();
        Uri base = MediaStore.Files.getContentUri("external");
        String[] proj = {MediaStore.Files.FileColumns._ID, MediaStore.Files.FileColumns.DISPLAY_NAME,
                MediaStore.Files.FileColumns.SIZE, MediaStore.Files.FileColumns.DATE_MODIFIED};
        try (Cursor c = ctx.getContentResolver().query(base, proj,
                MediaStore.Files.FileColumns.DISPLAY_NAME + " LIKE ?", new String[]{"%.cyr"},
                MediaStore.Files.FileColumns.DATE_MODIFIED + " DESC")) {
            if (c != null) {
                while (c.moveToNext()) {
                    String name = c.getString(1);
                    if (!isCyr(name)) continue;
                    long id = c.getLong(0);
                    out.add(new Item(Uri.withAppendedPath(base, String.valueOf(id)), name, c.getLong(2), c.getLong(3)));
                }
            }
        } catch (Exception ignored) {
        }
        return out;
    }

    /**
     * 递归遍历目录（需要 MANAGE_EXTERNAL_STORAGE 或读存储权限）。
     * 跳过隐藏目录、Android/ 与 obb/，最多扫 maxFiles 个文件。
     */
    public static List<Item> scanDirectory(File root, int maxFiles, Progress p) {
        return scanDirectory(root, maxFiles, p, null, null);
    }

    /**
     * 递归遍历目录（需要 MANAGE_EXTERNAL_STORAGE 或读存储权限）。
     * 跳过隐藏目录、Android/ 与 obb/，最多扫 maxFiles 个文件。
     * found 每命中一个就回调，stop 返回 true 时立刻收工。
     */
    public static List<Item> scanDirectory(File root, int maxFiles, Progress p, OnFound found, Stop stop) {
        List<Item> out = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        ArrayDeque<File> queue = new ArrayDeque<>();
        if (root != null && root.exists()) queue.add(root);
        int files = 0;
        while (!queue.isEmpty() && files < maxFiles) {
            if (stop != null && stop.stopped()) break;
            File d = queue.poll();
            File[] list = d.listFiles();
            if (list == null) continue;
            for (File f : list) {
                if (files >= maxFiles) break;
                if (stop != null && stop.stopped()) break;
                String n = f.getName();
                if (n.startsWith(".")) continue;
                if (f.isDirectory()) {
                    if (n.equalsIgnoreCase("Android") || n.equalsIgnoreCase("obb") || n.equalsIgnoreCase("LOST.DIR")) continue;
                    queue.add(f);
                } else {
                    files++;
                    if (isCyr(n)) {
                        String path = f.getAbsolutePath();
                        if (seen.add(path)) {
                            Item it = new Item(Uri.fromFile(f), n, f.length(), f.lastModified());
                            out.add(it);
                            if (p != null) p.onProgress(out.size(), path);
                            if (found != null) found.onFound(it);
                        }
                    }
                }
            }
        }
        return out;
    }

    /** SAF 目录树扫描（用户在系统选择器里授权一个文件夹，可持久化）。 */
    public static List<Item> scanTree(Context ctx, Uri treeUri, Progress p) {
        return scanTree(ctx, treeUri, p, null, null);
    }

    /** SAF 目录树扫描（用户在系统选择器里授权一个文件夹，可持久化）。 */
    public static List<Item> scanTree(Context ctx, Uri treeUri, Progress p, OnFound found, Stop stop) {
        List<Item> out = new ArrayList<>();
        ContentResolver cr = ctx.getContentResolver();
        ArrayDeque<String> dirs = new ArrayDeque<>();
        try {
            dirs.add(DocumentsContract.getTreeDocumentId(treeUri));
        } catch (Exception e) {
            return out;
        }
        int guard = 0;
        while (!dirs.isEmpty() && guard++ < 4000) {
            if (stop != null && stop.stopped()) break;
            String docId = dirs.poll();
            Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(treeUri, docId);
            String[] proj = {DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                    DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                    DocumentsContract.Document.COLUMN_MIME_TYPE,
                    DocumentsContract.Document.COLUMN_SIZE,
                    DocumentsContract.Document.COLUMN_LAST_MODIFIED};
            try (Cursor c = cr.query(children, proj, null, null, null)) {
                if (c == null) continue;
                while (c.moveToNext()) {
                    String id = c.getString(0);
                    String name = c.getString(1);
                    String mime = c.getString(2);
                    long size = c.isNull(3) ? 0 : c.getLong(3);
                    long mod = c.isNull(4) ? 0 : c.getLong(4);
                    if (DocumentsContract.Document.MIME_TYPE_DIR.equals(mime)) {
                        dirs.add(id);
                    } else if (isCyr(name)) {
                        Item it = new Item(DocumentsContract.buildDocumentUriUsingTree(treeUri, id), name, size, mod);
                        out.add(it);
                        if (p != null) p.onProgress(out.size(), name);
                        if (found != null) found.onFound(it);
                    }
                }
            } catch (Exception ignored) {
            }
        }
        return out;
    }

    /** 常见可扫目录（外部存储根）。 */
    public static File externalRoot() {
        File f = android.os.Environment.getExternalStorageDirectory();
        return f != null ? f : null;
    }

    public static String mimeOf(Uri uri) {
        String ext = MimeTypeMap.getFileExtensionFromUrl(uri.toString());
        return ext == null ? null : MimeTypeMap.getSingleton().getMimeTypeFromExtension(ext);
    }
}
