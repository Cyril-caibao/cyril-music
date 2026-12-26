package com.cyril.app;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.View;

/**
 * 环形电平：64 根放射条 + 呼吸光环。
 *
 * 数据只用一个 float（当前 RMS），画面上做双层衰减，看着像真频谱但不做 FFT，
 * 开销可忽略。播放暂停时慢慢收回去，停久了变成一圈极淡的静止光环。
 */
public final class RingView extends View {

    private static final int BARS = 64;

    private final Paint bar = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint glow = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float[] phase = new float[BARS];
    private final float[] tail = new float[BARS];

    private volatile float level;          // 目标电平 0~1
    private float shown;                   // 平滑后
    private boolean active;
    private long lastFrame;

    public RingView(Context c) {
        this(c, null);
    }

    public RingView(Context c, AttributeSet a) {
        super(c, a);
        bar.setStyle(Paint.Style.STROKE);
        bar.setStrokeCap(Paint.Cap.ROUND);
        bar.setColor(Color.WHITE);
        for (int i = 0; i < BARS; i++) {
            phase[i] = (float) (Math.random() * Math.PI * 2);
            tail[i] = 0f;
        }
        setLayerType(LAYER_TYPE_SOFTWARE, null);   // RadialGradient + 阴影在软件层更稳
    }

    /** 播放时每块 PCM 调一次，rms 约 0~0.3。 */
    public void push(float rms) {
        float v = Math.min(1f, rms * 5.5f);
        level = Math.max(level * 0.55f, v);
        active = true;
        invalidate();
    }

    public void setActive(boolean on) {
        active = on;
        if (!on) level = 0f;
        invalidate();
    }

    @Override
    protected void onDraw(Canvas cv) {
        int w = getWidth(), h = getHeight();
        if (w <= 0 || h <= 0) return;
        long now = SystemClock.uptimeMillis();
        float dt = lastFrame == 0 ? 0.016f : Math.min(0.05f, (now - lastFrame) / 1000f);
        lastFrame = now;

        float cx = w * 0.5f, cy = h * 0.5f;
        float base = Math.min(w, h) * 0.5f;
        float r0 = base * 0.44f;
        float maxLen = base * 0.42f;

        // 电平平滑：上升快、下降慢，像真的电平表
        float target = active ? level : 0f;
        shown += (target - shown) * (target > shown ? 0.45f : 0.10f);

        // 外圈呼吸光
        float breath = 0.5f + 0.5f * (float) Math.sin(now / 900.0);
        glow.setShader(new RadialGradient(cx, cy, base * (0.85f + 0.05f * breath),
                new int[]{0x00000000, 0x14FFFFFF, 0x00000000},
                new float[]{0.55f, 0.72f, 1f}, Shader.TileMode.CLAMP));
        cv.drawCircle(cx, cy, base * 0.9f, glow);

        bar.setStrokeWidth(Math.max(2.5f, base * 0.016f));

        for (int i = 0; i < BARS; i++) {
            float a = (float) (i * 2 * Math.PI / BARS) - (float) Math.PI / 2f;
            // 每根条有自己的相位和频率，避免整圈同步跳动
            float wob = 0.55f + 0.45f * (float) Math.sin(now / 240.0 + phase[i] * 3.1f + i * 0.42f);
            float amp = shown * wob;
            // 镜像对称，看着更像频谱而不是随机噪点
            int mirror = Math.min(i, BARS - i);
            amp *= 0.55f + 0.45f * (float) Math.cos(mirror * 0.19f);

            tail[i] += (amp - tail[i]) * 0.25f;
            float v = Math.max(tail[i], active ? 0f : 0f);
            float len = maxLen * (0.06f + 0.94f * v);

            float ca = (float) Math.cos(a), sa = (float) Math.sin(a);
            float x1 = cx + ca * r0, y1 = cy + sa * r0;
            float x2 = cx + ca * (r0 + len), y2 = cy + sa * (r0 + len);

            int alpha = (int) (28 + 150 * Math.min(1f, v * 1.6f));
            bar.setAlpha(Math.min(255, alpha));
            bar.setShadowLayer(base * 0.03f, 0, 0, 0x66FFFFFF);
            cv.drawLine(x1, y1, x2, y2, bar);
        }
        bar.clearShadowLayer();

        // 内圈两道细环，给个“唱针盘”的层次
        bar.setAlpha(38);
        bar.setStrokeWidth(Math.max(1f, base * 0.004f));
        cv.drawCircle(cx, cy, r0 * 0.86f, bar);
        bar.setAlpha(20);
        cv.drawCircle(cx, cy, r0 * 0.58f, bar);

        // 中心随电平缩放的一点光
        bar.setAlpha(170);
        bar.setStrokeWidth(Math.max(2f, base * (0.012f + 0.02f * shown)));
        cv.drawCircle(cx, cy, r0 * 0.30f, bar);

        // 播放中持续刷新；闲置降到 12fps 省电
        if (active || shown > 0.002f) {
            postInvalidateOnAnimation();
        } else {
            postInvalidateDelayed(80);
        }
    }
}
