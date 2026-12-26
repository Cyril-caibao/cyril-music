package com.cyril.app;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;

/** 在主界面右上角放一个很小的齿轮入口，点开外观设置。 */
public final class CyrGlassSettingsEntry {
    private static final String TAG = "cyr_glass_settings_entry";

    private CyrGlassSettingsEntry() { }

    public static void install(final Activity activity) {
        if (activity == null) return;
        CyrActivityRef.set(activity);
        CyrArtist.init(activity);
        View content = activity.findViewById(android.R.id.content);
        if (!(content instanceof FrameLayout)) return;
        FrameLayout frame = (FrameLayout) content;
        if (frame.findViewWithTag(TAG) != null) return;

        TextView gear = new TextView(activity);
        gear.setTag(TAG);
        gear.setText("⚙");
        gear.setTextColor(Color.WHITE);
        gear.setTextSize(16);
        gear.setGravity(Gravity.CENTER);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0x66000000);
        bg.setShape(GradientDrawable.OVAL);
        bg.setStroke(dp(activity, 1), 0x55FFFFFF);
        gear.setBackground(bg);
        gear.setContentDescription("外观设置");
        gear.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                activity.startActivity(new Intent(activity, CyrGlassSettingsActivity.class));
            }
        });
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(activity, 34), dp(activity, 34));
        lp.gravity = Gravity.TOP | Gravity.END;
        lp.topMargin = dp(activity, 10);
        lp.rightMargin = dp(activity, 78);
        frame.addView(gear, lp);
    }

    private static int dp(Activity a, float v) {
        return (int) (v * a.getResources().getDisplayMetrics().density + 0.5f);
    }
}
