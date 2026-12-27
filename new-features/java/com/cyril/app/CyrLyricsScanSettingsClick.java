package com.cyril.app;

import android.app.AlertDialog;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.0.72：设置页「全盘扫描歌词」入口。
 * 弹窗：开关「找不到同目录歌词时全盘扫描存储中的 .lrc」+「立即全盘扫描」按钮。
 */
public final class CyrLyricsScanSettingsClick implements Function0<Unit> {

    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    @Override public Unit invoke() {
        final Context ctx = CyrActivityRef.context();
        if (ctx == null) return Unit.INSTANCE;
        try {
            boolean cur = CyrLyricsScanPrefs.isFullScanEnabled(ctx);
            final Handler main = new Handler(Looper.getMainLooper());

            LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            int padH = dp(ctx, 22), padV = dp(ctx, 4);
            root.setPadding(padH, padV, padH, padV);

            final TextView status = new TextView(ctx);
            status.setText("歌词按每首歌自己的路径匹配，不共用固定歌词路径。顺序：① 该歌曲所在目录的 .lrc（同名/同标题/名称包含，始终优先）→ ② 全盘扫描存储中的 .lrc（需开启本选项）→ ③ 歌曲内嵌歌词。\n\n" + CyrLrcScanner.summary());
            status.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            status.setTextColor(0xFFD9D9D9);
            status.setLineSpacing(dp(ctx, 3), 1f);
            root.addView(status, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final CheckBox cb = new CheckBox(ctx);
            cb.setText("启用全盘扫描歌词文件");
            cb.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.5f);
            cb.setTextColor(0xFFFFFFFF);
            cb.setChecked(cur);
            LinearLayout.LayoutParams cbLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            cbLp.topMargin = dp(ctx, 12);
            root.addView(cb, cbLp);

            final Button scanBtn = new Button(ctx);
            scanBtn.setText("立即全盘扫描");
            scanBtn.setAllCaps(false);
            LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            btnLp.topMargin = dp(ctx, 10);
            root.addView(scanBtn, btnLp);

            final TextView hint = new TextView(ctx);
            hint.setText("全盘扫描只读取外置存储中的 .lrc 文本文件（不修改、不删除）。匹配规则：先按歌曲文件名 / 标题 / 歌手+标题精确匹配，再按文件名包含关系兜底；同一首歌有多个候选时，优先离歌曲目录最近的歌词文件。修改歌词后仍会按文件变化自动刷新。开启后请重新进入歌词页（或切歌）查看结果。");
            hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            hint.setTextColor(0xFF9A9A9A);
            hint.setLineSpacing(dp(ctx, 2), 1f);
            LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hintLp.topMargin = dp(ctx, 8);
            root.addView(hint, hintLp);

            cb.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    CyrLyricsScanPrefs.setFullScanEnabled(ctx, isChecked);
                    Toast.makeText(ctx, "全盘扫描歌词：" + (isChecked ? "已开启" : "已关闭"),
                            Toast.LENGTH_SHORT).show();
                    if (isChecked && !CyrLrcScanner.isScanning()) {
                        scanBtn.performClick();
                    }
                }
            });

            scanBtn.setOnClickListener(v -> {
                scanBtn.setEnabled(false);
                scanBtn.setText("正在扫描…");
                status.setText("正在全盘扫描外置存储中的 .lrc 歌词文件，请稍候…\n\n" + CyrLrcScanner.summary());
                new Thread(() -> {
                    final String msg = CyrLrcScanner.scanNow();
                    main.post(() -> {
                        try {
                            status.setText("歌词按每首歌自己的路径匹配。顺序：① 该歌曲所在目录 .lrc（优先）→ ② 全盘扫描 .lrc → ③ 内嵌歌词。\n\n" + msg);
                            scanBtn.setText("重新全盘扫描");
                            scanBtn.setEnabled(true);
                            Toast.makeText(ctx, msg, Toast.LENGTH_LONG).show();
                        } catch (Throwable ignored) { }
                    });
                }, "cyr-lrc-fullscan").start();
            });

            ScrollView scroll = new ScrollView(ctx);
            scroll.setFillViewport(true);
            scroll.addView(root);

            AlertDialog.Builder b = new AlertDialog.Builder(ctx);
            b.setTitle("全盘扫描歌词");
            b.setView(scroll);
            b.setPositiveButton("完成", null);
            b.create().show();
        } catch (Throwable t) {
            Toast.makeText(ctx, "无法打开全盘扫描歌词设置", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}
