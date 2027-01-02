package com.cyril.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** 3D 空间声场 + 标准图形均衡面板：参数存进 CYL，支持按时间段保存不同参数，播放时才生效。 */
public class DspActivity extends Activity {

    private static final int REQ_PICK_CYL = 0xE01;

    private CyrDspCfg cfg;
    private TextView tvStatus, tvCylInfo;
    private ProgressBar bar;
    private LinearLayout bandBox, segList;
    private SeekBar sbSpatial, sbWidth, sbMix;
    private TextView lbSpatial, lbWidth, lbMix;
    private CheckBox cbOn;
    private EditText etStart, etEnd;
    private Button btnSetSeg, btnCancelSeg, btnWriteCur;
    private String cylPath;
    private double cylDuration;
    private boolean dirty = false;
    private boolean binding = false;
    private boolean writing = false;
    private int editingSeg = -1;
    private final Handler ui = new Handler(Looper.getMainLooper());

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        cfg = CyrDspTag.loadPrefs(this);
        cylPath = getIntent() == null ? null : getIntent().getStringExtra("cyl");
        String p = resolvePath();
        if (p != null) {
            cylPath = p;
            // 4.2.9：面板始终恢复上次调整并保存的均衡器位置，不再被 CYL 文件里的旧参数覆盖
            cylDuration = CyrDspTag.durationSec(new File(p));
        }

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(16), dp(12), dp(16), dp(12));
        root.setBackgroundColor(Color.rgb(18, 18, 20));

        TextView title = new TextView(this);
        title.setText("3D 空间声场 · 均衡器");
        title.setTextColor(Color.WHITE);
        title.setTextSize(20);
        root.addView(title);

        tvStatus = new TextView(this);
        tvStatus.setTextColor(Color.parseColor("#9BE7B0"));
        tvStatus.setTextSize(12);
        tvStatus.setPadding(0, dp(4), 0, dp(2));
        tvStatus.setText(cylPath == null ? "参数会写进 CYL，播放时读取" : ("当前工程：" + displayName(cylPath)));
        root.addView(tvStatus);

        tvCylInfo = new TextView(this);
        tvCylInfo.setTextColor(Color.parseColor("#8FA3B8"));
        tvCylInfo.setTextSize(11);
        tvCylInfo.setPadding(0, 0, 0, dp(6));
        root.addView(tvCylInfo);
        updateCylInfo();

        cbOn = new CheckBox(this);
        cbOn.setText("启用 3D / 均衡器");
        cbOn.setTextColor(Color.WHITE);
        cbOn.setChecked(cfg.enabled);
        cbOn.setOnCheckedChangeListener((buttonView, isChecked) -> {
            if (!binding) {
                dirty = true;
                autosavePrefs();
            }
        });
        root.addView(cbOn);

        SliderRow sp = slider(root, "空间感（耳机环绕）", cfg.spatial);
        sbSpatial = sp.bar;
        lbSpatial = sp.label;
        SliderRow wd = slider(root, "立体声宽度", cfg.width);
        sbWidth = wd.bar;
        lbWidth = wd.label;
        SliderRow mx = slider(root, "总强度", cfg.mix);
        sbMix = mx.bar;
        lbMix = mx.label;

        TextView bh = new TextView(this);
        bh.setText("均衡器（各频段增益 / 衰减，±12 dB；正数提升、负数衰减）");
        bh.setTextColor(Color.parseColor("#CCCCCC"));
        bh.setTextSize(13);
        bh.setPadding(0, dp(10), 0, dp(4));
        root.addView(bh);

        ScrollView sc = new ScrollView(this);
        bandBox = new LinearLayout(this);
        bandBox.setOrientation(LinearLayout.VERTICAL);
        sc.addView(bandBox, new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(240)));
        root.addView(sc);

        buildBands();
        buildSegmentSection(root);

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        Button save = new Button(this);
        save.setText("保存参数");
        save.setOnClickListener(v -> save());
        row.addView(save, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        Button write = new Button(this);
        write.setText("写入 .cyl 文件…");
        write.setOnClickListener(v -> pickAndWrite());
        row.addView(write, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        root.addView(row);

        LinearLayout row2 = new LinearLayout(this);
        row2.setOrientation(LinearLayout.HORIZONTAL);
        btnWriteCur = new Button(this);
        btnWriteCur.setText(cylPath == null ? "写入当前 CYL" : "写入当前工程");
        btnWriteCur.setEnabled(true);
        btnWriteCur.setOnClickListener(v -> writeCurrent());
        row2.addView(btnWriteCur, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        Button reset = new Button(this);
        reset.setText("恢复默认");
        reset.setOnClickListener(v -> resetDefaults());
        row2.addView(reset, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        root.addView(row2);

        bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(100);
        bar.setVisibility(View.GONE);
        root.addView(bar);

        ScrollView page = new ScrollView(this);
        page.addView(root);
        setContentView(page);
        rebuildSegList();
    }

    @Override
    protected void onResume() {
        super.onResume();
        // 4.3.1：只更新当前工程路径/时长显示，绝不再从 CYL 文件读取旧的内嵌 DSP 参数覆盖面板。
        // 之前的实现会在 onResume 里 loadForFile→cfg=fc→bindUiFromCfg，把刚保存的均衡器位置又刷回旧值。
        if (cylPath == null || !new File(cylPath).exists()) {
            String p = resolvePath();
            if (p != null) {
                cylPath = p;
                cylDuration = CyrDspTag.durationSec(new File(p));
                updateCylInfo();
                if (btnWriteCur != null) btnWriteCur.setText("写入当前工程");
                if (tvStatus != null && cylPath != null) tvStatus.setText("当前工程：" + displayName(cylPath));
            }
        } else {
            updateCylInfo();
        }
        // 每次回到面板都重新读取已保存的均衡器参数并刷新界面（确保显示的就是上次调整的位置）
        try {
            CyrDspCfg saved = CyrDspTag.loadPrefs(this);
            if (saved != null) {
                cfg.copyFrom(saved);
                bindUiFromCfg();
                rebuildSegList();
            }
        } catch (Throwable ignored) { }
        dirty = false;
    }

    /** 解析"当前已导入 / 正在播放的 CYL"：Intent > 专业编辑器导入目标 > 静态记录。 */
    private String resolvePath() {
        try {
            Intent i = getIntent();
            if (i != null) {
                for (String k : new String[]{"cyl", "cyl_path", "path", "file"}) {
                    String v = i.getStringExtra(k);
                    if (v != null) {
                        String lv = v.toLowerCase(Locale.US);
                        if ((lv.endsWith(".cyl") || CylTarget.matches(this, v)) && new File(v).exists()) return v;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        try {
            String target = CylTarget.readablePath(this);
            if (target != null && new File(target).exists()) return target;
        } catch (Throwable ignored) {
        }
        if (cylPath != null && new File(cylPath).exists()) return cylPath;
        String p = DspButton.getCylPath();
        if (p != null && new File(p).exists()) return p;
        try {
            String r = DspButton.resolveCurrentCyl(this);
            if (r != null && new File(r).exists()) return r;
        } catch (Throwable ignored) {
        }
        return null;
    }

    private String displayName(String path) {
        try {
            if (CylTarget.matches(this, path)) {
                String n = CylTarget.displayName(this);
                if (n != null && n.length() > 0) return n;
            }
        } catch (Throwable ignored) {
        }
        return path == null ? "CYL" : new File(path).getName();
    }

    private void updateCylInfo() {
        if (tvCylInfo == null) return;
        if (cylPath == null || !new File(cylPath).exists()) {
            tvCylInfo.setText("当前 CYL：未导入（打开 / 编码 CYL 后，“写入当前 CYL”会直接写回当前文件）");
            return;
        }
        File f = new File(cylPath);
        cylDuration = CyrDspTag.durationSec(f);
        String dur = cylDuration > 0 ? String.format(Locale.US, "%.2f s", cylDuration) : "未知时长";
        int nSeg = cfg.segments == null ? 0 : cfg.segments.size();
        tvCylInfo.setText("当前 CYL：" + displayName(cylPath) + " · 时长 " + dur + " · 时间段 " + nSeg + " 段");
    }

    private void buildSegmentSection(LinearLayout root) {
        TextView sh = new TextView(this);
        sh.setText("时间段均衡（不同时间段保存不同参数）");
        sh.setTextColor(Color.parseColor("#CCCCCC"));
        sh.setTextSize(13);
        sh.setPadding(0, dp(10), 0, dp(2));
        root.addView(sh);

        TextView si = new TextView(this);
        si.setText("先调好上面的参数，填起止秒数后添加；播放 / 解码到该时间段会自动切换这组参数，时间段外使用全局参数。");
        si.setTextColor(Color.parseColor("#8FA3B8"));
        si.setTextSize(10);
        si.setPadding(0, 0, 0, dp(4));
        root.addView(si);

        LinearLayout range = new LinearLayout(this);
        range.setOrientation(LinearLayout.HORIZONTAL);
        range.setGravity(Gravity.CENTER_VERTICAL);
        etStart = new EditText(this);
        etStart.setHint("开始(秒)");
        etStart.setTextColor(Color.WHITE);
        etStart.setHintTextColor(Color.parseColor("#707A86"));
        etStart.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        etStart.setSingleLine(true);
        range.addView(etStart, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        TextView dash = new TextView(this);
        dash.setText("  至  ");
        dash.setTextColor(Color.WHITE);
        range.addView(dash);
        etEnd = new EditText(this);
        etEnd.setHint("结束(秒)");
        etEnd.setTextColor(Color.WHITE);
        etEnd.setHintTextColor(Color.parseColor("#707A86"));
        etEnd.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        etEnd.setSingleLine(true);
        range.addView(etEnd, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        TextView sec = new TextView(this);
        sec.setText(" 秒");
        sec.setTextColor(Color.WHITE);
        range.addView(sec);
        root.addView(range);

        LinearLayout segBtns = new LinearLayout(this);
        segBtns.setOrientation(LinearLayout.HORIZONTAL);
        btnSetSeg = new Button(this);
        btnSetSeg.setText("添加到时间段");
        btnSetSeg.setTextSize(12);
        btnSetSeg.setOnClickListener(v -> commitSegment());
        segBtns.addView(btnSetSeg, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        btnCancelSeg = new Button(this);
        btnCancelSeg.setText("取消编辑");
        btnCancelSeg.setTextSize(12);
        btnCancelSeg.setVisibility(View.GONE);
        btnCancelSeg.setOnClickListener(v -> {
            editingSeg = -1;
            btnSetSeg.setText("添加到时间段");
            btnCancelSeg.setVisibility(View.GONE);
            etStart.setText("");
            etEnd.setText("");
        });
        segBtns.addView(btnCancelSeg, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        root.addView(segBtns);

        segList = new LinearLayout(this);
        segList.setOrientation(LinearLayout.VERTICAL);
        segList.setPadding(0, dp(2), 0, dp(4));
        root.addView(segList);
    }

    private void rebuildSegList() {
        if (segList == null) return;
        segList.removeAllViews();
        if (cfg.segments == null || cfg.segments.isEmpty()) {
            TextView empty = new TextView(this);
            empty.setText("还没有时间段：默认全程使用上面的全局参数");
            empty.setTextColor(Color.parseColor("#707A86"));
            empty.setTextSize(11);
            empty.setPadding(0, dp(4), 0, dp(4));
            segList.addView(empty);
            updateCylInfo();
            return;
        }
        for (int i = 0; i < cfg.segments.size(); i++) {
            final int idx = i;
            final CyrDspCfg.Segment seg = cfg.segments.get(i);
            if (seg == null) continue;
            LinearLayout box = new LinearLayout(this);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setPadding(dp(8), dp(4), dp(8), dp(4));
            android.graphics.drawable.GradientDrawable bg = new android.graphics.drawable.GradientDrawable();
            bg.setColor(Color.parseColor("#1B222B"));
            bg.setCornerRadius(dp(8));
            box.setBackground(bg);

            TextView desc = new TextView(this);
            desc.setText(String.format(Locale.US,
                    "%.2f–%.2f s · 空间 %d / 宽 %d / 混 %d · %d 段 EQ",
                    seg.startSec, seg.endSec, seg.spatial, seg.width, seg.mix,
                    seg.bands == null ? 0 : seg.bands.length));
            desc.setTextColor(Color.WHITE);
            desc.setTextSize(12);
            box.addView(desc);

            TextView bandDesc = new TextView(this);
            StringBuilder sb = new StringBuilder();
            if (seg.bands != null) {
                for (int k = 0; k < seg.bands.length; k++) {
                    CyrDspCfg.Band b = seg.bands[k];
                    if (b == null) continue;
                    if (sb.length() > 0) sb.append("  ");
                    sb.append(freqLabel(b.freq)).append(' ')
                      .append(signedDb(b.gain));
                }
            }
            bandDesc.setText(sb.toString());
            bandDesc.setTextColor(Color.parseColor("#9FB6CC"));
            bandDesc.setTextSize(10);
            box.addView(bandDesc);

            LinearLayout btns = new LinearLayout(this);
            btns.setOrientation(LinearLayout.HORIZONTAL);
            Button load = new Button(this);
            load.setText("载入参数");
            load.setTextSize(11);
            load.setAllCaps(false);
            load.setOnClickListener(v -> loadSegment(idx));
            btns.addView(load, new LinearLayout.LayoutParams(0, dp(38), 1));
            Button del = new Button(this);
            del.setText("删除");
            del.setTextSize(11);
            del.setAllCaps(false);
            del.setOnClickListener(v -> deleteSegment(idx));
            btns.addView(del, new LinearLayout.LayoutParams(0, dp(38), 1));
            box.addView(btns);

            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = dp(4);
            segList.addView(box, lp);
        }
        updateCylInfo();
    }

    private static String freqLabel(float f) {
        if (f >= 1000f) {
            float k = f / 1000f;
            if (Math.abs(k - Math.round(k)) < 0.05f) return (int) Math.round(k) + "k";
            return String.format(Locale.US, "%.1fk", k);
        }
        return String.valueOf((int) Math.round(f));
    }

    private void loadSegment(int idx) {
        if (cfg.segments == null || idx < 0 || idx >= cfg.segments.size()) return;
        CyrDspCfg.Segment seg = cfg.segments.get(idx);
        if (seg == null) return;
        editingSeg = idx;
        setBaseFrom(seg.toCfg());
        bindUiFromCfg();
        etStart.setText(String.format(Locale.US, "%.2f", seg.startSec));
        etEnd.setText(String.format(Locale.US, "%.2f", seg.endSec));
        btnSetSeg.setText("更新该时间段");
        btnCancelSeg.setVisibility(View.VISIBLE);
        toast("已载入该时间段参数，修改后点“更新该时间段”");
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (dirty && !writing) {
            final CyrDspCfg c = collect();
            CyrDspTag.savePrefs(this, c);
            dirty = false;
            final Context app = getApplicationContext();
            final boolean leaving = isFinishing();
            new Thread(() -> {
                boolean ok = CyrEditorDsp.apply(app, c, null);
                if (ok && !leaving) ui.post(() -> toast("多轨波形已按当前参数更新"));
            }, "dsp-preview").start();
        }
    }

    private void deleteSegment(int idx) {
        if (cfg.segments == null || idx < 0 || idx >= cfg.segments.size()) return;
        cfg.segments.remove(idx);
        if (editingSeg == idx) {
            editingSeg = -1;
            btnSetSeg.setText("添加到时间段");
            btnCancelSeg.setVisibility(View.GONE);
        } else if (editingSeg > idx) {
            editingSeg--;
        }
        CyrDspTag.savePrefs(this, cfg);
        dirty = true;
        rebuildSegList();
        toast("已删除该时间段");
    }

    /** 把当前界面参数存成时间段；时间段之间不允许重叠。 */
    private void commitSegment() {
        collect();
        float start, end;
        try {
            start = Float.parseFloat(etStart.getText().toString().trim().replace(',', '.'));
            end = Float.parseFloat(etEnd.getText().toString().trim().replace(',', '.'));
        } catch (Throwable t) {
            toast("请输入有效的开始 / 结束秒数");
            return;
        }
        if (start < 0) start = 0;
        if (cylDuration > 0) {
            if (start >= cylDuration) {
                toast(String.format(Locale.US, "开始时间需小于 CYL 总时长 %.2f s", cylDuration));
                return;
            }
            if (end > cylDuration) end = (float) cylDuration;
        }
        if (!(end > start)) {
            toast("结束时间必须大于开始时间");
            return;
        }
        final float st = start, ed = end;
        List<CyrDspCfg.Segment> next = new ArrayList<>();
        if (cfg.segments != null) {
            for (int i = 0; i < cfg.segments.size(); i++) {
                if (i == editingSeg) continue;
                CyrDspCfg.Segment s = cfg.segments.get(i);
                if (s == null) continue;
                if (s.startSec < ed && st < s.endSec) {
                    toast(String.format(Locale.US, "与已有时间段 %.2f–%.2f s 重叠，请先删除或调整范围",
                            s.startSec, s.endSec));
                    return;
                }
                next.add(s);
            }
        }
        next.add(new CyrDspCfg.Segment(st, ed, cfg));
        cfg.segments = next;
        cfg.normalizeSegments();
        editingSeg = -1;
        btnSetSeg.setText("添加到时间段");
        btnCancelSeg.setVisibility(View.GONE);
        CyrDspTag.savePrefs(this, cfg);
        dirty = true;
        rebuildSegList();
        toast("已保存时间段参数，播放/解码到该时间段自动切换");
    }

    private SliderRow slider(LinearLayout parent, String name, int value) {
        SliderRow r = new SliderRow();
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(this);
        t.setText(name + "：" + value);
        t.setTextColor(Color.WHITE);
        t.setTextSize(13);
        SeekBar s = new SeekBar(this);
        s.setMax(100);
        s.setProgress(value);
        s.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar sb, int p, boolean fromUser) {
                t.setText(name + "：" + p);
                if (fromUser) dirty = true;
            }
            @Override public void onStartTrackingTouch(SeekBar sb) {}
            @Override public void onStopTrackingTouch(SeekBar sb) {
                if (dirty) autosavePrefs();
            }
        });
        box.addView(t);
        box.addView(s);
        parent.addView(box);
        r.label = t;
        r.bar = s;
        return r;
    }

    private static final class SliderRow {
        TextView label;
        SeekBar bar;
    }

    private void buildBands() {
        bandBox.removeAllViews();
        for (int i = 0; i < cfg.bands.length; i++) {
            final int idx = i;
            final CyrDspCfg.Band bd = cfg.bands[i];
            LinearLayout box = new LinearLayout(this);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setPadding(0, dp(6), 0, dp(6));
            final TextView t = new TextView(this);
            t.setText(bandText(bd));
            t.setTextColor(Color.parseColor("#DDDDDD"));
            t.setTextSize(12);
            box.addView(t);
            SeekBar gain = new SeekBar(this);
            gain.setMax(48); // 0.5 dB 一档：-12 dB .. +12 dB，中点 0 dB
            int gp = Math.round((bd.gain + 12f) * 2f);
            if (gp < 0) gp = 0;
            if (gp > 48) gp = 48;
            gain.setProgress(gp);
            gain.setOnSeekBarChangeListener(new Simple() {
                @Override public void onProgressChanged(SeekBar sb, int p, boolean u) {
                    CyrDspCfg.Band b = cfg.bands[idx];
                    b.gain = CyrDspCfg.clampGain(p / 2f - 12f);
                    if (u) dirty = true;
                    t.setText(bandText(b));
                }
                @Override public void onStopTrackingTouch(SeekBar sb) {
                    if (dirty) autosavePrefs();
                }
            });
            box.addView(gain);
            bandBox.addView(box);
        }
    }

    private static String signedDb(float db) {
        float v = Math.round(db * 2f) / 2f;
        if (Math.abs(v) < 0.05f) return "0 dB";
        String num = String.format(Locale.US, "%.1f", v).replace(".0", "");
        return (v > 0 ? "+" : "") + num + " dB";
    }

    private static String bandText(CyrDspCfg.Band bd) {
        String fl = bd.freq >= 1000
                ? String.format(Locale.US, "%.1fk", bd.freq / 1000f)
                : String.valueOf((int) bd.freq);
        return fl + " Hz · 增益 " + signedDb(bd.gain);
    }

    private static class Simple implements SeekBar.OnSeekBarChangeListener {
        @Override public void onProgressChanged(SeekBar sb, int p, boolean u) {}
        @Override public void onStartTrackingTouch(SeekBar sb) {}
        @Override public void onStopTrackingTouch(SeekBar sb) {}
    }

    /** 只替换全局底参数与频段，不改动 cfg.segments。 */
    private void setBaseFrom(CyrDspCfg src) {
        cfg.enabled = src.enabled;
        cfg.spatial = src.spatial;
        cfg.width = src.width;
        cfg.mix = src.mix;
        cfg.bands = CyrDspCfg.copyBands(src.bands);
    }

    private void bindUiFromCfg() {
        binding = true;
        try {
            cbOn.setChecked(cfg.enabled);
            sbSpatial.setProgress(clamp100(cfg.spatial));
            sbWidth.setProgress(clamp100(cfg.width));
            sbMix.setProgress(clamp100(cfg.mix));
            lbSpatial.setText("空间感（耳机环绕）：" + cfg.spatial);
            lbWidth.setText("立体声宽度：" + cfg.width);
            lbMix.setText("总强度：" + cfg.mix);
            buildBands();
        } finally {
            binding = false;
        }
    }

    private static int clamp100(int v) {
        if (v < 0) return 0;
        if (v > 100) return 100;
        return v;
    }

    /** 4.2.9：每次调整完立即保存均衡器参数（同步落盘），重启应用后回到上次调整的位置。 */
    private void autosavePrefs() {
        try {
            CyrDspTag.savePrefs(this, collect());
        } catch (Throwable ignored) { }
    }

    private CyrDspCfg collect() {
        cfg.enabled = cbOn.isChecked();
        cfg.spatial = sbSpatial.getProgress();
        cfg.width = sbWidth.getProgress();
        cfg.mix = sbMix.getProgress();
        return cfg;
    }

    private void save() {
        final CyrDspCfg c = collect();
        CyrDspTag.savePrefs(this, c);
        dirty = false;
        final Context app = getApplicationContext();
        bar.setVisibility(View.VISIBLE);
        bar.setProgress(88);
        tvStatus.setText("保存参数并更新多轨波形…");
        new Thread(() -> {
            boolean ok;
            try {
                ok = CyrEditorDsp.apply(app, c, (msg, pct) -> ui.post(() -> step(msg, pct)));
            } catch (Throwable t) {
                ok = false;
            }
            final boolean doneOk = ok;
            ui.post(() -> {
                bar.setVisibility(View.GONE);
                if (doneOk) {
                    tvStatus.setText("参数已保存，多轨波形已按当前参数更新");
                    toast("参数已保存，多轨波形已更新；播放会按当前参数生效");
                } else {
                    tvStatus.setText("参数已保存；重新播放当前 CYL 即可生效");
                    toast("参数已保存；重新播放当前 CYL 即可生效");
                }
            });
        }, "dsp-preview").start();
    }

    private void resetDefaults() {
        cfg.copyFrom(new CyrDspCfg());
        editingSeg = -1;
        if (btnSetSeg != null) btnSetSeg.setText("添加到时间段");
        if (btnCancelSeg != null) btnCancelSeg.setVisibility(View.GONE);
        if (etStart != null) etStart.setText("");
        if (etEnd != null) etEnd.setText("");
        bindUiFromCfg();
        rebuildSegList();
        dirty = true;
        toast("已恢复默认参数（尚未保存）");
    }

    private void writeCurrent() {
        collect();
        dirty = false;
        CyrDspTag.savePrefs(this, cfg);
        String p = resolvePath();
        if (p == null) {
            say("当前没有已导入的 CYL：请先在多轨编辑器打开或编码一个 CYL，或用“写入 .cyl 文件…”");
            toast("当前没有已导入的 CYL");
            return;
        }
        cylPath = p;
        final File f = new File(p);
        if (!f.exists()) {
            say("当前 CYL 不存在：" + p);
            return;
        }
        updateCylInfo();
        writeFile(f);
    }

    private void pickAndWrite() {
        dirty = false;
        CyrDspTag.savePrefs(this, collect());
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.setType("*/*");
        i.addCategory(Intent.CATEGORY_OPENABLE);
        startActivityForResult(i, REQ_PICK_CYL);
    }

    @Override
    protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (req != REQ_PICK_CYL || res != RESULT_OK || data == null || data.getData() == null) return;
        final Uri uri = data.getData();
        new Thread(() -> {
            File tmp = new File(getCacheDir(), "dspin_" + System.nanoTime() + ".cyl");
            try {
                try (InputStream in = getContentResolver().openInputStream(uri);
                     FileOutputStream o = new FileOutputStream(tmp)) {
                    if (in == null) throw new Exception("无法读取");
                    byte[] buf = new byte[1 << 16];
                    int n;
                    while ((n = in.read(buf)) > 0) o.write(buf, 0, n);
                }
                CyrDspCfg c = collect();
                CyrDspTag.writeInto(tmp, c, (msg, pct) -> ui.post(() -> step(msg, pct)));
                try (OutputStream o = getContentResolver().openOutputStream(uri, "wt")) {
                    if (o == null) throw new Exception("无法写入");
                    try (InputStream in = new FileInputStream(tmp)) {
                        byte[] buf = new byte[1 << 16];
                        int n;
                        while ((n = in.read(buf)) > 0) o.write(buf, 0, n);
                    }
                }
                ui.post(() -> done("已把 3D / 均衡器参数写入所选 CYL"));
            } catch (Throwable t) {
                ui.post(() -> done("写入失败：" + t.getMessage()));
            } finally {
                //noinspection ResultOfMethodCallIgnored
                tmp.delete();
            }
        }, "dsp-write").start();
        bar.setVisibility(View.VISIBLE);
    }

    private void writeFile(final File f) {
        final CyrDspCfg c = collect();
        final Context app = getApplicationContext();
        writing = true;
        new Thread(() -> {
            String err = null;
            String name = displayName(f.getAbsolutePath());
            try {
                if (CylTarget.matches(this, f.getAbsolutePath())) {
                    CylTarget.writeInto(this, c, (msg, pct) -> ui.post(() -> step(msg, pct)));
                } else {
                    CyrDspTag.writeInto(f, c, (msg, pct) -> ui.post(() -> step(msg, pct)));
                }
            } catch (Throwable t) {
                err = "写入失败：" + t.getMessage();
            }
            boolean previewOk = false;
            if (err == null) ui.post(() -> step("更新多轨波形…", 88));
            try {
                previewOk = CyrEditorDsp.apply(app, c, (msg, pct) -> ui.post(() -> step(msg, pct)));
            } catch (Throwable ignored) {
            }
            final String fe = err;
            final boolean pok = previewOk;
            ui.post(() -> {
                writing = false;
                if (fe != null) {
                    done(fe + (pok ? "（多轨预览已按当前参数更新）" : ""));
                } else {
                    done("已写进 " + name + (pok ? "，多轨波形已按当前参数更新" : "：播放会按当前参数生效"));
                    updateCylInfo();
                }
            });
        }, "dsp-write").start();
        bar.setVisibility(View.VISIBLE);
        bar.setProgress(0);
    }

    private void step(String msg, int pct) {
        tvStatus.setText(msg);
        bar.setProgress(pct);
    }

    private void done(String msg) {
        tvStatus.setText(msg);
        bar.setVisibility(View.GONE);
        toast(msg);
    }

    private void say(String msg) {
        tvStatus.setText(msg);
    }

    private void toast(String s) {
        Toast.makeText(this, s, Toast.LENGTH_SHORT).show();
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }
}
