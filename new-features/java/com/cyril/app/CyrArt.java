package com.cyril.app;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;

import com.multitrack.app.player.data.SongEntity;

import java.io.File;
import java.io.FileOutputStream;

/** 让 ArtRepository 能从 CYL/CYR 的内嵌标签里取封面。 */
public final class CyrArt {
    private CyrArt() {
    }

    public static boolean extract(SongEntity song, File target) {
        if (song == null || target == null) return false;
        String path = song.getPath();
        if (!CyrTag.isCyl(path) && !CyrTag.isCyr(path)) return false;
        try {
            byte[] data = CyrTag.coverBytes(path);
            if (data == null || data.length == 0) return false;
            File parent = target.getParentFile();
            if (parent != null && !parent.exists()) parent.mkdirs();
            Bitmap bm = BitmapFactory.decodeByteArray(data, 0, data.length);
            if (bm != null) {
                FileOutputStream o = new FileOutputStream(target);
                try {
                    bm.compress(Bitmap.CompressFormat.JPEG, 92, o);
                } finally {
                    try { o.close(); } catch (Throwable ignored) {}
                }
                bm.recycle();
            } else {
                FileOutputStream o = new FileOutputStream(target);
                try { o.write(data); } finally { try { o.close(); } catch (Throwable ignored) {} }
            }
            return target.exists() && target.length() > 0;
        } catch (Throwable t) {
            return false;
        }
    }
}
