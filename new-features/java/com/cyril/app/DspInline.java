package com.cyril.app;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.lang.reflect.Field;
import java.lang.ref.WeakReference;
import java.util.Locale;

/** 直接嵌进多轨编辑器的 3D 空间声场 + 均衡器卡片，参数随 CYL 保存。 */
public final class DspInline {

    private static final String[] FREQ_LABEL = {"80", "250", "800", "2.5k", "8k"};

    private static WeakReference<DspInline> sLast;
    private final Activity act;
    private final CyrDspCfg cfg;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private TextView status;
    private CheckBox enable;
    private SeekBar spatial, width, mix;
    private LinearLayout bandBox;

    private DspInline(Activity a) {
        act = a;
        cfg = CyrDspTag.loadPrefs(a);
        sLast = new WeakReference<>(this);
    }

    /** 打开 / 导入另一个 CYL 后，用其内嵌参数刷新已挂载的内嵌面板。 */
    public static void reload(Activity a) {
        try {
            DspInline d = sLast == null ? null : sLast.get();
            if (d != null && d.act == a) d.reloadFromPrefs();
        } catch (Throwable ignored) {
        }
    }

    private void reloadFromPrefs() {
        cfg.copyFrom(CyrDspTag.loadPrefs(act));
        if (enable != null) enable.setChecked(cfg.enabled);
        if (spatial != null) spatial.setProgress(cfg.spatial);
        if (width != null) width.setProgress(cfg.width);
        if (mix != null) mix.setProgress(cfg.mix);
        if (bandBox != null) buildBands();
        if (status != null) {
            status.setText("当前参数：" + (cfg.enabled ? "开启" : "关闭")
                    + (cfg.hasSegments() ? (" · 时间段 " + cfg.segments.size() + " 段") : ""));
        }
    }

