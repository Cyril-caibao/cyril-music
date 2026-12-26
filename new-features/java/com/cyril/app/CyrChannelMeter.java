package com.cyril.app;

import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.FrameLayout;

import java.lang.reflect.Method;
import java.util.Locale;

/**
 * 多声道电平表：工程存在 >2 声道片段时，直接用「全宽长条逐声道电平」
 * 覆盖专业多轨编辑器底部原有的 L/R 两条长电平（不再画独立的 CH6 小卡片）。
 *
 * 浮层精确覆盖原 Compose LevelMeterBar 槽位（TransportBar 上方 10dp、高 48dp，原槽位 46dp），
 * 不再向上扩展遮挡剪贴板按钮，也不向下压到 TransportBar：
 * 3~6 声道单列全宽长条；7~16 声道自动分两列（左列 CH1.. 右列后半），行高更高更易读。
 * 立体声工程只做 0.8s 轻量检测，不显示浮层。
 */
public final class CyrChannelMeter {

    private static final String TAG = "cyr_ch_meter";
    private static Activity attachedActivity;
    private static ChannelView attachedView;
    private static Method playheadMethod;
    private static boolean playheadLookedUp;

    private CyrChannelMeter() {
    }

    public static void attach(final Activity a) {
        if (a == null) return;
        try {
            if (attachedActivity == a && attachedView != null && attachedView.getParent() != null) return;
            detach();
            final View decor = a.getWindow().getDecorView();
            if (decor.findViewWithTag(TAG) != null) return;
            final ChannelView v = new ChannelView(a);
            v.setTag(TAG);
            v.setClickable(false);
            v.setFocusable(false);
            v.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            int width = ViewGroup.LayoutParams.MATCH_PARENT;
            int height = dp(a, 48);
            int bottomPx = bottomMarginPx(a);
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(width, height);
            lp.gravity = Gravity.BOTTOM | Gravity.START;
            lp.leftMargin = 0;
            lp.rightMargin = 0;
            lp.bottomMargin = bottomPx;
            a.addContentView(v, lp);
            attachedActivity = a;
            attachedView = v;
            v.start();
        } catch (Throwable ignored) {
        }
    }

    /** 计算电平表底边到内容父容器底边的距离：原 Compose LevelMeterBar 位于 TransportBar 上方约 10dp 处。 */
    private static int bottomMarginPx(Activity a) {
        // TransportBar 占 51dp；原电平槽位下沿在 TransportBar 上方约 10dp → 61dp
        int base = dp(a, 61);
        try {
            View decor = a.getWindow().getDecorView();
            View content = a.findViewById(android.R.id.content);
            int nav = 0;
            WindowInsets wi = decor.getRootWindowInsets();
            if (wi != null) {
                if (Build.VERSION.SDK_INT >= 30) {
                    nav = wi.getInsets(WindowInsets.Type.navigationBars()).bottom;
                } else {
                    nav = wi.getSystemWindowInsetBottom();
                }
            }
            if (content != null) {
                int[] dl = new int[2];
                int[] cl = new int[2];
                decor.getLocationOnScreen(dl);
                content.getLocationOnScreen(cl);
                int gap = (dl[1] + decor.getHeight()) - (cl[1] + content.getHeight());
                if (gap < 0) gap = 0;
                return base + Math.max(0, nav - gap);
            }
            return base + nav;
        } catch (Throwable ignored) {
            return base;
        }
    }

    public static void detach() {
        ChannelView v = attachedView;
        attachedView = null;
        attachedActivity = null;
        if (v == null) return;
        try { v.stop(); } catch (Throwable ignored) {
        }
        try {
            if (v.getParent() instanceof ViewGroup) {
                ((ViewGroup) v.getParent()).removeView(v);
            }
        } catch (Throwable ignored) {
        }
    }

