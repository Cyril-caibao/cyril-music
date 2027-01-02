package com.cyril.app;

import android.app.AlertDialog;
import android.content.Context;
import android.util.TypedValue;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.1.4：设置页「播放页唱片机」弹窗：
 * 样式（关闭 / 黑胶唱片机）、播放旋转、唱臂、星光、旋转速度（25%~200%）均可调。
 */
public final class CyrVinylSettingsClick implements Function0<Unit> {
    private static final int ID_OFF = 3100;
    private static final int ID_VINYL = 3101;

    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    @Override
    public Unit invoke() {
        final Context ctx = CyrActivityRef.context();
        if (ctx == null) return Unit.INSTANCE;
        try {
            final int curStyle = CyrVinylPrefs.getStyle(ctx);
            final boolean curRotate = CyrVinylPrefs.getRotate(ctx);
            final boolean curArm = CyrVinylPrefs.getArm(ctx);
            final boolean curSparkle = CyrVinylPrefs.getSparkle(ctx);
            final int curSpeed = CyrVinylPrefs.getSpeed(ctx);

            LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            root.setPadding(dp(ctx, 22), dp(ctx, 4), dp(ctx, 22), dp(ctx, 4));

            TextView msg = new TextView(ctx);
            msg.setText("把播放页中央封面改成黑胶唱片机：大黑胶唱片、中央圆形专辑封面、同心沟槽高光、星光点缀与右侧唱臂/唱针。播放时唱片旋转、唱臂落在唱片上；暂停时唱臂抬起。也可随时关闭，恢复以前版本的播放界面（普通方形封面）；设置页「黑胶唱片主题」按钮开关也可直接切换。");
            msg.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            msg.setTextColor(0xFFD9D9D9);
            msg.setLineSpacing(dp(ctx, 3), 1f);
            root.addView(msg, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final RadioGroup rg = new RadioGroup(ctx);
            rg.setOrientation(RadioGroup.VERTICAL);
            String[] labels = new String[]{"关闭（恢复以前版本的播放界面，普通方形封面）", "开启（黑胶唱片机）"};
            for (int i = 0; i < labels.length; i++) {
                RadioButton rb = new RadioButton(ctx);
                rb.setId(ID_OFF + i);
                rb.setText(labels[i]);
                rb.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.5f);
                rb.setTextColor(0xFFFFFFFF);
                rb.setPadding(dp(ctx, 2), dp(ctx, 10), 0, dp(ctx, 10));
                rg.addView(rb, new RadioGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
            rg.check(curStyle == CyrVinylPrefs.STYLE_VINYL ? ID_VINYL : ID_OFF);
            LinearLayout.LayoutParams rgLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rgLp.topMargin = dp(ctx, 8);
            root.addView(rg, rgLp);
            rg.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
                @Override public void onCheckedChanged(RadioGroup group, int checkedId) {
                    boolean on = checkedId == ID_VINYL;
                    CyrVinylUi.setEnabledState(on);
                    Toast.makeText(ctx, on ? "已开启黑胶唱片主题：播放页显示黑胶唱片机"
                                    : "已关闭黑胶唱片主题：已恢复以前版本的播放界面",
                            Toast.LENGTH_SHORT).show();
                }
            });

            final CheckBox cbRotate = new CheckBox(ctx);
            cbRotate.setText("播放时旋转唱片");
            cbRotate.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f);
            cbRotate.setTextColor(0xFFFFFFFF);
            cbRotate.setChecked(curRotate);
            cbRotate.setPadding(dp(ctx, 2), dp(ctx, 8), 0, dp(ctx, 8));
            cbRotate.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
                @Override public void onCheckedChanged(android.widget.CompoundButton buttonView, boolean isChecked) {
                    CyrVinylPrefs.setRotate(ctx, isChecked);
                }
            });
            root.addView(cbRotate, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final CheckBox cbArm = new CheckBox(ctx);
            cbArm.setText("显示唱臂与底座");
            cbArm.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f);
            cbArm.setTextColor(0xFFFFFFFF);
            cbArm.setChecked(curArm);
            cbArm.setPadding(dp(ctx, 2), dp(ctx, 8), 0, dp(ctx, 8));
            cbArm.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
                @Override public void onCheckedChanged(android.widget.CompoundButton buttonView, boolean isChecked) {
                    CyrVinylPrefs.setArm(ctx, isChecked);
                }
            });
            root.addView(cbArm, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final CheckBox cbSparkle = new CheckBox(ctx);
            cbSparkle.setText("显示唱片星光");
            cbSparkle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f);
            cbSparkle.setTextColor(0xFFFFFFFF);
            cbSparkle.setChecked(curSparkle);
            cbSparkle.setPadding(dp(ctx, 2), dp(ctx, 8), 0, dp(ctx, 8));
            cbSparkle.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
                @Override public void onCheckedChanged(android.widget.CompoundButton buttonView, boolean isChecked) {
                    CyrVinylPrefs.setSparkle(ctx, isChecked);
                }
            });
            root.addView(cbSparkle, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final TextView speedLabel = new TextView(ctx);
            speedLabel.setText("旋转速度：" + curSpeed + "%");
            speedLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.5f);
            speedLabel.setTextColor(0xFFFFFFFF);
            LinearLayout.LayoutParams spLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            spLp.topMargin = dp(ctx, 12);
            root.addView(speedLabel, spLp);

            TextView speedHint = new TextView(ctx);
            speedHint.setText("25% 慢速 ~ 200% 快速（默认 100%），仅在开启「播放时旋转唱片」时生效");
            speedHint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
            speedHint.setTextColor(0xFFB8B8B8);
            speedHint.setLineSpacing(dp(ctx, 2), 1f);
            root.addView(speedHint, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            SeekBar sb = new SeekBar(ctx);
            sb.setMax(175);
            sb.setProgress(Math.max(0, Math.min(175, curSpeed - 25)));
            sb.setPadding(dp(ctx, 4), dp(ctx, 8), dp(ctx, 4), dp(ctx, 8));
            sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override public void onProgressChanged(SeekBar seekBar, int progress, boolean fromUser) {
                    int v = progress + 25;
                    speedLabel.setText("旋转速度：" + v + "%");
                    if (fromUser) CyrVinylPrefs.setSpeed(ctx, v);
                }

                @Override public void onStartTrackingTouch(SeekBar seekBar) { }

                @Override public void onStopTrackingTouch(SeekBar seekBar) { }
            });
            root.addView(sb, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            AlertDialog.Builder b = new AlertDialog.Builder(ctx);
            b.setTitle("播放页唱片机");
            b.setView(root);
            b.setPositiveButton("完成", null);
            b.show();
        } catch (Throwable t) {
            Toast.makeText(ctx, "无法打开唱片机设置", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}