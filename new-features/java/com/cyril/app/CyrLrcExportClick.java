package com.cyril.app;

import android.content.Context;
import android.widget.Toast;

import com.multitrack.app.player.data.SongEntity;

import java.util.List;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.0.74：歌曲标签编辑弹窗「导出 LRC」按钮。
 * 优先导出离线模型生成的私有歌词；没有时回退到当前已加载的同目录/全盘/内嵌歌词。
 * 导出到公共 Download/CyrilMusic 目录（Android 10+ 用 MediaStore，不修改音乐文件）。
 */
public final class CyrLrcExportClick implements Function0<Unit> {
    private final List<SongEntity> songs;

    public CyrLrcExportClick(List<SongEntity> songs) {
        this.songs = songs;
    }

    /** 供 Smali 通过 invoke-static/range 调用：传入标签弹窗 lambda（p0），反射读取其 $songs 字段。 */
    @SuppressWarnings("unchecked")
    public static Function0<Unit> make(Object lambda, Object a, Object b, Object c, Object d, Object e) {
        List<SongEntity> list = null;
        if (lambda != null) {
            try {
                java.lang.reflect.Field f = lambda.getClass().getDeclaredField("$songs");
                f.setAccessible(true);
                Object v = f.get(lambda);
                if (v instanceof List) list = (List<SongEntity>) v;
            } catch (Throwable ignored) { }
        }
        return new CyrLrcExportClick(list);
    }

    @Override public Unit invoke() {
        final Context ctx = CyrActivityRef.context();
        if (ctx == null) return Unit.INSTANCE;
        try {
            if (songs == null || songs.isEmpty()) {
                Toast.makeText(ctx, "没有可导出的歌曲", Toast.LENGTH_SHORT).show();
                return Unit.INSTANCE;
            }
            new Thread(new Runnable() {
                @Override public void run() {
                    int ok = 0, empty = 0;
                    StringBuilder lastPath = new StringBuilder();
                    for (int i = 0; i < songs.size() && i < 60; i++) {
                        SongEntity s = songs.get(i);
                        if (s == null) continue;
                        String path = s.getPath();
                        String title = s.getTitle();
                        String artist = s.getArtist();
                        String out;
                        try {
                            out = CyrLyricsAiStore.exportLrc(ctx, path, title, artist);
                        } catch (Throwable t) {
                            out = null;
                        }
                        if (out != null) {
                            ok++;
                            lastPath.setLength(0);
                            lastPath.append(out);
                        } else {
                            empty++;
                        }
                    }
                    final int fOk = ok, fEmpty = empty;
                    final String fp = lastPath.toString();
                    final String msg;
                    if (fOk == 0) {
                        msg = "没有可导出的歌词（该歌曲没有私有识别歌词，也没有同目录/内嵌歌词）";
                    } else if (fOk == 1) {
                        msg = "已导出 LRC 到 " + fp;
                    } else {
                        msg = "已导出 " + fOk + " 个 LRC 到 Download/CyrilMusic"
                                + (fEmpty > 0 ? "（" + fEmpty + " 首没有歌词）" : "");
                    }
                    try {
                        android.os.Handler h = new android.os.Handler(android.os.Looper.getMainLooper());
                        h.post(() -> Toast.makeText(ctx, msg, Toast.LENGTH_LONG).show());
                    } catch (Throwable ignored) { }
                }
            }, "cyr-lrc-export").start();
        } catch (Throwable t) {
            Toast.makeText(ctx, "导出 LRC 失败", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}
