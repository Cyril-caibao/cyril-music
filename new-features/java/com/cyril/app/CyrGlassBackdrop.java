package com.cyril.app;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.view.View;
import android.view.ViewGroup;

import java.util.ArrayList;
import java.util.List;

/** 抓取当前 Activity 的真实窗口背景（不包含玻璃按钮自身），供折射采样。 */
public final class CyrGlassBackdrop {
    private CyrGlassBackdrop() { }

    public static Bitmap capture(Activity activity, List<View> hideViews) {
        View decor = activity.getWindow().getDecorView();
        int w = decor.getWidth();
        int h = decor.getHeight();
        if (w <= 0 || h <= 0) return null;
        List<View> hidden = new ArrayList<>();
        try {
            for (View v : hideViews) {
                if (v != null && v.getVisibility() == View.VISIBLE) {
                    v.setVisibility(View.INVISIBLE);
                    hidden.add(v);
                }
            }
            Bitmap b = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(b);
            decor.draw(c);
            return b;
        } catch (Throwable t) {
            return null;
        } finally {
            for (View v : hidden) v.setVisibility(View.VISIBLE);
        }
    }

    /** 将整棵视图树里的 Button 找出来（用于隐藏自身后截图）。 */
    public static void collectButtons(View root, List<View> out) {
        if (root == null) return;
        if (root instanceof android.widget.Button) out.add(root);
        if (root instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) root;
            for (int i = 0; i < g.getChildCount(); i++) collectButtons(g.getChildAt(i), out);
        }
    }
}