    public static void attach(Activity a) {
        if (a == null) return;
        try {
            new DspInline(a).build();
        } catch (Throwable t) {
            // 兜底：至少给一个能打开独立面板的按钮，绝不让编辑器因此打不开
            try {
                Button b = new Button(a);
                b.setText("3D / 均衡器");
                b.setTextColor(Color.WHITE);
                b.setBackgroundColor(Color.parseColor("#2E7D46"));
                android.widget.FrameLayout.LayoutParams lp =
                        new android.widget.FrameLayout.LayoutParams(dpA(a, 100), dpA(a, 40));
                lp.gravity = android.view.Gravity.TOP | android.view.Gravity.END;
                lp.topMargin = dpA(a, 10);
                lp.rightMargin = dpA(a, 10);
                a.addContentView(b, lp);
                b.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            android.content.Intent di = new android.content.Intent(a, DspActivity.class);
                            String p = DspButton.resolveCurrentCyl(a);
                            if (p != null) di.putExtra("cyl", p);
                            a.startActivity(di);
                        } catch (Throwable ignored) {
                        }
                    }
                });
            } catch (Throwable ignored) {
            }
        }
    }

    private void build() {
        LinearLayout root = contentRoot();
        if (root == null) throw new IllegalStateException("no content root");

        LinearLayout card = new LinearLayout(act);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(12), dp(10), dp(12), dp(10));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor("#1B2730"));
        bg.setCornerRadius(dp(10));
        card.setBackground(bg);

        TextView title = new TextView(act);
        title.setText("3D 空间声场 · 均衡器");
        title.setTextColor(Color.parseColor("#CFE6FF"));
        title.setTextSize(14);
        title.getPaint().setFakeBoldText(true);
        card.addView(title);

        TextView hint = new TextView(act);
        hint.setText("参数写进 CYL 的 Vorbis Comment，支持按时间段保存不同参数；改完点保存或写入当前工程。");
        hint.setTextColor(Color.parseColor("#8FA3B8"));
        hint.setTextSize(10);
        hint.setPadding(0, dp(2), 0, dp(4));
        card.addView(hint);

        enable = new CheckBox(act);
        enable.setText("启用 3D / 均衡器");
        enable.setTextColor(Color.WHITE);
        enable.setChecked(cfg.enabled);
        enable.setOnCheckedChangeListener((buttonView, isChecked) -> {
            cfg.enabled = isChecked;
            autosave();
        });
        card.addView(enable);

        spatial = slider(card, "空间感（耳机环绕）", cfg.spatial);
        width = slider(card, "立体声宽度", cfg.width);
        mix = slider(card, "总强度", cfg.mix);

        final LinearLayout bandWrap = new LinearLayout(act);
        bandWrap.setOrientation(LinearLayout.VERTICAL);
        bandWrap.setPadding(0, dp(4), 0, 0);

        final Button toggle = new Button(act);
        toggle.setText("展开 5 段动态 EQ");
        toggle.setTextSize(12);
        toggle.setTextColor(Color.parseColor("#9BE7B0"));
        toggle.setBackgroundColor(Color.TRANSPARENT);
        toggle.setAllCaps(false);
        bandWrap.addView(toggle, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        bandBox = new LinearLayout(act);
        bandBox.setOrientation(LinearLayout.VERTICAL);
        bandBox.setVisibility(View.GONE);
        bandWrap.addView(bandBox, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        card.addView(bandWrap);

        buildBands();

        toggle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean show = bandBox.getVisibility() != View.VISIBLE;
                bandBox.setVisibility(show ? View.VISIBLE : View.GONE);
                toggle.setText(show ? "收起 5 段动态 EQ" : "展开 5 段动态 EQ");
            }
        });

        Button edit = new Button(act);
        edit.setText("编辑时间段均衡器…");
        edit.setTextSize(12);
        edit.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                File f = currentCyl();
                if (f != null) DspButton.setCylPath(f.getAbsolutePath());
                android.content.Intent i = new android.content.Intent(act, DspActivity.class);
                if (f != null) i.putExtra("cyl", f.getAbsolutePath());
                act.startActivity(i);
            }
        });
        LinearLayout.LayoutParams editLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(40));
        editLp.topMargin = dp(6);
        card.addView(edit, editLp);
        CyrLiquidGlass.mark(edit);

        LinearLayout row = new LinearLayout(act);
        row.setOrientation(LinearLayout.HORIZONTAL);
        Button save = new Button(act);
        save.setText("保存参数");
        save.setTextSize(12);
        save.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                collect();
                CyrDspTag.savePrefs(act, cfg);
                say("已保存：重新播放当前 CYL 即可生效；点“写入当前 CYL”可永久写进文件");
            }
        });
        LinearLayout.LayoutParams saveLp = new LinearLayout.LayoutParams(0, dp(42), 1);
        saveLp.rightMargin = dp(4);
        row.addView(save, saveLp);
        CyrLiquidGlass.mark(save);

        Button write = new Button(act);
        write.setText("写入当前 CYL");
        write.setTextSize(12);
        write.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                writeCurrent();
            }
        });
        row.addView(write, new LinearLayout.LayoutParams(0, dp(42), 1));
        CyrLiquidGlass.mark(write);
        LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rowLp.topMargin = dp(8);
        card.addView(row, rowLp);

        status = new TextView(act);
        status.setTextColor(Color.parseColor("#9BE7B0"));
        status.setTextSize(10);
        status.setPadding(0, dp(2), 0, 0);
        status.setText("当前参数：" + (cfg.enabled ? "开启" : "关闭")
                + (cfg.hasSegments() ? (" · 时间段 " + cfg.segments.size() + " 段") : ""));
        card.addView(status);

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(10);
        int index = root.getChildCount();
        // 放在标题/导航下面、轨道卡片之前
        if (index > 3) index = 3;
        root.addView(card, index, lp);
    }

    private LinearLayout contentRoot() {
        View content = act.findViewById(android.R.id.content);
        ScrollView sc = findScroll(content);
        if (sc == null || sc.getChildCount() == 0) return null;
        View child = sc.getChildAt(0);
        return child instanceof LinearLayout ? (LinearLayout) child : null;
    }

    private ScrollView findScroll(View v) {
        if (v instanceof ScrollView) return (ScrollView) v;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                ScrollView s = findScroll(g.getChildAt(i));
                if (s != null) return s;
            }
        }
        return null;
    }

    private SeekBar slider(LinearLayout parent, String name, int value) {
        LinearLayout box = new LinearLayout(act);
        box.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(act);
        t.setText(name + "：" + value);
        t.setTextColor(Color.WHITE);
        t.setTextSize(12);
        SeekBar s = new SeekBar(act);
        s.setMax(100);
        s.setProgress(value);
        final String n = name;
        final TextView label = t;
        s.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar sb, int p, boolean fromUser) {
                label.setText(n + "：" + p);
            }

            @Override
            public void onStartTrackingTouch(SeekBar sb) {
            }

            @Override
            public void onStopTrackingTouch(SeekBar sb) {
                autosave();
            }
        });
        box.addView(t);
        box.addView(s);
        parent.addView(box);
        return s;
    }

    private static String signedDb(float db) {
        float v = Math.round(db * 2f) / 2f;
        if (Math.abs(v) < 0.05f) return "0 dB";
        String num = String.format(Locale.US, "%.1f", v).replace(".0", "");
        return (v > 0 ? "+" : "") + num + " dB";
    }

    private void buildBands() {
        bandBox.removeAllViews();
        for (int i = 0; i < cfg.bands.length; i++) {
            final int idx = i;
            final CyrDspCfg.Band bd = cfg.bands[i];
            LinearLayout box = new LinearLayout(act);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setPadding(0, dp(5), 0, dp(4));
            final TextView t = new TextView(act);
            t.setTextColor(Color.parseColor("#DDDDDD"));
            t.setTextSize(11);
            final String fl = i < FREQ_LABEL.length ? FREQ_LABEL[i] : String.valueOf((int) bd.freq);
            t.setText(fl + " Hz · 增益 " + signedDb(bd.gain));
            box.addView(t);

            SeekBar gain = new SeekBar(act);
            gain.setMax(48); // 0.5 dB 一档：-12..+12 dB
            int gp = Math.round((bd.gain + 12f) * 2f);
            if (gp < 0) gp = 0;
            if (gp > 48) gp = 48;
            gain.setProgress(gp);
            gain.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override
                public void onProgressChanged(SeekBar sb, int p, boolean fromUser) {
                    bd.gain = CyrDspCfg.clampGain(p / 2f - 12f);
                    t.setText(fl + " Hz · 增益 " + signedDb(bd.gain));
                }

                @Override
                public void onStartTrackingTouch(SeekBar sb) {
                }

                @Override
                public void onStopTrackingTouch(SeekBar sb) {
                    autosave();
                }
            });
            box.addView(gain);
            bandBox.addView(box);
        }
    }

    /** 4.2.9：松手即保存当前均衡器位置（同步写入），重启后恢复。 */
    private void autosave() {
        try {
            collect();
            CyrDspTag.savePrefs(act, cfg);
        } catch (Throwable ignored) { }
    }

    private void collect() {
        cfg.enabled = enable.isChecked();
        cfg.spatial = spatial.getProgress();
        cfg.width = width.getProgress();
        cfg.mix = mix.getProgress();
    }

    private File currentCyl() {
        try {
            Field f = act.getClass().getDeclaredField("cylFile");
            f.setAccessible(true);
            Object v = f.get(act);
            if (v instanceof File) return (File) v;
        } catch (Throwable ignored) {
        }
        try {
            String p = DspButton.resolveCurrentCyl(act);
            if (p != null) return new File(p);
        } catch (Throwable ignored) {
        }
        return null;
    }

    private void writeCurrent() {
        final File f = currentCyl();
        collect();
        CyrDspTag.savePrefs(act, cfg);
        if (f == null || !f.exists()) {
            say("当前没有可写的 CYL：先编码一次，或点“保存参数”等下次编码写入");
            return;
        }
        DspButton.setCylPath(f.getAbsolutePath());
        say("正在无损写入 " + f.getName() + "…");
        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    CyrDspTag.writeInto(f, cfg, new CyrDspTag.Progress() {
                        @Override
                        public void onStep(final String msg, final int pct) {
                            ui.post(new Runnable() {
                                @Override
                                public void run() {
                                    say(msg + " " + pct + "%");
                                }
                            });
                        }
                    });
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            say("已写进 " + f.getName() + "：播放时会读取这组参数");
                            Toast.makeText(act, "3D / 均衡器 参数已写入 CYL", Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (final Throwable t) {
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            say("写入失败：" + t.getMessage());
                        }
                    });
                }
            }
        }, "dsp-inline-write").start();
    }

    private void say(String s) {
        if (status != null) status.setText(s);
    }

    private static int dpA(Activity a, int v) {
        return (int) (v * a.getResources().getDisplayMetrics().density + 0.5f);
    }

    private int dp(int v) {
        return (int) (v * act.getResources().getDisplayMetrics().density + 0.5f);
    }
}
