package com.cyril.app;

import android.app.AlertDialog;
import android.content.Context;
import android.util.TypedValue;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * 4.0.69：设置页「歌词触发特效」入口。
 * 弹窗内提供总开关（默认开启，立即生效）与触发词示例表。
 */
public final class CyrLyricFxSettingsClick implements Function0<Unit> {

    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    @Override
    public Unit invoke() {
        final Context ctx = CyrActivityRef.context();
        if (ctx == null) return Unit.INSTANCE;
        try {
            boolean cur = CyrLyricFxPrefs.isEnabled(ctx);

            LinearLayout root = new LinearLayout(ctx);
            root.setOrientation(LinearLayout.VERTICAL);
            int padH = dp(ctx, 22);
            int padV = dp(ctx, 4);
            root.setPadding(padH, padV, padH, padV);

            final TextView status = new TextView(ctx);
            status.setText("自动识别同步歌词（同目录同名 .lrc 或歌曲内嵌歌词）。当前歌词句命中触发词时，在播放页显示对应特效；同一时间只命中歌词中最先出现的一个特效，每个特效持续 2.5 秒（含淡入淡出）。换到下一句时立即切换：下一句命中特效则交叉淡入新特效，下一句没有命中任何特效则在 0.2 秒内淡出清空，不会残留。星光为真实镜头散光；爱心/火焰/彩虹/极光/萤火均为渐变光效（非手绘）；月光为球面月盘+月海暗斑+月光束+薄云；光芒为彩色棱镜体积光束+镜头色散光晕；海浪与气泡为两个独立特效。4.2.6 新增：影子（暖光束+柔边人影投影+树影+浮尘）、日落（扁圆落日+大气光晕+底缘受光云层+海面碎金反射）、晚霞（玫瑰金/珊瑚/紫云层底缘透光+余晖光幕）；海浪随机在经典渐变海浪与真实多峰水波（Gerstner 浪脊、白色泡沫、水面碎光）之间切换。");
            status.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            status.setTextColor(0xFFD9D9D9);
            status.setLineSpacing(dp(ctx, 3), 1f);
            root.addView(status, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            final CheckBox cb = new CheckBox(ctx);
            cb.setText("启用歌词触发特效");
            cb.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15.5f);
            cb.setTextColor(0xFFFFFFFF);
            cb.setChecked(cur);
            LinearLayout.LayoutParams cbLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            cbLp.topMargin = dp(ctx, 10);
            root.addView(cb, cbLp);
            cb.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override public void onCheckedChanged(CompoundButton buttonView, boolean isChecked) {
                    CyrLyricFxPrefs.setEnabled(ctx, isChecked);
                    Toast.makeText(ctx, "歌词触发特效：" + (isChecked ? "已开启" : "已关闭"),
                            Toast.LENGTH_SHORT).show();
                }
            });

            TextView listTitle = new TextView(ctx);
            listTitle.setText("触发词与特效（共 " + CyrLyricFxKeywords.triggerCount() + " 类，每句只命中一个）");
            listTitle.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            listTitle.setTextColor(0xFFFFFFFF);
            LinearLayout.LayoutParams ltLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            ltLp.topMargin = dp(ctx, 10);
            root.addView(listTitle, ltLp);

            TextView list = new TextView(ctx);
            list.setText(CyrLyricFxKeywords.catalog());
            list.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
            list.setTextColor(0xFFB8B8B8);
            list.setLineSpacing(dp(ctx, 2), 1f);
            LinearLayout.LayoutParams listLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            listLp.topMargin = dp(ctx, 4);
            root.addView(list, listLp);

            TextView hint = new TextView(ctx);
            hint.setText("触发词支持常见别名（如 雪 / 雪花、星 / 星星、雨 / 雨滴、气泡 / 泡泡、彩虹 / 虹 / 七彩、极光 / 北极光、萤火 / 萤火虫 / 流萤）。播放页的进度条、封面与按钮不会被特效遮挡触摸；暂停或切歌时特效淡出停止。");
            hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            hint.setTextColor(0xFF9A9A9A);
            hint.setLineSpacing(dp(ctx, 2), 1f);
            LinearLayout.LayoutParams hintLp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            hintLp.topMargin = dp(ctx, 10);
            root.addView(hint, hintLp);

            ScrollView scroll = new ScrollView(ctx);
            scroll.setFillViewport(true);
            scroll.addView(root);

            AlertDialog.Builder b = new AlertDialog.Builder(ctx);
            b.setTitle("歌词触发特效");
            b.setView(scroll);
            b.setPositiveButton("完成", null);
            b.create().show();
        } catch (Throwable t) {
            Toast.makeText(ctx, "无法打开歌词特效设置", Toast.LENGTH_SHORT).show();
        }
        return Unit.INSTANCE;
    }
}