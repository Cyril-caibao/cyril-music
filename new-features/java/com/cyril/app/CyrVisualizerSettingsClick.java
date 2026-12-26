package com.cyril.app;

import android.app.AlertDialog;
import android.content.Context;
import android.util.TypedValue;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.0.68：设置页「音频可视化」入口 → 自定义弹窗（关闭 / 绿到红 / 浅蓝到深蓝 + 电平透明度滑条）。
 * 可视化直接读取播放器解码出的 PCM，不需要录音权限，也不会再触发权限申请。
 */
public final class CyrVisualizerSettingsClick implements Function0<Unit> {
    private static final int ID_BASE = 2000;

    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    @Override
    public Unit invoke() {
        final Context ctx = CyrActivityRef.context();
        if (ctx == null) return Unit.INSTANCE;
        try {
            final int cur = CyrVisualizerPrefs.getMode(ctx);
            final int curAlpha = CyrVisualizerPrefs.getAlpha(ctx);

            LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            int padH = dp(ctx, 22);
            int padV = dp(ctx, 4);
            root.setPadding(padH, padV, padH, padV);

            TextView msg = new TextView(ctx);
            msg.setText("在播放页下方显示实时频谱。直接读取本机播放器解码出的音频数据，不需要录音权限，也不会保存任何声音。");
            msg.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            msg.setTextColor(0xFFD9D9D9);
            msg.setLineSpacing(dp(ctx, 3), 1f);
            root.addView(msg, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final RadioGroup rg = new RadioGroup(ctx);
            rg.setOrientation(RadioGroup.VERTICAL);
            String[] labels = new String[]{
                    "关闭",
                    "绿到红渐变",
                    "浅蓝到深蓝渐变"
            };
            for (int i = 0; i < labels.length; i++) {
                RadioButton rb = new RadioButton(ctx);
                rb.setId(ID_BASE + i);
                rb.setText(labels[i]);
                rb.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.5f);
                rb.setTextColor(0xFFFFFFFF);
                rb.setPadding(dp(ctx, 2), dp(ctx, 10), 0, dp(ctx, 10));
                rg.addView(rb, new RadioGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
            rg.check(ID_BASE + cur);
            LinearLayout.LayoutParams rgLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rgLp.topMargin = dp(ctx, 8);
            root.addView(rg, rgLp);

            // 4.0.68：电平透明度调节（0% 完全透明，100% 完全不透明）
            final TextView alphaLabel = new TextView(ctx);
            alphaLabel.setText("电平透明度：" + curAlpha + "%");
            alphaLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.5f);
            alphaLabel.setTextColor(0xFFFFFFFF);
            LinearLayout.LayoutParams alphaLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            alphaLp.topMargin = dp(ctx, 12);
            root.addView(alphaLabel, alphaLp);

            TextView alphaHint = new TextView(ctx);
            alphaHint.setText("100% 完全不透明；数值越低越透明（0% 完全透明）");
            alphaHint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
            alphaHint.setTextColor(0xFFB8B8B8);
            alphaHint.setLineSpacing(dp(ctx, 2), 1f);
            root.addView(alphaHint, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            SeekBar sb = new SeekBar(ctx);
            sb.setMax(100);
            sb.setProgress(curAlpha);
            sb.setPadding(dp(ctx, 4), dp(ctx, 8), dp(ctx, 4), dp(ctx, 8));
            sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                    if (progress < 0) progress = 0;
                    if (progress > 100) progress = 100;
                    alphaLabel.setText("电平透明度：" + progress + "%");
                    if (fromUser) CyrVisualizerPrefs.setAlpha(ctx, progress);
                }

                @Override public void onStartTrackingTouch(SeekBar seekBar) { }

                @Override public void onStopTrackingTouch(SeekBar seekBar) { }
            });
            root.addView(sb, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            AlertDialog.Builder b = new AlertDialog.Builder(ctx);
            b.setTitle("音频可视化");
            b.setView(root);
            b.setPositiveButton("完成", null);
            final AlertDialog dlg = b.create();

            for (int i = 0; i < labels.length; i++) {
                final int which = i;
                RadioButton rb = (RadioButton) rg.getChildAt(i);
                rb.setOnClickListener(new android.view.View.OnClickListener() {
                    @Override public void onClick(android.view.View v) {
                        CyrVisualizerPrefs.setMode(ctx, which);
                        Toast.makeText(ctx, "音频可视化：" + CyrVisualizerPrefs.label(which), Toast.LENGTH_SHORT).show();
                    }
                });
            }
            dlg.show();
        } catch (Throwable t) {
            Toast.makeText(ctx, "无法打开音频可视化设置", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}