    private static int engineFrame() {
        try {
            Object e = CyrFfmpeg.getEngine();
            if (e == null) return -1;
            if (!playheadLookedUp) {
                playheadLookedUp = true;
                try { playheadMethod = e.getClass().getMethod("getPlayheadFrame"); } catch (Throwable ignored) { }
            }
            if (playheadMethod == null) return -1;
            Object o = playheadMethod.invoke(e);
            return o instanceof Number ? ((Number) o).intValue() : -1;
        } catch (Throwable ignored) {
            return -1;
        }
    }

    private static int dp(Context c, float v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static final class ChannelView extends View {
        private static final long SLOW_MS = 800L;
        private static final long FAST_MS = 66L;
        private final Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint label = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint readout = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint bar = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint tick = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint border = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Handler h = new Handler(Looper.getMainLooper());
        private float[] levels = new float[0];
        private String[] names = new String[0];
        private int channels;
        private boolean running;
        private boolean fast;
        private int frameTick;
        private int lastFrame = Integer.MIN_VALUE;
        private Shader grad0, grad1;
        private int gradCols;
        private float g0L, g0R, g1L, g1R;

        private final Runnable slowTick = new Runnable() {
            @Override
            public void run() {
                if (!running) return;
                channels = CyrFfmpeg.projectChannels();
                if (channels > 2) {
                    fast = true;
                    frameTick = 0;
                    fixBottomMargin();
                    updateHeight(channels);
                    refreshNames();
                    setVisibility(View.VISIBLE);
                    h.removeCallbacks(fastTick);
                    h.post(fastTick);
                    return;
                }
                fast = false;
                levels = new float[0];
                names = new String[0];
                setVisibility(View.GONE);
                h.postDelayed(this, SLOW_MS);
            }
        };

        private final Runnable fastTick = new Runnable() {
            @Override
            public void run() {
                if (!running || !fast) return;
                frameTick++;
                if (frameTick % 10 == 0) {
                    int nowCh = CyrFfmpeg.projectChannels();
                    if (nowCh <= 2) {
                        fast = false;
                        channels = nowCh;
                        levels = new float[0];
                        names = new String[0];
                        setVisibility(View.GONE);
                        h.removeCallbacks(slowTick);
                        h.postDelayed(slowTick, SLOW_MS);
                        return;
                    }
                    if (nowCh != channels) {
                        channels = nowCh;
                        updateHeight(channels);
                    }
                    refreshNames();
                }
                int frame = engineFrame();
                if (frame != lastFrame || frameTick % 5 == 0) {
                    lastFrame = frame;
                    float[] lv = CyrFfmpeg.projectLevels(frame < 0 ? 0 : frame);
                    levels = lv;
                    if (getVisibility() != View.VISIBLE) setVisibility(View.VISIBLE);
                    invalidate();
                }
                h.postDelayed(this, FAST_MS);
            }
        };

        ChannelView(Context c) {
            super(c);
            bg.setColor(Color.parseColor("#FF1B1B1B"));
            label.setColor(Color.parseColor("#FFC7D8E8"));
            label.setTextSize(dp(c, 5.4f));
            label.setTypeface(Typeface.DEFAULT_BOLD);
            readout.setColor(Color.parseColor("#FF9FB4C8"));
            readout.setTextSize(dp(c, 5.2f));
            readout.setTextAlign(Paint.Align.RIGHT);
            track.setColor(Color.parseColor("#FF141414"));
            bar.setStyle(Paint.Style.FILL);
            tick.setColor(Color.parseColor("#26FFFFFF"));
            tick.setStrokeWidth(Math.max(1f, c.getResources().getDisplayMetrics().density * 0.6f));
            border.setColor(Color.parseColor("#22FFFFFF"));
            border.setStrokeWidth(Math.max(1f, c.getResources().getDisplayMetrics().density * 0.6f));
            setVisibility(View.GONE);
        }

        void start() {
            running = true;
            h.removeCallbacks(slowTick);
            h.removeCallbacks(fastTick);
            postDelayed(new Runnable() {
                @Override public void run() {
                    if (running) fixBottomMargin();
                }
            }, 300L);
            h.post(slowTick);
        }

        private void fixBottomMargin() {
            try {
                Context ctx = getContext();
                if (!(ctx instanceof Activity)) return;
                int want = bottomMarginPx((Activity) ctx);
                ViewGroup.LayoutParams lp = getLayoutParams();
                if (lp instanceof FrameLayout.LayoutParams) {
                    FrameLayout.LayoutParams flp = (FrameLayout.LayoutParams) lp;
                    if (flp.bottomMargin != want) {
                        flp.bottomMargin = want;
                        setLayoutParams(flp);
                    }
                }
            } catch (Throwable ignored) {
            }
        }

        void stop() {
            running = false;
            fast = false;
            h.removeCallbacks(slowTick);
            h.removeCallbacks(fastTick);
        }

        private void refreshNames() {
            try { names = CyrFfmpeg.projectChannelNames(); } catch (Throwable ignored) { names = new String[0]; }
        }

        private void updateHeight(int n) {
            try {
                ViewGroup.LayoutParams lp = getLayoutParams();
                if (lp == null) return;
                // 固定占用原 Compose 电平槽位（48dp，完整盖住原 46dp 电平区）：
                // 声道更多时在条带内压缩/分两列，不向上扩展，避免遮挡剪贴板与传输栏按钮。
                int want = dp(getContext(), 48f);
                if (lp.height != want) {
                    lp.height = want;
                    setLayoutParams(lp);
                }
            } catch (Throwable ignored) {
            }
        }

        @Override
        protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            rebuildShader(w, h);
        }

        private int colCount(int n) {
            return n <= 6 ? 1 : 2;
        }

        private float meterLeft(int col, float cellX) {
            return cellX + dp(getContext(), 6f) + dp(getContext(), 24f);
        }

        private float meterRight(int col, float cellX, int w) {
            float cellW = w / (float) Math.max(1, gradCols);
            float l = meterLeft(col, cellX);
            return Math.max(l + dp(getContext(), 40f), cellX + cellW - dp(getContext(), 34f));
        }

        private void rebuildShader(int w, int h) {
            int n = Math.max(3, Math.min(16, channels));
            gradCols = colCount(n);
            float cellW = gradCols == 1 ? w : w / 2f;
            int[] colors = {0xFF2FA35C, 0xFF5BC46B, 0xFFD9C24A, 0xFFE08A3C, 0xFFD9493C};
            float[] stops = {0f, 0.72f, 0.86f, 0.93f, 1f};
            float l0 = meterLeft(0, 0f);
            float r0 = Math.max(l0 + dp(getContext(), 40f), cellW - dp(getContext(), 34f));
            if (grad0 == null || gradCols != 1 || Math.abs(l0 - g0L) > 0.5f || Math.abs(r0 - g0R) > 0.5f) {
                g0L = l0; g0R = r0;
                grad0 = new LinearGradient(l0, 0f, r0, 0f, colors, stops, Shader.TileMode.CLAMP);
            }
            if (gradCols == 2) {
                float c1 = cellW;
                float l1 = meterLeft(1, c1);
                float r1 = Math.max(l1 + dp(getContext(), 40f), c1 + cellW - dp(getContext(), 34f));
                if (grad1 == null || Math.abs(l1 - g1L) > 0.5f || Math.abs(r1 - g1R) > 0.5f) {
                    g1L = l1; g1R = r1;
                    grad1 = new LinearGradient(l1, 0f, r1, 0f, colors, stops, Shader.TileMode.CLAMP);
                }
            } else {
                grad1 = null;
            }
        }

        @Override
        protected void onDetachedFromWindow() {
            stop();
            super.onDetachedFromWindow();
        }

        private static String formatDb(float db) {
            if (db <= -59.9f || Float.isNaN(db)) return "-∞ dB";
            if (db >= 5.95f) return "+6.0 dB";
            return String.format(Locale.US, "%+.1f dB", db);
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            int w = getWidth();
            int hgt = getHeight();
            if (channels <= 2 || w <= 0 || hgt <= 0) return;
            c.drawRect(0, 0, w, hgt, bg);
            int n = Math.min(16, Math.max(3, channels));
            int cols = colCount(n);
            if (grad0 == null || gradCols != cols) rebuildShader(w, hgt);
            int rows = (n + cols - 1) / cols;
            float padV = dp(getContext(), 4f);
            float rowH = (hgt - padV * 2f) / Math.max(1, rows);
            float cellW = w / (float) cols;
            float ts = Math.max(3.2f, Math.min(dp(getContext(), 5.4f), rowH * 0.62f));
            label.setTextSize(ts);
            readout.setTextSize(Math.max(3.0f, Math.min(dp(getContext(), 5.2f), rowH * 0.58f)));
            float barH = Math.max(1.6f, Math.min(dp(getContext(), 3.1f), rowH * 0.48f));
            border.setStyle(Paint.Style.FILL);
            // 与底部 TransportBar 上边界对齐的细分隔线
            c.drawRect(0, hgt - Math.max(1f, dp(getContext(), 0.6f)), w, hgt, border);
            if (cols == 2) {
                c.drawRect(w / 2f - 0.5f, padV * 0.5f, w / 2f + 0.5f, hgt - padV * 0.5f, tick);
            }
            for (int i = 0; i < n; i++) {
                int col = i / rows;
                int row = i - col * rows;
                if (col >= cols) continue;
                float cellX = col * cellW;
                float labelX = cellX + dp(getContext(), 6f);
                float meterL = meterLeft(col, cellX);
                float meterR = meterRight(col, cellX, w);
                float meterW = meterR - meterL;
                float cy = padV + row * rowH + rowH * 0.5f;
                float top = cy - barH * 0.5f;
                float bottom = top + barH;
                String nm = (names != null && i < names.length && names[i] != null && !names[i].isEmpty())
                        ? names[i] : CyrFfmpeg.channelName(i, n);
                Paint.FontMetrics fm = label.getFontMetrics();
                float baseline = cy - (fm.ascent + fm.descent) * 0.5f;
                c.drawText(nm, labelX, baseline, label);

                RectF rr = new RectF(meterL, top, meterR, bottom);
                float rad = barH * 0.5f;
                c.drawRoundRect(rr, rad, rad, track);

                float lv = (levels != null && i < levels.length) ? levels[i] : 0f;
                float db = 20f * (float) Math.log10(Math.max(1e-5f, lv));
                float frac = (db + 60f) / 66f;
                if (frac < 0f) frac = 0f;
                if (frac > 1f) frac = 1f;
                if (frac > 0.004f) {
                    bar.setShader(col == 0 ? grad0 : grad1);
                    c.save();
                    c.clipRect(meterL, top - 1f, meterL + meterW * frac, bottom + 1f);
                    c.drawRoundRect(rr, rad, rad, bar);
                    c.restore();
                }
                // dB 刻度线：-48 / -36 / -24 / -12 / 0（+6 在最右端）
                float[] ticks = {-48f, -36f, -24f, -12f, 0f};
                for (int k = 0; k < ticks.length; k++) {
                    float tx = meterL + meterW * ((ticks[k] + 60f) / 66f);
                    c.drawLine(tx, top, tx, bottom, tick);
                }
                String rd = formatDb(db);
                Paint.FontMetrics rfm = readout.getFontMetrics();
                float rbase = cy - (rfm.ascent + rfm.descent) * 0.5f;
                c.drawText(rd, cellX + cellW - dp(getContext(), 4f), rbase, readout);
            }
        }
    }
}
