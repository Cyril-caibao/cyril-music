package com.cyril.app;

import android.app.Activity;
import android.graphics.Color;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/** 在 CYR 主界面放一个常驻入口，不再只靠长按“多轨”。 */
public final class CyrEditorEntry {

    private CyrEditorEntry() {
    }

    public static void attach(Activity a) {
        if (a == null) return;
        try {
            int id = a.getResources().getIdentifier("cardActions", "id", a.getPackageName());
            View v = a.findViewById(id);
            if (!(v instanceof LinearLayout)) return;
            LinearLayout parent = (LinearLayout) v;
            Button b = new Button(a);
            b.setText("打开轻量 CYL 编辑器（多轨 / 3D / 动态 EQ）");
            b.setTextSize(12);
            b.setTextColor(Color.parseColor("#9BE0C8"));
            b.setBackgroundColor(Color.TRANSPARENT);
            b.setAllCaps(false);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = dp(a, 2);
            parent.addView(b, 0, lp);
            b.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View view) {
                    CyrEditor.open(a);
                }
            });
            // 4.0.61：CUE 分轨播放/导入 + CUESHEET / APPLICATION 写入入口
            Button cue = new Button(a);
            cue.setText("CYL 工具：CUE 分轨播放 / 导入 · CUESHEET / APPLICATION 写入");
            cue.setTextSize(12);
            cue.setTextColor(Color.parseColor("#9BD8FF"));
            cue.setBackgroundColor(Color.TRANSPARENT);
            cue.setAllCaps(false);
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            clp.topMargin = dp(a, 2);
            parent.addView(cue, 1, clp);
            cue.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View view) {
                    CyrCueTool.open(a);
                }
            });
        } catch (Throwable ignored) {
        }
    }

    private static int dp(Activity a, int v) {
        return (int) (v * a.getResources().getDisplayMetrics().density + 0.5f);
    }
}
