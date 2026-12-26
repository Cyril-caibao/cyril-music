package com.cyril.app;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.widget.TextView;

/** 液态玻璃的样式工厂。 */
public final class Glass {

    private Glass() {
    }

    public static float dp(Context c, float v) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, c.getResources().getDisplayMetrics());
    }

    /** 静态玻璃面板。 */
    public static Drawable pane(Context c, float radiusDp, int tint) {
        return new GlassDrawable(dp(c, radiusDp), tint, c.getResources().getDisplayMetrics().density);
    }

    /** 静态玻璃面板（带宿主 View，折射要对齐屏幕位置）。 */
    public static Drawable pane(View v, float radiusDp, int tint) {
        Context c = v.getContext();
        return new GlassDrawable(dp(c, radiusDp), tint, c.getResources().getDisplayMetrics().density, v);
    }

    /** 可按压玻璃：按下时白度 +55。 */
    public static Drawable pressable(Context c, float radiusDp, int tint) {
        return pressable(c, radiusDp, tint, null);
    }

    public static Drawable pressable(Context c, float radiusDp, int tint, View host) {
        StateListDrawable s = new StateListDrawable();
        s.addState(new int[]{android.R.attr.state_pressed},
                new GlassDrawable(dp(c, radiusDp), tint + 60, d(c), host));
        s.addState(new int[]{}, new GlassDrawable(dp(c, radiusDp), tint, d(c), host));
        return s;
    }

    /** 按钮：玻璃底 + 白字 + 按下微缩（液态手感）。 */
    public static void button(TextView v, float radiusDp, int tint, float padH, float padV) {
        Context c = v.getContext();
        v.setBackground(pressable(c, radiusDp, tint, v));
        v.setTextColor(0xFFFFFFFF);
        v.setAllCaps(false);
        v.setPadding(s(c, padH), s(c, padV), s(c, padH), s(c, padV));
        v.setMinHeight(s(c, 46));
        v.setGravity(Gravity.CENTER);
        touch(v);
    }

    /** 卡片：玻璃底 + 内边距。 */
    public static void card(View v, float radiusDp, int tint, float padDp) {
        Context c = v.getContext();
        v.setBackground(pane(v, radiusDp, tint));
        int p = s(c, padDp);
        v.setPadding(p, p, p, p);
    }

    /** 按下缩放，制造"液体"回弹。 */
    public static void touch(final View v) {
        v.setOnTouchListener((view, e) -> {
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    view.animate().scaleX(0.972f).scaleY(0.972f).setDuration(90).start();
                    break;
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    view.animate().scaleX(1f).scaleY(1f).setDuration(150).start();
                    break;
            }
            return false;
        });
    }

    private static float d(Context c) {
        return c.getResources().getDisplayMetrics().density;
    }

    private static int s(Context c, float dp) {
        return Math.round(dp(c, dp));
    }
}
