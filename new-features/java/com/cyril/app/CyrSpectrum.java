package com.cyril.app;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.multitrack.app.audio.PcmBuffer;
import com.multitrack.app.model.Clip;
import com.multitrack.app.model.Project;
import com.multitrack.app.model.Track;

import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;

/**
 * 能量频谱入口按钮（4.0.51 / 4.0.53）：
 * - 按钮位于专业多轨编辑器顶部导航栏（状态栏下方、齿轮左侧）；
 * - 4.0.53 起点击按钮不再弹窗，而是把所有轨道片段上的波形原地切换成
 *   “时间 × 对数频率”彩色能量频谱（轨道/片段位置不变，见 CyrSpectrogram）；
 * - 再点一次恢复普通波形；长按按钮保留旧版实时频谱分析弹窗。
 */
public final class CyrSpectrum {

    private static final String TAG = "cyr_spectrum_btn";
    private static final int BANDS = 48;
    private static final int FFT_N = 2048;
    private static final float FMIN = 25f;
    private static final float FMAX = 18000f;
    private static final float DB_FLOOR = -72f;
    private static final float DB_CEIL = 6f;

    private static Activity sActivity;
    private static Button sButton;
    private static Dialog sDialog;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private CyrSpectrum() {
    }

    /** 在每个编辑界面重组时调用；同一 Activity 只挂一次按钮。 */
    public static void attach(final Activity a) {
        if (a == null) return;
        try {
            if (sActivity == a && sButton != null && sButton.getParent() != null) return;
            if (sButton != null && sButton.getParent() instanceof ViewGroup) {
                try { ((ViewGroup) sButton.getParent()).removeView(sButton); } catch (Throwable ignored) { }
            }
            View old = a.getWindow().getDecorView().findViewWithTag(TAG);
            if (old instanceof Button) {
                sActivity = a;
                sButton = (Button) old;
                applyButtonState(sButton, CyrSpectrogram.isEnabled());
                return;
            }
            final Button b = new Button(a);
            b.setText("能量频谱");
            b.setTextSize(10.5f);
            b.setTextColor(Color.parseColor("#D9F4FF"));
            b.setAllCaps(false);
            b.setMinWidth(0);
            b.setMinHeight(0);
            b.setPadding(dp(a, 8), 0, dp(a, 8), 0);
            b.setTag(TAG);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(Color.parseColor("#33131B28"));
            bg.setCornerRadius(dp(a, 14));
            bg.setStroke(dp(a, 1), Color.parseColor("#3DFFFFFF"));
            b.setBackground(bg);
            b.setBackgroundTintList(null);
            b.setElevation(0);
            b.setStateListAnimator(null);
            final FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, dp(a, 27));
            lp.gravity = Gravity.TOP | Gravity.END;
            // 放在状态栏下方的顶部菜单导航栏同一行（与齿轮/帮助同高），避免落在系统状态栏里点不到
            lp.topMargin = statusBarTop(a) + dp(a, 4);
            lp.rightMargin = dp(a, 52);
            applyButtonState(b, CyrSpectrogram.isEnabled());
            b.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    final boolean on = CyrSpectrogram.toggle(a);
                    applyButtonState(b, on);
                    try {
                        if (on) {
                            Toast.makeText(a, "能量频谱已开启：所有轨道波形切换为能量频谱",
                                    Toast.LENGTH_SHORT).show();
                        } else {
                            Toast.makeText(a, "能量频谱已关闭：恢复波形显示",
                                    Toast.LENGTH_SHORT).show();
                        }
                    } catch (Throwable ignored) { }
                }
            });
            b.setOnLongClickListener(new View.OnLongClickListener() {
                @Override public boolean onLongClick(View v) {
                    show(a);
                    return true;
                }
            });
            a.addContentView(b, lp);
            sActivity = a;
            sButton = b;
            // 首次 attach 时 WindowInsets 可能尚未就绪，布局后补两次校正到真实状态栏下方
            try {
                View dv = a.getWindow().getDecorView();
                Runnable fix = new Runnable() {
                    @Override public void run() {
                        try {
                            int want = statusBarTop(a) + dp(a, 4);
                            if (lp.topMargin != want) {
                                lp.topMargin = want;
                                b.setLayoutParams(lp);
                            }
                        } catch (Throwable ignored) { }
                    }
                };
                dv.postDelayed(fix, 250L);
                dv.postDelayed(fix, 900L);
            } catch (Throwable ignored) { }
        } catch (Throwable ignored) {
        }
    }

    /** 4.1.4：离开多轨编辑界面时移除顶部按钮，避免复用 MainActivity 时把按钮带到播放主界面。 */
    public static void detach() {
        try {
            if (sDialog != null) {
                try { sDialog.dismiss(); } catch (Throwable ignored) { }
            }
        } catch (Throwable ignored) { }
        sDialog = null;
        Button b = sButton;
        sButton = null;
        sActivity = null;
        try {
            if (b != null && b.getParent() instanceof ViewGroup) {
                ((ViewGroup) b.getParent()).removeView(b);
            }
        } catch (Throwable ignored) { }
    }

    private static String versionName(Activity a) {
        try {
            return a.getPackageManager().getPackageInfo(a.getPackageName(), 0).versionName;
        } catch (Throwable t) {
            return "?";
        }
    }

    /** 按钮开启/关闭态样式：仅换配色，不改文字宽度，避免挤压左侧“回退/前进”。 */
    private static void applyButtonState(Button b, boolean on) {
        if (b == null) return;
        try {
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(on ? Color.parseColor("#5534C6FF") : Color.parseColor("#33131B28"));
            bg.setCornerRadius(dp(b.getContext(), 14));
            bg.setStroke(dp(b.getContext(), on ? 1.4f : 1f),
                    on ? Color.parseColor("#FF7AD7FF") : Color.parseColor("#3DFFFFFF"));
            b.setBackground(bg);
            b.setBackgroundTintList(null);
            b.setTextColor(on ? Color.parseColor("#FFFFFFFF") : Color.parseColor("#D9F4FF"));
            b.setShadowLayer(on ? dp(b.getContext(), 6) : 0, 0, 0,
                    on ? Color.parseColor("#8034C6FF") : Color.TRANSPARENT);
        } catch (Throwable ignored) { }
    }

    // ============================================================ 弹窗

    private static void show(final Activity a) {
        try {
            if (sDialog != null) {
                try { sDialog.dismiss(); } catch (Throwable ignored) { }
                sDialog = null;
            }
            final android.util.DisplayMetrics dm = a.getResources().getDisplayMetrics();
            final int sw = dm.widthPixels;
            final int sh = dm.heightPixels;
            final int winW = Math.min(sw - dp(a, 20), dp(a, 560));
            final int winH = Math.min((int) (sh * 0.62f), dp(a, 460));

            final Dialog d = new Dialog(a);
            d.requestWindowFeature(Window.FEATURE_NO_TITLE);
            d.setCanceledOnTouchOutside(false);

            FrameLayout frame = new FrameLayout(a);
            GradientDrawable fbg = new GradientDrawable();
            fbg.setColor(Color.parseColor("#F215202C"));
            fbg.setCornerRadius(dp(a, 16));
            fbg.setStroke(dp(a, 1), Color.parseColor("#40FFFFFF"));
            frame.setBackground(fbg);
            frame.setPadding(dp(a, 12), dp(a, 10), dp(a, 12), dp(a, 10));

            LinearLayout root = new LinearLayout(a);
            root.setOrientation(LinearLayout.VERTICAL);
            frame.addView(root, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            final LinearLayout header = new LinearLayout(a);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            LinearLayout titleBox = new LinearLayout(a);
            titleBox.setOrientation(LinearLayout.VERTICAL);
            TextView title = new TextView(a);
            title.setText("能量频谱 · Energy Spectrum");
            title.setTextSize(15f);
            title.setTypeface(Typeface.DEFAULT_BOLD);
            title.setTextColor(Color.parseColor("#F2F7FF"));
            titleBox.addView(title);
            TextView sub = new TextView(a);
            sub.setText("实时分析当前工程混音 · 48 段对数频段 · 25 Hz–18 kHz · 跟随播放头");
            sub.setTextSize(9.5f);
            sub.setTextColor(Color.parseColor("#8FA6BB"));
            titleBox.addView(sub);
            header.addView(titleBox, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            TextView close = new TextView(a);
            close.setText("✕");
            close.setTextSize(16f);
            close.setTextColor(Color.parseColor("#D9E6F2"));
            close.setPadding(dp(a, 10), dp(a, 4), dp(a, 4), dp(a, 8));
            header.addView(close, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(header);

            final SpectrumView view = new SpectrumView(a);
            LinearLayout.LayoutParams vlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
            vlp.topMargin = dp(a, 8);
            root.addView(view, vlp);

            d.setContentView(frame);
            final Window w = d.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(0));
                w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
                WindowManager.LayoutParams lp = w.getAttributes();
                lp.width = winW;
                lp.height = winH;
                lp.gravity = Gravity.TOP | Gravity.START;
                lp.x = Math.max(0, (sw - winW) / 2);
                lp.y = Math.max(0, (sh - winH) / 2);
                lp.dimAmount = 0.5f;
                w.setAttributes(lp);
                // 标题区域拖动窗口
                final WindowManager.LayoutParams flp = lp;
                header.setClickable(true);
                header.setOnTouchListener(new View.OnTouchListener() {
                    float downRawX, downRawY;
                    int startX, startY;
                    @Override public boolean onTouch(View v, MotionEvent e) {
                        switch (e.getActionMasked()) {
                            case MotionEvent.ACTION_DOWN:
                                downRawX = e.getRawX();
                                downRawY = e.getRawY();
                                startX = flp.x;
                                startY = flp.y;
                                return true;
                            case MotionEvent.ACTION_MOVE:
                                int nx = startX + Math.round(e.getRawX() - downRawX);
                                int ny = startY + Math.round(e.getRawY() - downRawY);
                                flp.x = Math.max(-winW / 2, Math.min(sw - dp(a, 60), nx));
                                flp.y = Math.max(0, Math.min(sh - dp(a, 80), ny));
                                try { w.setAttributes(flp); } catch (Throwable ignored) { }
                                return true;
                            case MotionEvent.ACTION_UP:
                            case MotionEvent.ACTION_CANCEL:
                                return true;
                        }
                        return false;
                    }
                });
            }

            final boolean[] running = {true};
            d.setOnDismissListener(new DialogInterface.OnDismissListener() {
                @Override public void onDismiss(DialogInterface di) {
                    running[0] = false;
                    if (sDialog == d) sDialog = null;
                }
            });
            close.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { d.dismiss(); }
            });
            sDialog = d;
            d.show();
            header.setClickable(true);
            // 点击标题文字不关闭：把可点击对象限制在标题栏本身即可（原本也未绑定关闭）
            titleBox.setClickable(false);

            Thread th = new Thread(new Runnable() {
                @Override public void run() {
                    final float[] mono = new float[FFT_N];
                    final float[] re = new float[FFT_N];
                    final float[] im = new float[FFT_N];
                    final float[] hann = new float[FFT_N];
                    for (int i = 0; i < FFT_N; i++) {
                        hann[i] = (float) (0.5 * (1.0 - Math.cos(2.0 * Math.PI * i / (FFT_N - 1))));
                    }
                    boolean first = true;
                    while (running[0]) {
                        try {
                            int frame = Math.max(0, playheadFrame());
                            int rate = sampleRate();
                            boolean ok = mixWindow(frame, FFT_N, mono);
                            if (ok) {
                                for (int i = 0; i < FFT_N; i++) {
                                    re[i] = mono[i] * hann[i];
                                    im[i] = 0f;
                                }
                                fft(re, im);
                                float[] bars = spectrumBars(re, im, rate);
                                float[] bands = bandDbs(re, im, rate);
                                final float[] fbars = bars;
                                final float[] fbands = bands;
                                final int ff = frame, fr = rate;
                                if (!first) {
                                    // 让动画/刷新更平滑
                                    try { Thread.sleep(66); } catch (InterruptedException ignored) { }
                                }
                                first = false;
                                MAIN.post(new Runnable() {
                                    @Override public void run() {
                                        if (running[0]) view.setData(fbars, fbands, ff, fr);
                                    }
                                });
                            } else {
                                first = true;
                                MAIN.post(new Runnable() {
                                    @Override public void run() {
                                        if (running[0]) view.setEmpty();
                                    }
                                });
                                try { Thread.sleep(180); } catch (InterruptedException ignored) { }
                            }
                        } catch (Throwable t) {
                            try { Thread.sleep(200); } catch (InterruptedException ignored) { }
                        }
                    }
                }
            }, "cyr-spectrum");
            th.start();
        } catch (Throwable ignored) {
        }
    }

    // ============================================================ 音频分析

    private static int playheadFrame() {
        try {
            Object e = CyrFfmpeg.getEngine();
            if (e == null) return 0;
            Method m = null;
            try { m = e.getClass().getMethod("getPlayheadFrame"); } catch (Throwable ignored) { }
            if (m == null) return 0;
            Object v = m.invoke(e);
            return v instanceof Number ? ((Number) v).intValue() : 0;
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static int sampleRate() {
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts != null) {
                for (Track tr : ts) {
                    if (tr == null) continue;
                    List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                    if (cls == null) continue;
                    for (Clip cl : cls) {
                        if (cl == null) continue;
                        PcmBuffer pcm = CyrFfmpeg.clipPcmOf(cl);
                        if (pcm != null && pcm.getSampleRate() > 0) return pcm.getSampleRate();
                    }
                }
            }
        } catch (Throwable ignored) { }
        return 44100;
    }

    /** 把播放头开始 FFT_N 帧的工程混音写入 mono（遵循音轨静音/独奏/音量与片段增益）。 */
    private static boolean mixWindow(int start, int n, float[] mono) {
        Arrays.fill(mono, 0f);
        try {
            List<Track> ts = Project.INSTANCE.getTracks();
            if (ts == null || ts.isEmpty()) return false;
            boolean solo = false;
            for (Track tr : ts) {
                if (tr != null && tr.getSolo()) { solo = true; break; }
            }
            boolean any = false;
            int end = start + n;
            for (Track tr : ts) {
                if (tr == null || tr.getMute()) continue;
                if (solo && !tr.getSolo()) continue;
                float tv = tr.getVolume();
                if (tv <= 0f) continue;
                List<Clip> cls = (List<Clip>) (Object) tr.getClips();
                if (cls == null) continue;
                for (Clip cl : cls) {
                    if (cl == null) continue;
                    int cs = cl.getTimelineStart();
                    int len = cl.getLength();
                    if (len <= 0 || cs >= end || cs + len <= start) continue;
                    PcmBuffer pcm = CyrFfmpeg.clipPcmOf(cl);
                    if (pcm == null) continue;
                    float[] l = pcm.getLeft();
                    float[] r = pcm.getRight();
                    if (l == null) continue;
                    if (r == null) r = l;
                    int frames = pcm.getFrames() > 0 ? pcm.getFrames() : Math.min(l.length, r.length);
                    frames = Math.min(frames, Math.min(l.length, r.length));
                    if (frames <= 0) continue;
                    float gain = tv * cl.getGain();
                    float cgl = 1f, cgr = 1f;
                    try {
                        float[] cg = CyrFfmpeg.channelGainsLinear(cl.getBufferId(), 2);
                        if (cg != null && cg.length >= 2) {
                            cgl = cg[0];
                            cgr = cg[1];
                        }
                    } catch (Throwable ignored) { }
                    int from = Math.max(start, cs);
                    int to = Math.min(end, cs + len);
                    for (int g = from; g < to; g++) {
                        int idx = g - cs;
                        if (idx < 0 || idx >= frames) continue;
                        float sl = l[idx] * cgl;
                        float sr = idx < r.length ? r[idx] * cgr : sl;
                        mono[g - start] += 0.5f * (sl + sr) * gain;
                        any = true;
                    }
                }
            }
            return any;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void fft(float[] re, float[] im) {
        int n = re.length;
        for (int i = 1, j = 0; i < n; i++) {
            int bit = n >> 1;
            for (; (j & bit) != 0; bit >>= 1) j ^= bit;
            j ^= bit;
            if (i < j) {
                float t = re[i]; re[i] = re[j]; re[j] = t;
                t = im[i]; im[i] = im[j]; im[j] = t;
            }
        }
        for (int len = 2; len <= n; len <<= 1) {
            double ang = -2.0 * Math.PI / len;
            float wRe = (float) Math.cos(ang);
            float wIm = (float) Math.sin(ang);
            int half = len >> 1;
            for (int i = 0; i < n; i += len) {
                float curRe = 1f, curIm = 0f;
                for (int j = 0; j < half; j++) {
                    int u = i + j, v = u + half;
                    float vr = re[v] * curRe - im[v] * curIm;
                    float vi = re[v] * curIm + im[v] * curRe;
                    re[v] = re[u] - vr;
                    im[v] = im[u] - vi;
                    re[u] += vr;
                    im[u] += vi;
                    float nr = curRe * wRe - curIm * wIm;
                    curIm = curRe * wIm + curIm * wRe;
                    curRe = nr;
                }
            }
        }
    }

    private static float[] spectrumBars(float[] re, float[] im, int rate) {
        float[] out = new float[BANDS];
        int half = re.length / 2;
        float[] mags = new float[half];
        for (int k = 0; k < half; k++) {
            mags[k] = (float) (2.0 * Math.sqrt(re[k] * re[k] + im[k] * im[k]) / re.length);
        }
        for (int b = 0; b < BANDS; b++) {
            float f0 = FMIN * (float) Math.pow(FMAX / FMIN, b / (float) BANDS);
            float f1 = FMIN * (float) Math.pow(FMAX / FMIN, (b + 1) / (float) BANDS);
            int k0 = Math.max(1, (int) Math.floor(f0 * re.length / rate));
            int k1 = Math.max(k0 + 1, (int) Math.ceil(f1 * re.length / rate));
            k1 = Math.min(half, k1);
            float sum = 0f;
            int cnt = 0;
            for (int k = k0; k < k1; k++) {
                sum += mags[k];
                cnt++;
            }
            float amp = cnt > 0 ? sum / cnt : 0f;
            float db = 20f * (float) Math.log10(Math.max(1e-7f, amp));
            float frac = (db - DB_FLOOR) / (DB_CEIL - DB_FLOOR);
            if (frac < 0f) frac = 0f;
            if (frac > 1f) frac = 1f;
            out[b] = frac;
        }
        return out;
    }

    private static final float[][] BAND_RANGES = {
            {20f, 80f}, {80f, 250f}, {250f, 2000f}, {2000f, 6000f}, {6000f, 20000f}
    };

    private static float[] bandDbs(float[] re, float[] im, int rate) {
        float[] out = new float[BAND_RANGES.length];
        int half = re.length / 2;
        float[] mags = new float[half];
        for (int k = 0; k < half; k++) {
            mags[k] = (float) (2.0 * Math.sqrt(re[k] * re[k] + im[k] * im[k]) / re.length);
        }
        for (int b = 0; b < BAND_RANGES.length; b++) {
            float f0 = BAND_RANGES[b][0];
            float f1 = BAND_RANGES[b][1];
            int k0 = Math.max(1, (int) Math.floor(f0 * re.length / rate));
            int k1 = Math.min(half, Math.max(k0 + 1, (int) Math.ceil(f1 * re.length / rate)));
            float sum = 0f;
            int cnt = 0;
            for (int k = k0; k < k1; k++) { sum += mags[k]; cnt++; }
            float amp = cnt > 0 ? sum / cnt : 0f;
            out[b] = 20f * (float) Math.log10(Math.max(1e-7f, amp));
        }
        return out;
    }

    /** 状态栏高度（优先 WindowInsets，其次系统资源，兜底 28dp），用于把悬浮按钮放进顶部导航栏行。 */
    private static int statusBarTop(Activity a) {
        int h = 0;
        try {
            View decor = a.getWindow().getDecorView();
            WindowInsets wi = decor.getRootWindowInsets();
            if (wi != null) {
                if (Build.VERSION.SDK_INT >= 30) h = wi.getInsets(WindowInsets.Type.statusBars()).top;
                else h = wi.getSystemWindowInsetTop();
            }
        } catch (Throwable ignored) { }
        if (h <= 0) {
            try {
                int id = a.getResources().getIdentifier("status_bar_height", "dimen", "android");
                if (id > 0) h = a.getResources().getDimensionPixelSize(id);
            } catch (Throwable ignored) { }
        }
        if (h <= 0) h = dp(a, 28);
        return h;
    }

    private static int dp(android.content.Context c, float v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    // ============================================================ 频谱视图

    private static final class SpectrumView extends View {
        private final float[] bars = new float[BANDS];
        private final float[] peaks = new float[BANDS];
        private final float[] targets = new float[BANDS];
        private final float[] bandDb = new float[5];
        private final Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint panel = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint grid = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint bar = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint peak = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textDim = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textBold = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint axis = new Paint(Paint.ANTI_ALIAS_FLAG);
        private Shader barShader;
        private boolean hasData;
        private int headFrame, rate = 44100;
        private int shaderW, shaderH;

        SpectrumView(android.content.Context c) {
            super(c);
            bg.setColor(Color.parseColor("#0B131C"));
            panel.setColor(Color.parseColor("#0E1925"));
            grid.setColor(Color.parseColor("#24FFFFFF"));
            grid.setStrokeWidth(Math.max(1f, c.getResources().getDisplayMetrics().density * 0.6f));
            peak.setColor(Color.parseColor("#CCFFFFFF"));
            peak.setStrokeWidth(Math.max(1f, c.getResources().getDisplayMetrics().density * 1.1f));
            axis.setColor(Color.parseColor("#66FFFFFF"));
            axis.setStrokeWidth(Math.max(1f, c.getResources().getDisplayMetrics().density * 0.8f));
            text.setColor(Color.parseColor("#8FA6BB"));
            text.setTextSize(dp(c, 8.2f));
            textDim.setColor(Color.parseColor("#617789"));
            textDim.setTextSize(dp(c, 7.6f));
            textBold.setColor(Color.parseColor("#D9E6F2"));
            textBold.setTextSize(dp(c, 9.0f));
            textBold.setTypeface(Typeface.DEFAULT_BOLD);
            setBackgroundColor(Color.TRANSPARENT);
        }

        void setData(float[] fb, float[] fbands, int frame, int sr) {
            if (fb != null) {
                for (int i = 0; i < BANDS && i < fb.length; i++) {
                    targets[i] = fb[i];
                    bars[i] += (targets[i] - bars[i]) * 0.62f;
                    if (bars[i] < 0.002f) bars[i] = 0f;
                    peaks[i] = Math.max(bars[i], peaks[i] - 0.022f);
                }
            }
            if (fbands != null) {
                for (int i = 0; i < bandDb.length && i < fbands.length; i++) bandDb[i] = fbands[i];
            }
            headFrame = frame;
            rate = sr > 0 ? sr : 44100;
            hasData = true;
            invalidate();
        }

        void setEmpty() {
            if (hasData) {
                hasData = false;
                invalidate();
            }
        }

        @Override
        protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            buildShader(h);
        }

        private void buildShader(int h) {
            int top = dp(getContext(), 22);
            int bottom = Math.max(top + 20, h - dp(getContext(), 46));
            barShader = new LinearGradient(0, bottom, 0, top,
                    new int[]{0xFF39C6FF, 0xFF63E08C, 0xFFFFD166, 0xFFFF7A59},
                    new float[]{0f, 0.42f, 0.76f, 1f}, Shader.TileMode.CLAMP);
            bar.setShader(barShader);
            shaderH = h;
            shaderW = getWidth();
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            int w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            if (barShader == null || shaderH != h || shaderW != w) buildShader(h);
            float r = dp(getContext(), 10);
            RectF all = new RectF(0, 0, w, h);
            c.drawRoundRect(all, r, r, bg);
            c.drawRoundRect(all, r, r, panel);
            int left = dp(getContext(), 28);
            int right = w - dp(getContext(), 8);
            int top = dp(getContext(), 22);
            int bottom = h - dp(getContext(), 46);
            int plotW = Math.max(1, right - left);
            int plotH = Math.max(1, bottom - top);
            // dB 网格与刻度（0 / -12 / -24 / -36 / -48 / -60 / -72）
            for (int k = 0; k <= 6; k++) {
                float db = -k * 12f;
                float frac = (db - DB_FLOOR) / (DB_CEIL - DB_FLOOR);
                if (frac < 0f) frac = 0f;
                if (frac > 1f) frac = 1f;
                float y = bottom - frac * plotH;
                c.drawLine(left, y, right, y, grid);
                c.drawText(String.valueOf((int) db), left - dp(getContext(), 4), y + dp(getContext(), 2.6f) , textDim);
            }
            c.drawText("dB", dp(getContext(), 3), dp(getContext(), 14), textDim);
            // 频率刻度
            float[] freqs = {30f, 50f, 100f, 200f, 500f, 1000f, 2000f, 5000f, 10000f, 18000f};
            String[] flabels = {"30", "50", "100", "200", "500", "1k", "2k", "5k", "10k", "18k"};
            for (int i = 0; i < freqs.length; i++) {
                float x = left + plotW * (float) (Math.log(freqs[i] / FMIN) / Math.log(FMAX / FMIN));
                c.drawLine(x, top, x, bottom, grid);
                float tw = textDim.measureText(flabels[i]);
                c.drawText(flabels[i], x - tw / 2f, bottom + dp(getContext(), 11), textDim);
            }
            if (!hasData) {
                textBold.setTextAlign(Paint.Align.CENTER);
                c.drawText("工程暂无可用音频，导入或放置片段后显示能量频谱", w / 2f, (top + bottom) / 2f, textBold);
                textBold.setTextAlign(Paint.Align.LEFT);
                return;
            }
            // 频谱柱
            float step = plotW / (float) BANDS;
            float barW = Math.max(1f, step - dp(getContext(), 1.4f));
            for (int i = 0; i < BANDS; i++) {
                float frac = bars[i];
                if (frac <= 0.001f) continue;
                float bh = Math.max(dp(getContext(), 1.5f), frac * plotH);
                float x0 = left + i * step + (step - barW) * 0.5f;
                RectF br = new RectF(x0, bottom - bh, x0 + barW, bottom);
                c.drawRoundRect(br, Math.min(dp(getContext(), 2.2f), barW * 0.45f),
                        Math.min(dp(getContext(), 2.2f), barW * 0.45f), bar);
                float py = bottom - peaks[i] * plotH;
                c.drawLine(x0, py, x0 + barW, py, peak);
            }
            // 顶部说明：播放头时间 + 声道 + 采样率
            String layoutInfo = "";
            try { layoutInfo = CyrFfmpeg.projectChannels() + " 声道"; } catch (Throwable ignored) { }
            int sec = headFrame / Math.max(1, rate);
            String clock = String.format(Locale.US, "%02d:%02d", sec / 60, sec % 60);
            textBold.setTextAlign(Paint.Align.RIGHT);
            c.drawText("播放头 " + clock + " · " + layoutInfo + " · " + String.format(Locale.US, "%.1fk", rate / 1000f) + "Hz",
                    right, dp(getContext(), 14), textBold);
            textBold.setTextAlign(Paint.Align.LEFT);
            // 底部 5 段频带能量
            String[] names = {"超低频 20-80", "低频 80-250", "中频 250-2k", "中高频 2k-6k", "高频 6k-20k"};
            float bandW = plotW / (float) names.length;
            float baseY = h - dp(getContext(), 7);
            for (int i = 0; i < names.length; i++) {
                float x = left + i * bandW;
                float frac = (bandDb[i] - DB_FLOOR) / (DB_CEIL - DB_FLOOR);
                if (frac < 0f) frac = 0f;
                if (frac > 1f) frac = 1f;
                // 细能量条
                float bx0 = x + dp(getContext(), 2), bx1 = x + bandW - dp(getContext(), 6);
                float by = baseY - dp(getContext(), 13);
                RectF tr = new RectF(bx0, by, bx1, by + dp(getContext(), 3));
                grid.setStyle(Paint.Style.FILL);
                c.drawRoundRect(tr, dp(getContext(), 1.5f), dp(getContext(), 1.5f), grid);
                grid.setStyle(Paint.Style.STROKE);
                RectF fr = new RectF(bx0, by, bx0 + (bx1 - bx0) * frac, by + dp(getContext(), 3));
                Paint bandPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
                bandPaint.setColor(frac > 0.75f ? 0xFFFF8A65 : frac > 0.45f ? 0xFFFFD166 : 0xFF63E08C);
                bandPaint.setStyle(Paint.Style.FILL);
                c.drawRoundRect(fr, dp(getContext(), 1.5f), dp(getContext(), 1.5f), bandPaint);
                c.drawText(names[i], x + dp(getContext(), 2), baseY - dp(getContext(), 17), textDim);
                String dbs = String.format(Locale.US, "%.0f dB", bandDb[i]);
                c.drawText(dbs, x + dp(getContext(), 2), baseY - dp(getContext(), 1), text);
            }
        }
    }
}
