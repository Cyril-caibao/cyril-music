package com.cyril.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.multitrack.app.player.data.SongEntity;

import java.util.List;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.0.85：歌曲标签编辑弹窗「编辑 AI 词」按钮。
 * 打开多行 LRC 编辑器，直接编辑离线模型保存在私有目录的 AI 歌词；
 * 保存后写回私有 LRC 与索引（标记为当前版本，自动升级扫描不会覆盖人工修改），
 * 清空保存则清除该歌曲的 AI 歌词；保存后立即刷新播放页歌词与歌词特效。
 */
public final class CyrAiLyricsEditClick implements Function0<Unit> {
    private final List<SongEntity> songs;

    public CyrAiLyricsEditClick(List<SongEntity> songs) {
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
        return new CyrAiLyricsEditClick(list);
    }

    private static void toast(final Context ctx, final String msg) {
        try {
            Handler h = new Handler(Looper.getMainLooper());
            h.post(new Runnable() {
                @Override public void run() {
                    try { Toast.makeText(ctx, msg, Toast.LENGTH_LONG).show(); } catch (Throwable ignored) { }
                }
            });
        } catch (Throwable ignored) { }
    }

    @Override public Unit invoke() {
        final Activity act = CyrActivityRef.get();
        if (act == null || act.isFinishing()) {
            Context c = CyrActivityRef.context();
            if (c != null) toast(c, "请在应用界面内编辑 AI 歌词");
            return Unit.INSTANCE;
        }
        if (songs == null || songs.isEmpty()) {
            toast(act, "没有可编辑的歌曲");
            return Unit.INSTANCE;
        }
        final Context appCtx = act.getApplicationContext();
        final SongEntity s = songs.get(0);
        if (s == null) {
            toast(act, "没有可编辑的歌曲");
            return Unit.INSTANCE;
        }
        final String path = s.getPath() == null ? "" : s.getPath();
        final String title = s.getTitle() == null ? "" : s.getTitle();
        final String artist = s.getArtist() == null ? "" : s.getArtist();
        long dur = 0L;
        try { dur = s.getDurationMs(); } catch (Throwable ignored) { }
        final long durationMs = dur;
        String existing = null;
        try { existing = CyrLyricsAiStore.readLrcText(appCtx, path, title); } catch (Throwable ignored) { }

        float d = act.getResources().getDisplayMetrics().density;
        int padH = (int) (20f * d);
        int padT = (int) (6f * d);
        int padB = (int) (4f * d);

        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(padH, padT, padH, padB);

        TextView tip = new TextView(act);
        tip.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tip.setText("歌曲：" + (title.length() > 0 ? title : "未知歌曲")
                + (artist.length() > 0 ? " - " + artist : "")
                + "\n每行格式：[mm:ss.xx]歌词内容。保存后立即同步到播放页歌词与歌词特效，"
                + "人工修改会被标记为当前版本，不会被自动重新解析覆盖。\n留空保存 = 清除该歌曲的 AI 歌词。\n"
                + (existing == null || existing.trim().length() == 0 ? "当前还没有 AI 歌词，可直接输入带时间轴的 LRC 后保存。" : "当前显示的是该歌曲已保存的 AI 歌词原文。"));
        tip.setLineSpacing(0f, 1.12f);
        box.addView(tip);

        final EditText et = new EditText(act);
        et.setGravity(Gravity.TOP | Gravity.START);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE
                | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        et.setMinLines(10);
        et.setMaxLines(16);
        et.setHorizontallyScrolling(false);
        et.setTypeface(Typeface.MONOSPACE);
        et.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        et.setHint("[00:00.00]第一句歌词…");
        et.setText(existing == null ? "" : existing);
        et.setSelection(et.getText().length());
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.topMargin = (int) (10f * d);
        et.setLayoutParams(lp);
        box.addView(et);

        final AlertDialog dialog = new AlertDialog.Builder(act)
                .setTitle("编辑 AI 歌词")
                .setView(box)
                .setNegativeButton("取消", null)
                .setPositiveButton("保存", null)
                .create();
        dialog.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override public void onShow(DialogInterface dlg) {
                try {
                    dialog.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
                } catch (Throwable ignored) { }
                Button btn = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
                if (btn == null) return;
                btn.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        final String txt = et.getText() == null ? "" : et.getText().toString();
                        final String trimmed = txt.trim();
                        if (trimmed.length() > 0) {
                            try {
                                List<CyrLyricFxLyrics.Line> parsed = CyrLyricFxLyrics.parseLrc(trimmed);
                                if (parsed == null || parsed.isEmpty()) {
                                    Toast.makeText(act, "格式无效：至少需要一行 [mm:ss.xx]歌词 的时间标签",
                                            Toast.LENGTH_LONG).show();
                                    return;
                                }
                            } catch (Throwable t) {
                                Toast.makeText(act, "格式无效：请检查 LRC 时间标签", Toast.LENGTH_LONG).show();
                                return;
                            }
                        }
                        btn.setEnabled(false);
                        btn.setText("保存中…");
                        new Thread(new Runnable() {
                            @Override public void run() {
                                boolean ok = false;
                                try {
                                    ok = CyrLyricsAiStore.saveEdited(appCtx, path, title, artist, durationMs, txt);
                                } catch (Throwable ignored) { }
                                final boolean fOk = ok;
                                new Handler(Looper.getMainLooper()).post(new Runnable() {
                                    @Override public void run() {
                                        try {
                                            if (fOk) {
                                                try { dialog.dismiss(); } catch (Throwable ignored) { }
                                                try { CyrLrcBridge.notifyAiLyricsReady(title, null); } catch (Throwable ignored) { }
                                                try {
                                                    CyrLyricFxBus.invalidateAppLyrics(CyrLyricFxBus.songId(), path);
                                                } catch (Throwable ignored) { }
                                                Toast.makeText(act, trimmed.length() == 0
                                                                ? "已清除该歌曲的 AI 歌词"
                                                                : "AI 歌词已保存，播放页与歌词特效已刷新",
                                                        Toast.LENGTH_LONG).show();
                                            } else {
                                                btn.setEnabled(true);
                                                btn.setText("保存");
                                                Toast.makeText(act, "保存失败：请检查 LRC 时间标签或重试",
                                                        Toast.LENGTH_LONG).show();
                                            }
                                        } catch (Throwable ignored) { }
                                    }
                                });
                            }
                        }, "cyr-ai-lyrics-edit-save").start();
                    }
                });
            }
        });
        try {
            dialog.show();
        } catch (Throwable t) {
            toast(act, "无法打开 AI 歌词编辑器");
        }
        return Unit.INSTANCE;
    }
}