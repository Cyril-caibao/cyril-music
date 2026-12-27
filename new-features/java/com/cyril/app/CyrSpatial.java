package com.cyril.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioTrack;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

import com.multitrack.app.audio.AudioBufferStore;
import com.multitrack.app.audio.PcmBuffer;
import com.multitrack.app.audio.PeakExtractor;
import com.multitrack.app.model.Clip;
import com.multitrack.app.model.Project;
import com.multitrack.app.model.Track;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import kotlin.Triple;

/**
 * 全景声 · 3D 声场（对象式 / Object-based）离线功能。
 *
 * 入口：专业多轨编辑器「效果 → 全景声 · 3D 声场」。
 * - 中央立方体六面标注「前/后/左/右/上/下」= 听者朝向；室内场景可拖拽旋转、双指缩放；
 * - 工程中互相重叠的片段自动成为声音对象（可继续复制/删除/静音，最多 8 个）；
 * - 选中对象在房间内的归一化坐标可拖拽或点地面设置，快速「前/后/左/右/上/下」按钮，
 *   房间宽/深/高、高度、增益、对象宽度均为图形化滑块；米制位置、距离、近/远场、方位、仰角自动换算；
 * - 输出声道布局 双耳2.0 / 4.0 / 5.1 / 7.1 / 5.1.4 / 7.1.4 / 9.1.6 / AmbiX 1–3 阶一键切换，扬声器方向与声道数自动换算；
 * - 对象宽度 / 发散 / 遮挡 / 近场 / 区域排除 / 通道锁定；房间反射 / 混响 / RT60 / 距离衰减 / LFE 分频；
 * - 双耳 Direct/Ambient/Reverberant 配置、HRTF 预设、3DoF 听者朝向；场景能量图、自动旋转视角、视角摇杆；
 * - 离线渲染所有启用对象并新增一条多声道全景声轨（不破坏原片段，可「回退」撤销），
 *   WAV 内嵌 cyrO 对象元数据块，并写出 .objects.json / .adm.xml / .damf.yaml。
 */
public final class CyrSpatial {
    private static final String TAG = "cyr_spatial";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static Activity activity;
    private static volatile Object editorState;
    private static Dialog dialog;
    private static boolean applying;

    private static final int[] PALETTE = {
            0xFFFFB74D, 0xFF4FC3F7, 0xFFEF6C6C, 0xFF7BD88F,
            0xFFB98CFF, 0xFFFFE066, 0xFF42D6D6, 0xFFFF8A65
    };

    private static final float[][] DEFAULT_POS = {
            {0.56f, 0.55f, 0.74f},
            {0.28f, 0.50f, 0.34f},
            {0.76f, 0.50f, 0.28f},
            {0.30f, 0.68f, 0.62f},
            {0.72f, 0.36f, 0.58f},
            {0.20f, 0.42f, 0.72f},
            {0.82f, 0.70f, 0.78f},
            {0.50f, 0.28f, 0.24f}
    };

    private CyrSpatial() {
    }

    // ============================================================ 入口 / 生命周期

    public static void attach(Activity a, Object state) {
        if (a != null) activity = a;
        if (state != null) editorState = state;
    }

    public static void detach() {
        try { if (dialog != null) dialog.dismiss(); } catch (Throwable ignored) { }
        dialog = null;
        activity = null;
        editorState = null;
        applying = false;
    }

    /** 菜单入口：效果 → 全景声 · 3D 声场 → 打开 3D 声场。 */
    public static void openFromMenu(Object state) {
        try {
            CyrCrashGuard.install();
            openInner(state);
        } catch (Throwable t) {
            CyrCrashGuard.report("全景声 3D 声场", t);
        }
    }

    private static void openInner(Object state) {
        if (state != null) editorState = state;
        Object st = state != null ? state : editorState;
        Activity a = resolveActivity(st);
        if (a == null) {
            toast(st, "请先进入多轨编辑器");
            return;
        }
        activity = a;
        Object clip = null;
        try { clip = CyrFfmpeg.selectedClip(st); } catch (Throwable ignored) { }
        if (clip == null) {
            try {
                List<Object> sc = CyrFfmpeg.stereoClips();
                if (sc != null && !sc.isEmpty()) clip = sc.get(0);
            } catch (Throwable ignored) { }
        }
        if (clip == null) {
            try {
                List<Object> clips = CyrFfmpeg.editableClips();
                if (clips != null && !clips.isEmpty()) clip = clips.get(0);
            } catch (Throwable ignored) { }
        }
        if (clip == null) {
            toast(st, "当前工程还没有音频片段，请先导入音频");
            return;
        }
        showDialog(a, st, clip);
    }

    private static Activity resolveActivity(Object state) {
        Activity a = activity;
        if (a != null && !a.isFinishing() && !a.isDestroyed()) return a;
        if (state != null) {
            try {
                Field f = state.getClass().getDeclaredField("appContext");
                f.setAccessible(true);
                Activity u = unwrapActivity(f.get(state));
                if (u != null) return u;
            } catch (Throwable ignored) { }
        }
        try {
            return unwrapActivity(AppCtxProvider.app());
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Activity unwrapActivity(Object c) {
        while (c instanceof Context) {
            if (c instanceof Activity) return (Activity) c;
            if (c instanceof ContextWrapper) {
                Context base = ((ContextWrapper) c).getBaseContext();
                if (base == c) break;
                c = base;
            } else break;
        }
        return null;
    }

    // ============================================================ 数据模型

    private static final class Obj {
        Object clip;
        PcmBuffer pcm;          // 码流解码得到的 PcmBuffer（不依赖工程 Clip）
        int channelIndex = -1;  // >=0：多声道床中的一个声道（文件分块读取）
        String streamLabel = "";// TrueHD / E-AC-3 JOC 等码流说明
        String name = "对象";
        String source = "";
        float nx = 0.5f;
        float ny = 0.5f;
        float nz = 0.5f;
        float gainDb = 0f;
        float spread = 0.25f;
        float divergence = 0f;
        float occlusion = 0f;
        float nearField = 0f;
        float zone = 0f;
        boolean channelLock = false;
        boolean enabled = true;
        int colorIndex = 0;

        int color() {
            return colorIndex >= 0 && colorIndex < PALETTE.length ? PALETTE[colorIndex] : PALETTE[1];
        }
    }

    private static final class SceneState {
        float roomW = 6f;
        float roomD = 5f;
        float roomH = 3f;
        CyrSpatialEngine.Layout layout = CyrSpatialEngine.LAYOUT_514;
        final List<Obj> objects = new ArrayList<>();
        int selected = 0;
        float camYaw = 35f;
        float camPitch = 24f;
        float camZoom = 1f;
        // 房间声学 / 听者 / 双耳配置
        float reflAmt = 0.5f;
        float revAmt = 0.5f;
        float rt60Scale = 1f;
        float distAtten = 0.5f;
        float lfeCutoff = 120f;
        float listenerYaw = 0f;
        float listenerPitch = 0f;
        float listenerRoll = 0f;
        int binauralProfile = 0; // Direct / Ambient / Reverberant
        int hrtfPreset = 0;      // KEMAR / SADIE II / 宽声场
        // 并行分块渲染（4.0.47）
        int renderThreads = 0;   // 0=自动
        float chunkSeconds = 1.0f;
        // 可视化 / 导出
        boolean energyViz = false;
        boolean autoOrbit = false;
        boolean exportJson = true;
        boolean exportAdm = true;
        boolean exportDamf = true;
        // 4.0.50：当前处理的双声道轨道（主音源片段）与输出方式 0=新增轨道 / 1=改写当前轨道
        Clip primaryClip;
        int outputMode = 0;
        final CyrSpatialEngine.Params p = new CyrSpatialEngine.Params();

        void syncParams() {
            p.roomW = roomW;
            p.roomD = roomD;
            p.roomH = roomH;
            p.layout = layout;
            p.reflections = reflAmt;
            p.reverb = revAmt;
            p.rt60Scale = rt60Scale;
            p.distAtten = distAtten;
            p.lfeCutoff = lfeCutoff;
            p.listenerYaw = listenerYaw;
            p.listenerPitch = listenerPitch;
            p.listenerRoll = listenerRoll;
            p.binauralProfile = binauralProfile;
            p.hrtfPreset = hrtfPreset;
            p.threads = renderThreads;
            p.chunkSeconds = chunkSeconds;
            p.chunkMemoryMb = 40;
        }

        Obj selectedObj() {
            if (objects.isEmpty()) return null;
            if (selected < 0) selected = 0;
            if (selected >= objects.size()) selected = objects.size() - 1;
            return objects.get(selected);
        }
    }

    private static SceneState buildInitialState(Object selectedClip) {
        SceneState st = new SceneState();
        st.roomW = 6f;
        st.roomD = 5f;
        st.roomH = 3f;
        st.layout = CyrSpatialEngine.LAYOUT_514;
        st.camYaw = 35f;
        st.camPitch = 24f;
        st.camZoom = 1f;

        populateObjects(st, selectedClip);
        return st;
    }

    /** 按主音源片段重建对象：主片段 + 时间重叠的其他片段（最多 8 个）。切换音源轨道时也调用此方法。 */
    private static void populateObjects(SceneState st, Object selectedClip) {
        st.objects.clear();
        st.primaryClip = selectedClip instanceof Clip ? (Clip) selectedClip : null;
        st.selected = 0;
        if (selectedClip == null) {
            st.syncParams();
            return;
        }
        List<Object> chosen = new ArrayList<>();
        chosen.add(selectedClip);
        int selStart = 0, selLen = 1;
        if (selectedClip instanceof Clip) {
            Clip sc = (Clip) selectedClip;
            selStart = Math.max(0, sc.getTimelineStart());
            selLen = Math.max(1, sc.getLength());
        }
        try {
            List<Object> all = CyrFfmpeg.editableClips();
            if (all != null) {
                for (int i = 0; i < all.size() && chosen.size() < 8; i++) {
                    Object c = all.get(i);
                    if (c == null || chosen.contains(c) || !(c instanceof Clip)) continue;
                    Clip cl = (Clip) c;
                    int s = Math.max(0, cl.getTimelineStart());
                    int l = Math.max(1, cl.getLength());
                    if (s < selStart + selLen && s + l > selStart) chosen.add(c);
                }
            }
        } catch (Throwable ignored) { }
        for (int i = 0; i < chosen.size() && i < 8; i++) {
            Object c = chosen.get(i);
            String cn = "";
            try { cn = CyrFfmpeg.clipNameOf(c); } catch (Throwable ignored) { }
            if (cn == null || cn.trim().isEmpty()) cn = "片段 " + (i + 1);
            // 4.0.58：多声道 CYL 导入后的片段（3~8 声道）按 FLAC 多声道语义展开为逐声道床对象；
            // 解码源 WAV 已在 CyrFfmpeg.SOURCES 登记，声道 3+ 直接分块读取，不再只取 L/R。
            PcmBuffer cpcm = null;
            int cch = 0;
            boolean expand = false;
            try {
                cpcm = CyrFfmpeg.clipPcmOf(c);
                cch = cpcm == null ? 0 : cpcm.getChannels();
                expand = cch > 2 && cch <= 8 && CyrFfmpeg.pcmSourceFile(cpcm) != null;
            } catch (Throwable ignored) { }
            int parts = expand ? cch : 1;
            for (int pc = 0; pc < parts && st.objects.size() < 16; pc++) {
                Obj o = new Obj();
                o.clip = c;
                o.source = cn;
                int seq = st.objects.size();
                if (expand) {
                    o.pcm = cpcm;
                    o.channelIndex = pc;
                    String chn = Panel.bedChannelName(cch, pc);
                    o.name = (i == 0 ? "主对象" : "对象 " + (i + 1)) + " · " + shortText(cn, 10) + "·" + chn;
                    float[] pos = Panel.bedPosition(cch, pc);
                    o.nx = pos[0];
                    o.ny = pos[1];
                    o.nz = pos[2];
                    o.gainDb = "LFE".equals(chn) ? -3f : 0f;
                    o.spread = 0.20f;
                } else {
                    o.name = (i == 0 ? "主对象" : "对象 " + (i + 1)) + " · " + shortText(cn, 14);
                    float[] pos = DEFAULT_POS[seq % DEFAULT_POS.length];
                    o.nx = pos[0];
                    o.ny = pos[1];
                    o.nz = pos[2];
                    o.gainDb = 0f;
                    o.spread = 0.25f;
                }
                o.colorIndex = seq % PALETTE.length;
                o.enabled = true;
                st.objects.add(o);
            }
        }
        st.syncParams();
    }

    // ============================================================ 弹窗

    private static void showDialog(final Activity a, final Object state, final Object selectedClip) {
        try { if (dialog != null) dialog.dismiss(); } catch (Throwable ignored) { }
        dialog = null;
        applying = false;

        final SceneState st = buildInitialState(selectedClip);
        final android.util.DisplayMetrics dm = a.getResources().getDisplayMetrics();
        final int sw = dm.widthPixels;
        final int sh = dm.heightPixels;

        FrameLayout frame = new FrameLayout(a);
        frame.setBackground(roundedBg(a, 16, "#F21B222D", "#40FFFFFF"));

        // 舞台：普通窗口与全屏都用同一份场景 / 控制区，全屏时场景铺满、控制区移到右侧面板
        FrameLayout stage = new FrameLayout(a);
        frame.addView(stage, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout normalRoot = new LinearLayout(a);
        normalRoot.setOrientation(LinearLayout.VERTICAL);
        normalRoot.setPadding(dp(a, 16), dp(a, 13), dp(a, 16), dp(a, 12));
        stage.addView(normalRoot, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // ---------- 标题栏（拖动区）
        LinearLayout header = new LinearLayout(a);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.TOP);
        LinearLayout titleBox = new LinearLayout(a);
        titleBox.setOrientation(LinearLayout.VERTICAL);
        TextView title = new TextView(a);
        title.setText("全景声 · 3D 声场");
        title.setTextSize(17);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(Color.parseColor("#F2F7FF"));
        titleBox.addView(title);
        TextView source = new TextView(a);
        source.setText("对象式 Object-based · 顶部拖动 · 右下角缩放");
        source.setTextSize(10);
        source.setTextColor(Color.parseColor("#8FA6BB"));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = dp(a, 2);
        titleBox.addView(source, slp);
        header.addView(titleBox, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView close = new TextView(a);
        close.setText("✕");
        close.setTextSize(17);
        close.setTextColor(Color.parseColor("#D9E6F2"));
        close.setGravity(Gravity.CENTER);
        close.setPadding(dp(a, 8), dp(a, 2), dp(a, 4), dp(a, 8));
        header.addView(close, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        normalRoot.addView(header);

        // 上方 3D 场景容器（场景 + 右下角全屏按钮）
        FrameLayout sceneWrap = new FrameLayout(a);
        LinearLayout.LayoutParams swlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(a, 228));
        swlp.topMargin = dp(a, 6);
        normalRoot.addView(sceneWrap, swlp);

        // 控制区（普通模式在场景下方；全屏模式整体移到右侧面板）
        LinearLayout ctlBox = new LinearLayout(a);
        ctlBox.setOrientation(LinearLayout.VERTICAL);
        normalRoot.addView(ctlBox, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        final Panel panel = new Panel(a, state, st);
        panel.frameView = frame;
        panel.buildBody(stage, normalRoot, sceneWrap, ctlBox);

        // 全屏右侧展开的效果调节面板（半透明深色，左侧仍可看到全屏声场并操作视角）
        LinearLayout rightPanel = new LinearLayout(a);
        rightPanel.setOrientation(LinearLayout.VERTICAL);
        rightPanel.setPadding(dp(a, 10), dp(a, 10), dp(a, 10), dp(a, 10));
        GradientDrawable rpBg = new GradientDrawable();
        rpBg.setColor(Color.parseColor("#F21B222D"));
        rpBg.setCornerRadius(dp(a, 14));
        rpBg.setStroke(dp(a, 1), Color.parseColor("#40FFFFFF"));
        rightPanel.setBackground(rpBg);
        rightPanel.setVisibility(View.GONE);
        int rpW = Math.min(sw, Math.min(dp(a, 390), Math.max(dp(a, 300), (int) (sw * 0.48f))));
        FrameLayout.LayoutParams rplp = new FrameLayout.LayoutParams(rpW, ViewGroup.LayoutParams.MATCH_PARENT);
        rplp.gravity = Gravity.END;
        stage.addView(rightPanel, rplp);
        panel.rightPanel = rightPanel;

        // 全屏退出按钮（左上角，浮在场景上）
        Button exitBtn = smallButton(a, "退出全屏", true, false);
        exitBtn.setTextSize(11);
        FrameLayout.LayoutParams elp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(a, 32));
        elp.gravity = Gravity.TOP | Gravity.START;
        elp.leftMargin = dp(a, 10);
        // 下移避开场景左上角的对象信息 HUD，避免文字与按钮重叠
        elp.topMargin = dp(a, 62);
        stage.addView(exitBtn, elp);
        exitBtn.setVisibility(View.GONE);
        panel.exitBtn = exitBtn;
        exitBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { panel.toggleFullscreen(); }
        });

        // 全屏右侧调节面板收起后，右上角的「调节 ▸」重新展开按钮
        Button rpExpand = smallButton(a, "调节 ▸", true, false);
        rpExpand.setTextSize(10.5f);
        FrameLayout.LayoutParams relp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, dp(a, 30));
        relp.gravity = Gravity.TOP | Gravity.END;
        relp.rightMargin = dp(a, 12);
        relp.topMargin = dp(a, 12);
        stage.addView(rpExpand, relp);
        rpExpand.setVisibility(View.GONE);
        panel.rpExpandBtn = rpExpand;
        rpExpand.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { panel.setRightCollapsed(false); }
        });

        // ---------- 底部按钮
        LinearLayout bottomRow = new LinearLayout(a);
        bottomRow.setOrientation(LinearLayout.HORIZONTAL);
        bottomRow.setGravity(Gravity.CENTER_VERTICAL);
        Button reset = smallButton(a, "重置", false, false);
        reset.setTextSize(12);
        bottomRow.addView(reset, new LinearLayout.LayoutParams(dp(a, 48), dp(a, 36)));
        Button preview = smallButton(a, "预览", false, false);
        preview.setTextSize(11.5f);
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(dp(a, 72), dp(a, 36));
        plp.leftMargin = dp(a, 4);
        bottomRow.addView(preview, plp);
        View spacer = new View(a);
        bottomRow.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
        Button cancel = smallButton(a, "取消", false, false);
        cancel.setTextSize(12);
        bottomRow.addView(cancel, new LinearLayout.LayoutParams(dp(a, 48), dp(a, 36)));
        panel.apply = smallButton(a, "生成全景声轨", true, false);
        panel.apply.setTextSize(11.5f);
        panel.apply.setTypeface(Typeface.DEFAULT_BOLD);
        LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(dp(a, 98), dp(a, 36));
        alp.leftMargin = dp(a, 4);
        alp.rightMargin = dp(a, 8);
        bottomRow.addView(panel.apply, alp);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.topMargin = dp(a, 8);
        ctlBox.addView(bottomRow, blp);
        panel.reset = reset;
        panel.cancel = cancel;
        panel.btnPreview = preview;

        // ---------- 右下角缩放手柄
        View grip = new View(a) {
            @Override protected void onDraw(Canvas canvas) {
                super.onDraw(canvas);
                Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
                p.setColor(Color.parseColor("#73FFFFFF"));
                p.setStrokeWidth(Math.max(1f, dpg(getContext(), 1.2f)));
                float w = getWidth(), h = getHeight();
                float inset = dpg(getContext(), 3f);
                float a1 = dpg(getContext(), 6f), a2 = dpg(getContext(), 12f), a3 = dpg(getContext(), 18f);
                canvas.drawLine(w - inset, h - inset - a2, w - inset - a2, h - inset, p);
                canvas.drawLine(w - inset, h - inset - a1, w - inset - a1, h - inset, p);
                canvas.drawLine(w - inset, h - inset - a3, w - inset - a3, h - inset, p);
            }
        };
        FrameLayout.LayoutParams glp = new FrameLayout.LayoutParams(dp(a, 28), dp(a, 28));
        glp.gravity = Gravity.BOTTOM | Gravity.END;
        frame.addView(grip, glp);
        panel.gripView = grip;

        // ---------- 窗口
        Dialog d = new Dialog(a);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);
        d.setContentView(frame);
        // 点击窗口外（变暗背景）不关闭窗口，仅右上角 ✕ 关闭，避免误触丢失正在编辑的声场
        d.setCanceledOnTouchOutside(false);
        final Window w = d.getWindow();
        final WindowManager.LayoutParams lp;
        final int initW = Math.min(sw - dp(a, 10),
                Math.max(dp(a, 320), Math.min((int) (sw * 0.96f), dp(a, 500))));
        final int initH = Math.min((int) (sh * 0.94f), Math.max(dp(a, 560), dp(a, 800)));
        final int minW = Math.min(dp(a, 300), sw - dp(a, 10));
        final int minH = Math.min(dp(a, 520), sh - dp(a, 64));
        if (w != null) {
            w.setBackgroundDrawable(new ColorDrawable(0));
            w.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            lp = w.getAttributes();
            lp.width = initW;
            lp.height = initH;
            lp.gravity = Gravity.TOP | Gravity.START;
            lp.x = Math.max(0, (sw - initW) / 2);
            lp.y = Math.max(0, (sh - initH) / 2);
            lp.dimAmount = 0.55f;
            w.setAttributes(lp);
        } else {
            lp = null;
        }
        final int[] curW = {initW};
        final int[] curH = {initH};
        final int[] curX = {lp != null ? lp.x : 0};
        final int[] curY = {lp != null ? lp.y : 0};
        panel.hostDialog = d;
        panel.winLp = lp;
        panel.curW = curW;
        panel.curH = curH;
        panel.curX = curX;
        panel.curY = curY;
        panel.screenW = sw;
        panel.screenH = sh;

        titleBox.setClickable(true);
        titleBox.setOnTouchListener(new View.OnTouchListener() {
            float downRawX, downRawY;
            int startX, startY;

            @Override public boolean onTouch(View v, MotionEvent e) {
                if (lp == null || w == null || panel.fullscreen) return false;
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downRawX = e.getRawX();
                        downRawY = e.getRawY();
                        startX = curX[0];
                        startY = curY[0];
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        int nx = startX + Math.round(e.getRawX() - downRawX);
                        int ny = startY + Math.round(e.getRawY() - downRawY);
                        int maxX = Math.max(0, sw - dp(a, 80));
                        int maxY = Math.max(0, sh - dp(a, 80));
                        int minX = -Math.max(0, curW[0] - dp(a, 80));
                        nx = Math.max(minX, Math.min(maxX, nx));
                        ny = Math.max(0, Math.min(maxY, ny));
                        curX[0] = nx;
                        curY[0] = ny;
                        lp.x = nx;
                        lp.y = ny;
                        w.setAttributes(lp);
                        return true;
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        return true;
                }
                return false;
            }
        });

        grip.setOnTouchListener(new View.OnTouchListener() {
            float downRawX, downRawY;
            int startW, startH;

            @Override public boolean onTouch(View v, MotionEvent e) {
                if (lp == null || w == null || panel.fullscreen) return false;
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downRawX = e.getRawX();
                        downRawY = e.getRawY();
                        startW = curW[0];
                        startH = curH[0];
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        int maxW = Math.max(minW, sw - curX[0] - dp(a, 8));
                        int maxH = Math.max(minH, sh - curY[0] - dp(a, 24));
                        int nw = startW + Math.round(e.getRawX() - downRawX);
                        int nh = startH + Math.round(e.getRawY() - downRawY);
                        nw = Math.max(minW, Math.min(maxW, nw));
                        nh = Math.max(minH, Math.min(maxH, nh));
                        curW[0] = nw;
                        curH[0] = nh;
                        lp.width = nw;
                        lp.height = nh;
                        w.setAttributes(lp);
                        return true;
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        return true;
                }
                return false;
            }
        });

        close.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                panel.stopPreview(true);
                if (dialog != null) dialog.dismiss();
            }
        });
        cancel.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                panel.stopPreview(true);
                if (dialog != null) dialog.dismiss();
            }
        });
        reset.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                panel.resetScene();
            }
        });
        preview.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                panel.beginPreview();
            }
        });
        panel.apply.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                panel.beginApply();
            }
        });

        d.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override public void onDismiss(DialogInterface di) {
                panel.stopPreview(true);
                if (dialog == d) dialog = null;
                panel.fullscreen = false;
            }
        });
        dialog = d;
        d.show();
        panel.refreshAll();
    }

    private static GradientDrawable roundedBg(Context c, float radiusDp, String fill, String stroke) {
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor(fill));
        bg.setCornerRadius(dp(c, (int) Math.ceil(radiusDp)));
        bg.setStroke(dp(c, 1), Color.parseColor(stroke));
        return bg;
    }

    // ============================================================ 面板控制

    private static final class Panel implements SpatialView.Listener {
        final Activity a;
        final Object state;
        final SceneState st;

        SpatialView scene;
        TextView tvSel, tvSel2, tvObjFx, tvRoom, tvRoomAc, tvCount, status, tvExport, tvPerf;
        Button apply, reset, cancel, enableBtn, btnLock;
        Button[] layoutBtns;
        Button[] tabBtns;
        Button[] btnHrtf = new Button[3];
        Button[] btnProfile = new Button[3];
        Button[] btnExport = new Button[3];
        Button btnEnergy, btnAuto, btnCamReset, btnPreview;
        Button fullBtn, exitBtn, rpExpandBtn;
        LinearLayout objRow, pageHost;
        LinearLayout[] pages = new LinearLayout[4];
        ScrollView pageScroll;
        final List<SliderCtl> sliders = new ArrayList<>();
        int activeTab = 0;
        boolean updating;
        // 全屏 / 窗口容器
        FrameLayout stage, sceneWrap;
        LinearLayout normalRoot, ctlBox, rightPanel;
        FrameLayout frameView;
        View gripView;
        Dialog hostDialog;
        WindowManager.LayoutParams winLp;
        int[] curW, curH, curX, curY;
        int screenW, screenH;
        boolean fullscreen, rightCollapsed;
        // 当前双声道轨道选择 / 输出模式
        TextView tvSrcTrack;
        Button btnSrc, btnOut;
        // 流式预览
        private Thread previewThread;
        private volatile boolean previewing, previewStop;
        private volatile int previewGen;
        private volatile AudioTrack previewTrack;

        interface FGetter { float get(); }
        interface FSetter { void set(float v); }
        interface FFmt { String fmt(float v); }

        static final class SliderCtl {
            SeekBar sb;
            TextView tv;
            float min, max;
            FGetter get;
            FSetter set;
            FFmt fmt;
        }

        Panel(Activity a, Object state, SceneState st) {
            this.a = a;
            this.state = state;
            this.st = st;
        }

        // ---------------------------------------------------- 主体布局

        void buildBody(FrameLayout stage, LinearLayout normalRoot, FrameLayout sceneWrap, LinearLayout ctlBox) {
            this.stage = stage;
            this.normalRoot = normalRoot;
            this.sceneWrap = sceneWrap;
            this.ctlBox = ctlBox;
            // 固定 3D 场景（视角摇杆 / 对象拖拽 / 双指缩放都在这里面）
            scene = new SpatialView(a, st);
            scene.setListener(this);
            sceneWrap.addView(scene, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            // 上方场景区域右下角：全屏按钮（全屏后整个屏幕成为空间预览，右侧展开效果调节区）
            fullBtn = smallButton(a, "全屏", false, false);
            fullBtn.setTextSize(9.8f);
            fullBtn.setPadding(0, 0, 0, 0);
            fullBtn.setMinWidth(0);
            fullBtn.setMinHeight(0);
            FrameLayout.LayoutParams fblp = new FrameLayout.LayoutParams(dp(a, 58), dp(a, 27));
            fblp.gravity = Gravity.BOTTOM | Gravity.END;
            fblp.rightMargin = dp(a, 6);
            fblp.bottomMargin = dp(a, 6);
            sceneWrap.addView(fullBtn, fblp);
            fullBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { toggleFullscreen(); }
            });

            // 场景下的快捷工具条
            LinearLayout tools = new LinearLayout(a);
            tools.setOrientation(LinearLayout.HORIZONTAL);
            tools.setGravity(Gravity.CENTER_VERTICAL);
            btnEnergy = smallButton(a, "能量图", false, false);
            btnAuto = smallButton(a, "自动旋转", false, false);
            btnCamReset = smallButton(a, "复位视角", false, false);
            addRowBtn(tools, btnEnergy, 1f, 5, 28, 10);
            addRowBtn(tools, btnAuto, 1f, 5, 28, 10);
            addRowBtn(tools, btnCamReset, 1f, 0, 28, 10);
            ctlBox.addView(tools, topWrap(5));
            btnEnergy.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { toggleEnergy(); }
            });
            btnAuto.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { toggleAutoOrbit(); }
            });
            btnCamReset.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    st.autoOrbit = false;
                    if (scene != null) {
                        scene.setAutoOrbit(false);
                        scene.resetCamera();
                    }
                    updateToolButtons();
                    setStatus("视角已复位：偏航 35° / 俯仰 24° / 缩放 1.0×");
                }
            });

            // 分页标签
            HorizontalScrollView tabHsv = new HorizontalScrollView(a);
            tabHsv.setHorizontalScrollBarEnabled(false);
            LinearLayout tabRow = new LinearLayout(a);
            tabRow.setOrientation(LinearLayout.HORIZONTAL);
            tabHsv.addView(tabRow, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            String[] tabNames = {"对象", "房间", "声场", "互通"};
            tabBtns = new Button[tabNames.length];
            for (int i = 0; i < tabNames.length; i++) {
                final int idx = i;
                Button b = smallButton(a, tabNames[i], false, false);
                b.setTextSize(11.5f);
                b.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { switchTab(idx); }
                });
                tabBtns[i] = b;
                LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, dp(a, 30), 1f);
                tlp.rightMargin = i < tabNames.length - 1 ? dp(a, 5) : 0;
                tabRow.addView(b, tlp);
            }
            ctlBox.addView(tabHsv, topWrap(5));

            // 分页内容滚动区
            pageScroll = new ScrollView(a);
            pageScroll.setVerticalScrollBarEnabled(true);
            pageScroll.setOverScrollMode(View.OVER_SCROLL_IF_CONTENT_SCROLLS);
            pageHost = new LinearLayout(a);
            pageHost.setOrientation(LinearLayout.VERTICAL);
            pageScroll.addView(pageHost, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            ctlBox.addView(pageScroll, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
            for (int i = 0; i < pages.length; i++) {
                pages[i] = new LinearLayout(a);
                pages[i].setOrientation(LinearLayout.VERTICAL);
                pages[i].setVisibility(i == 0 ? View.VISIBLE : View.GONE);
                pageHost.addView(pages[i], new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
            buildObjectPage(pages[0]);
            buildRoomPage(pages[1]);
            buildFieldPage(pages[2]);
            buildExportPage(pages[3]);
            switchTab(0);

            // 固定状态条
            status = new TextView(a);
            status.setTextSize(9.8f);
            status.setTextColor(Color.parseColor("#8FA6BB"));
            status.setMaxLines(3);
            status.setLineSpacing((int) dpg(a, 1.3f), 1f);
            status.setPadding(dp(a, 2), dp(a, 3), dp(a, 2), dp(a, 2));
            ctlBox.addView(status, topWrap(1));
            status.setText("拖场景空白/摇杆移动视角，双指缩放；点立方体六面或拖彩色对象定位出声点；所有对象按房间与布局自动换算。");
        }

        void buildObjectPage(LinearLayout p) {
            // 当前双声道轨道（音源）选择 + 输出模式
            LinearLayout srcCard = new LinearLayout(a);
            srcCard.setOrientation(LinearLayout.VERTICAL);
            srcCard.setPadding(dp(a, 10), dp(a, 8), dp(a, 10), dp(a, 8));
            srcCard.setBackground(roundedBg(a, 8, "#2A0E2233", "#334FC3F7"));
            tvSrcTrack = infoText(10.8f, 0xFF8FD8FF, true);
            srcCard.addView(tvSrcTrack);
            LinearLayout srcBtns = new LinearLayout(a);
            srcBtns.setOrientation(LinearLayout.HORIZONTAL);
            btnSrc = smallButton(a, "切换音源轨道…", false, false);
            btnSrc.setTextSize(10.5f);
            btnOut = smallButton(a, "输出：新增全景声轨", false, false);
            btnOut.setTextSize(10.5f);
            addRowBtn(srcBtns, btnSrc, 1f, 6, 30, 10.5f);
            addRowBtn(srcBtns, btnOut, 1.15f, 0, 30, 10.5f);
            srcCard.addView(srcBtns, topWrap(6));
            p.addView(srcCard, topWrap(8));
            btnSrc.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { showSourceChooser(); }
            });
            btnOut.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { toggleOutputMode(); }
            });

            LinearLayout infoCard = new LinearLayout(a);
            infoCard.setOrientation(LinearLayout.VERTICAL);
            infoCard.setPadding(dp(a, 10), dp(a, 8), dp(a, 10), dp(a, 8));
            GradientDrawable cardBg = new GradientDrawable();
            cardBg.setColor(Color.parseColor("#33000000"));
            cardBg.setCornerRadius(dp(a, 8));
            cardBg.setStroke(dp(a, 1), Color.parseColor("#33FFFFFF"));
            infoCard.setBackground(cardBg);
            tvSel = infoText(11.5f, 0xFFF2F7FF, true);
            tvSel2 = infoText(10.3f, 0xFF8FD8FF, false);
            tvObjFx = infoText(10.1f, 0xFFB8C7D6, false);
            tvRoom = infoText(10.1f, 0xFFB8C7D6, false);
            infoCard.addView(tvSel);
            infoCard.addView(tvSel2, topWrap(2));
            infoCard.addView(tvObjFx, topWrap(2));
            infoCard.addView(tvRoom, topWrap(2));
            p.addView(infoCard, topWrap(8));

            LinearLayout objHead = new LinearLayout(a);
            objHead.setOrientation(LinearLayout.HORIZONTAL);
            objHead.setGravity(Gravity.CENTER_VERTICAL);
            TextView objTitle = label("声音对象 · Object-based（点击选择）", 11, 0xFF9FB0C2);
            objHead.addView(objTitle, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            tvCount = label("", 10.5f, 0xFF8FD8FF);
            objHead.addView(tvCount, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            p.addView(objHead, topWrap(9));

            HorizontalScrollView hsv = new HorizontalScrollView(a);
            hsv.setHorizontalScrollBarEnabled(false);
            objRow = new LinearLayout(a);
            objRow.setOrientation(LinearLayout.HORIZONTAL);
            hsv.addView(objRow, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            p.addView(hsv, topWrap(5));

            LinearLayout objActions = new LinearLayout(a);
            objActions.setOrientation(LinearLayout.HORIZONTAL);
            Button dup = smallButton(a, "＋ 复制对象", false, false);
            Button del = smallButton(a, "－ 删除对象", false, false);
            enableBtn = smallButton(a, "启用 / 静音", false, false);
            addRowBtn(objActions, dup, 1f, 6, 32, 10.5f);
            addRowBtn(objActions, del, 1f, 6, 32, 10.5f);
            addRowBtn(objActions, enableBtn, 1f, 0, 32, 10.5f);
            p.addView(objActions, topWrap(5));
            dup.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { duplicateSelected(); }
            });
            del.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { deleteSelected(); }
            });
            enableBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { toggleSelectedEnabled(); }
            });

            // 4.0.51：把一段独立音频（任意格式，自动下混为双声道）当成一个 3D 声源对象加入场景
            Button addSrc = smallButton(a, "＋ 添加一段音频为声源（整段 = 1 个对象）", true, false);
            addSrc.setTextSize(10.8f);
            addSrc.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { pickAudioSource(); }
            });
            p.addView(addSrc, topWrapHeight(5, dp(a, 32)));

            p.addView(sectionLabel("快速方位 · 作用于当前选中对象（也可点立方体六面）"), topWrap(9));
            LinearLayout dirRow = new LinearLayout(a);
            dirRow.setOrientation(LinearLayout.HORIZONTAL);
            final String[] dirNames = {"前", "后", "左", "右", "上", "下"};
            for (int i = 0; i < dirNames.length; i++) {
                final int which = i;
                Button b = smallButton(a, dirNames[i], false, false);
                b.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { quickDirection(which); }
                });
                addRowBtn(dirRow, b, 1f, i < dirNames.length - 1 ? 5 : 0, 30, 10.5f);
            }
            p.addView(dirRow, topWrap(5));

            p.addView(sectionLabel("选中对象元数据 · 高度 / 增益 / 宽度 / 发散 / 遮挡 / 近场 / 区域排除"), topWrap(9));
            addSlider(p, "声源高", 0f, 1f,
                    new FGetter() { public float get() { Obj o = st.selectedObj(); return o != null ? o.ny : 0.5f; } },
                    new FSetter() { public void set(float v) { Obj o = st.selectedObj(); if (o != null) o.ny = clamp(v, 0.03f, 0.97f); } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%.2fm", v * st.roomH); } });
            addSlider(p, "对象增益", -24f, 12f,
                    new FGetter() { public float get() { Obj o = st.selectedObj(); return o != null ? o.gainDb : 0f; } },
                    new FSetter() { public void set(float v) { Obj o = st.selectedObj(); if (o != null) o.gainDb = v; } },
                    new FFmt() { public String fmt(float v) { return formatGain(v); } });
            addSlider(p, "对象宽度", 0f, 1f,
                    new FGetter() { public float get() { Obj o = st.selectedObj(); return o != null ? o.spread : 0.25f; } },
                    new FSetter() { public void set(float v) { Obj o = st.selectedObj(); if (o != null) o.spread = clamp(v, 0f, 1f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v * 100f) + "%"; } });
            addSlider(p, "对象发散", 0f, 1f,
                    new FGetter() { public float get() { Obj o = st.selectedObj(); return o != null ? o.divergence : 0f; } },
                    new FSetter() { public void set(float v) { Obj o = st.selectedObj(); if (o != null) o.divergence = clamp(v, 0f, 1f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v * 100f) + "%"; } });
            addSlider(p, "遮挡", 0f, 1f,
                    new FGetter() { public float get() { Obj o = st.selectedObj(); return o != null ? o.occlusion : 0f; } },
                    new FSetter() { public void set(float v) { Obj o = st.selectedObj(); if (o != null) o.occlusion = clamp(v, 0f, 1f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v * 100f) + "%"; } });
            addSlider(p, "近场效应", 0f, 1f,
                    new FGetter() { public float get() { Obj o = st.selectedObj(); return o != null ? o.nearField : 0f; } },
                    new FSetter() { public void set(float v) { Obj o = st.selectedObj(); if (o != null) o.nearField = clamp(v, 0f, 1f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v * 100f) + "%"; } });
            addSlider(p, "区域排除", 0f, 1f,
                    new FGetter() { public float get() { Obj o = st.selectedObj(); return o != null ? o.zone : 0f; } },
                    new FSetter() { public void set(float v) { Obj o = st.selectedObj(); if (o != null) o.zone = clamp(v, 0f, 1f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v * 100f) + "%"; } });

            btnLock = smallButton(a, "通道锁定 ChannelLock：关", false, false);
            btnLock.setTextSize(10.5f);
            btnLock.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { toggleChannelLock(); }
            });
            p.addView(btnLock, topWrapHeight(5, dp(a, 30)));
            TextView note = label("宽度 Spread / 发散 Divergence 控制对象体积；遮挡=直达低通+衰减；近场=贴近听者时低频增强；区域排除会压制对侧扬声器；通道锁定会锁定到最近扬声器（libspatialaudio 思路）。", 9.5f, 0xFF8FA6BB);
            note.setLineSpacing((int) dpg(a, 1.3f), 1f);
            p.addView(note, topWrap(4));
        }

        void buildRoomPage(LinearLayout p) {
            p.addView(sectionLabel("房间尺寸 · 改尺寸后对象位置 / 距离 / 远近自动换算"), topWrap(8));
            addSlider(p, "房间宽", 3f, 12f,
                    new FGetter() { public float get() { return st.roomW; } },
                    new FSetter() { public void set(float v) { st.roomW = v; } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%.1fm", v); } });
            addSlider(p, "房间深", 3f, 12f,
                    new FGetter() { public float get() { return st.roomD; } },
                    new FSetter() { public void set(float v) { st.roomD = v; } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%.1fm", v); } });
            addSlider(p, "房间高", 2.2f, 6f,
                    new FGetter() { public float get() { return st.roomH; } },
                    new FSetter() { public void set(float v) { st.roomH = v; } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%.1fm", v); } });

            tvRoomAc = infoText(10.1f, 0xFF8FD8FF, false);
            tvRoomAc.setPadding(dp(a, 9), dp(a, 6), dp(a, 9), dp(a, 6));
            GradientDrawable acBg = new GradientDrawable();
            acBg.setColor(Color.parseColor("#26000000"));
            acBg.setCornerRadius(dp(a, 7));
            acBg.setStroke(dp(a, 1), Color.parseColor("#22FFFFFF"));
            tvRoomAc.setBackground(acBg);
            p.addView(tvRoomAc, topWrap(6));

            p.addView(sectionLabel("房间声学 · 镜像反射 / RT60 / 混响 / 距离衰减 / LFE"), topWrap(9));
            addSlider(p, "早期反射", 0f, 1f,
                    new FGetter() { public float get() { return st.reflAmt; } },
                    new FSetter() { public void set(float v) { st.reflAmt = clamp(v, 0f, 1f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v * 100f) + "%"; } });
            addSlider(p, "混响量（湿声）", 0f, 1f,
                    new FGetter() { public float get() { return st.revAmt; } },
                    new FSetter() { public void set(float v) { st.revAmt = clamp(v, 0f, 1f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v * 100f) + "%"; } });
            addSlider(p, "RT60 倍率", 0.5f, 1.8f,
                    new FGetter() { public float get() { return st.rt60Scale; } },
                    new FSetter() { public void set(float v) { st.rt60Scale = clamp(v, 0.5f, 1.8f); } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%.2f×", v); } });
            addSlider(p, "距离衰减", 0f, 1f,
                    new FGetter() { public float get() { return st.distAtten; } },
                    new FSetter() { public void set(float v) { st.distAtten = clamp(v, 0f, 1f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v * 100f) + "%"; } });
            addSlider(p, "LFE 分频", 60f, 200f,
                    new FGetter() { public float get() { return st.lfeCutoff; } },
                    new FSetter() { public void set(float v) { st.lfeCutoff = clamp(v, 60f, 200f); } },
                    new FFmt() { public String fmt(float v) { return Math.round(v) + "Hz"; } });
            TextView note = label("房间尺寸与 RT60 为 Sabine 自动估算；早期反射来自 6 面墙一阶镜像源，混响为 4 梳状 + 2 全通 Schroeder/FDN 结构。调低反射/混响可做更干的声场，调高可模拟大空间或 OBR Reverberant 配置；混响量即湿声强度，默认 50% 已有明显湿声，100% 为浓混响。", 9.5f, 0xFF8FA6BB);
            note.setLineSpacing((int) dpg(a, 1.3f), 1f);
            p.addView(note, topWrap(5));

            p.addView(sectionLabel("并行渲染 · 多线程分块 / OOM 防护"), topWrap(9));
            final int uiCores = Math.max(1, Runtime.getRuntime().availableProcessors());
            final int uiAuto = Math.max(1, uiCores - 1 - (uiCores >= 4 ? 1 : 0));
            final int uiMaxThreads = Math.max(1, Math.min(8, uiCores));
            addSlider(p, "并行线程", 0f, uiMaxThreads,
                    new FGetter() { public float get() { return st.renderThreads; } },
                    new FSetter() { public void set(float v) { st.renderThreads = Math.max(0, Math.min(16, Math.round(v))); } },
                    new FFmt() { public String fmt(float v) {
                        int n = Math.round(v);
                        return n <= 0 ? "自动（" + uiAuto + " 工作线程）" : n + " 线程";
                    } });
            addSlider(p, "分块时长", 0.5f, 4f,
                    new FGetter() { public float get() { return st.chunkSeconds; } },
                    new FSetter() { public void set(float v) { st.chunkSeconds = clamp(v, 0.5f, 4f); } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%.1f 秒/块", v); } });
            tvPerf = infoText(9.6f, 0xFFB8E986, false);
            tvPerf.setPadding(dp(a, 9), dp(a, 6), dp(a, 9), dp(a, 6));
            GradientDrawable perfBg = new GradientDrawable();
            perfBg.setColor(Color.parseColor("#22102A18"));
            perfBg.setCornerRadius(dp(a, 7));
            perfBg.setStroke(dp(a, 1), Color.parseColor("#334CC86A"));
            tvPerf.setBackground(perfBg);
            p.addView(tvPerf, topWrap(6));
            TextView perfNote = label("流水线：多个 worker 并行计算每个时间块的对象直达 / 早期反射 / 混响输入；主线程只按顺序跑全局混响与写盘，混响状态跨块连续，不产生接缝；输出格式化再并行。分块缓存有 40MB 上限，长音频不再在 UI 线程预分配整段 L/R 浮点数组，OOM 会被捕获并给出提示，不再闪退。", 9.3f, 0xFF8FA6BB);
            perfNote.setLineSpacing((int) dpg(a, 1.3f), 1f);
            p.addView(perfNote, topWrap(4));
        }

        void buildFieldPage(LinearLayout p) {
            p.addView(sectionLabel("输出声道 / 场景式布局 · 自动换算声道数与方向"), topWrap(8));
            layoutBtns = new Button[CyrSpatialEngine.LAYOUTS.length];
            int cols = 2;
            int rows = (CyrSpatialEngine.LAYOUTS.length + cols - 1) / cols;
            for (int row = 0; row < rows; row++) {
                LinearLayout lr = new LinearLayout(a);
                lr.setOrientation(LinearLayout.HORIZONTAL);
                for (int col = 0; col < cols; col++) {
                    int idx = row * cols + col;
                    LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(0, dp(a, 32), 1f);
                    blp.rightMargin = col == 0 ? dp(a, 6) : 0;
                    if (idx < CyrSpatialEngine.LAYOUTS.length) {
                        final CyrSpatialEngine.Layout lay = CyrSpatialEngine.LAYOUTS[idx];
                        Button b = smallButton(a, lay.shortLabel + " · " + lay.channels + "ch", false, false);
                        b.setTextSize(10);
                        b.setSingleLine(true);
                        b.setOnClickListener(new View.OnClickListener() {
                            @Override public void onClick(View v) { setLayout(lay); }
                        });
                        layoutBtns[idx] = b;
                        lr.addView(b, blp);
                    } else {
                        lr.addView(new View(a), blp);
                    }
                }
                LinearLayout.LayoutParams lrlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                lrlp.topMargin = dp(a, row == 0 ? 5 : 4);
                p.addView(lr, lrlp);
            }
            TextView layNote = label("9.1.6 为 OAR / ROAR 扩展布局；AmbiX 1–3 阶为场景式（Scene-based）ACN / SN3D 输出（4 / 9 / 16 声道），可交给支持 AmbiX 的 DAW / 解码器。", 9.5f, 0xFF8FA6BB);
            layNote.setLineSpacing((int) dpg(a, 1.3f), 1f);
            p.addView(layNote, topWrap(4));

            p.addView(sectionLabel("双耳配置（OBR BinauralFilterProfile）"), topWrap(9));
            LinearLayout profRow = new LinearLayout(a);
            profRow.setOrientation(LinearLayout.HORIZONTAL);
            String[] profNames = {"直达 Direct", "环境 Ambient", "混响 Reverberant"};
            for (int i = 0; i < 3; i++) {
                final int idx = i;
                Button b = smallButton(a, profNames[i], false, false);
                b.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { setBinauralProfile(idx); }
                });
                btnProfile[i] = b;
                addRowBtn(profRow, b, 1f, i < 2 ? 5 : 0, 30, 10);
            }
            p.addView(profRow, topWrap(5));

            p.addView(sectionLabel("HRTF 预设（libmysofa / OBR 思路的参数化近似）"), topWrap(8));
            LinearLayout hrtfRow = new LinearLayout(a);
            hrtfRow.setOrientation(LinearLayout.HORIZONTAL);
            String[] hrtfNames = {"KEMAR", "SADIE II", "宽声场"};
            for (int i = 0; i < 3; i++) {
                final int idx = i;
                Button b = smallButton(a, hrtfNames[i], false, false);
                b.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { setHrtfPreset(idx); }
                });
                btnHrtf[i] = b;
                addRowBtn(hrtfRow, b, 1f, i < 2 ? 5 : 0, 30, 10.5f);
            }
            p.addView(hrtfRow, topWrap(5));

            p.addView(sectionLabel("头追 3DoF / 听者朝向（离线旋转整个声场）"), topWrap(9));
            addSlider(p, "听者偏航", -180f, 180f,
                    new FGetter() { public float get() { return st.listenerYaw; } },
                    new FSetter() { public void set(float v) { st.listenerYaw = clamp(v, -180f, 180f); } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%+.0f°", v); } });
            addSlider(p, "听者俯仰", -90f, 90f,
                    new FGetter() { public float get() { return st.listenerPitch; } },
                    new FSetter() { public void set(float v) { st.listenerPitch = clamp(v, -90f, 90f); } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%+.0f°", v); } });
            addSlider(p, "听者滚转", -90f, 90f,
                    new FGetter() { public float get() { return st.listenerRoll; } },
                    new FSetter() { public void set(float v) { st.listenerRoll = clamp(v, -90f, 90f); } },
                    new FFmt() { public String fmt(float v) { return String.format(Locale.US, "%+.0f°", v); } });
            Button resetListen = smallButton(a, "复位听者朝向（0° / 0° / 0°）", false, false);
            resetListen.setTextSize(10.5f);
            resetListen.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    st.listenerYaw = 0f;
                    st.listenerPitch = 0f;
                    st.listenerRoll = 0f;
                    st.syncParams();
                    syncSliders();
                    refreshLight();
                    setStatus("听者朝向已复位；头追旋转同时作用于双耳、多声道 panning 与 AmbiX 编码。");
                }
            });
            p.addView(resetListen, topWrapHeight(5, dp(a, 30)));
            TextView note = label("偏航正值=向右转头，俯仰正值=抬头，滚转正值=右倾。OBR / OAR / ROAR / Resonance Audio 的 3DoF 旋转思路；离线渲染时将整个声场相对听者旋转。", 9.5f, 0xFF8FA6BB);
            note.setLineSpacing((int) dpg(a, 1.3f), 1f);
            p.addView(note, topWrap(4));
        }

        void buildExportPage(LinearLayout p) {
            p.addView(sectionLabel("码流解码 · TrueHD / E-AC-3 JOC / Dolby Atmos"), topWrap(8));
            Button bDecode = smallButton(a, "选择文件并解码 TrueHD / E-AC-3 JOC", true, false);
            bDecode.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { pickStream(); }
            });
            p.addView(bDecode, topWrap(5));
            TextView decNote = label("支持 .thd / .truehd / .mlp / .eac3 / .ec3 / .ac3 与含其音轨的 .mkv / .m2ts / .ts / .mp4 / .m4a 容器。内置 FFmpeg truehd / mlp / eac3 解码器保留 5.1 / 7.1 / 7.1.4 多声道床并自动识别 JOC / Atmos profile；多声道床按 FL / FR / C / LFE / SL / SR… 自动生成 3D 对象（声道数据分块读取，不整条塞进堆内存）。普通导入音频入口同样已支持这些码流格式。", 9.5f, 0xFF8FA6BB);
            decNote.setLineSpacing((int) dpg(a, 1.3f), 1f);
            p.addView(decNote, topWrap(4));
            TextView decLimit = label("说明：FFmpeg 解码得到的是 TrueHD / E-AC-3 的标准多声道床；E-AC-3 JOC / TrueHD Atmos 的附加对象子流完整重建需要移植 OpenJOC 的 EMDF/OAMD 解码器，当前版本以检测 profile + 床声道对象化呈现，未声称恢复原始对象。", 9.3f, 0xFFC9A66B);
            decLimit.setLineSpacing((int) dpg(a, 1.3f), 1f);
            p.addView(decLimit, topWrap(3));

            p.addView(sectionLabel("渲染时一并写入的交换元数据"), topWrap(9));
            LinearLayout exRow = new LinearLayout(a);
            exRow.setOrientation(LinearLayout.HORIZONTAL);
            btnExport[0] = smallButton(a, "对象 JSON\n.objects.json", false, false);
            btnExport[1] = smallButton(a, "ADM XML\n.adm.xml", false, false);
            btnExport[2] = smallButton(a, "DAMF YAML\n.damf.yaml", false, false);
            for (int i = 0; i < 3; i++) {
                final int idx = i;
                btnExport[i].setTextSize(9.5f);
                btnExport[i].setLineSpacing(dp(a, 1), 1f);
                btnExport[i].setSingleLine(false);
                btnExport[i].setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { toggleExport(idx); }
                });
                addRowBtn(exRow, btnExport[i], 1f, i < 2 ? 5 : 0, 46, 9.5f);
            }
            p.addView(exRow, topWrap(5));
            tvExport = infoText(10.1f, 0xFF8FD8FF, false);
            p.addView(tvExport, topWrap(5));
            TextView jnote = label("WAV 始终内嵌 cyrO 对象元数据块。ADM XML 为 ITU-R BS.2076 风格简化交换版（libadm 思路）；DAMF YAML 为 0.5.1 风格 bed+object 清单（truehdd / OpenJOC / Cavern 思路）。", 9.5f, 0xFF8FA6BB);
            jnote.setLineSpacing((int) dpg(a, 1.3f), 1f);
            p.addView(jnote, topWrap(4));

            p.addView(sectionLabel("已接入的开源思路 → 本界面功能（clean-room 重写，未拷贝 GPL 代码）"), topWrap(9));
            TextView map = infoText(10.0f, 0xFFB8C7D6, false);
            map.setText("• OBR：对象/场景/声道元素、Direct / Ambient / Reverberant 双耳配置、ITD/ILD、峰值限幅\n" +
                    "• OAR / ROAR：对象式渲染、9.1.6 扩展布局、AmbiX 1–3 阶（ACN/SN3D）、增益与限幅\n" +
                    "• libspatialaudio：对象宽度 Spread、发散 Divergence、区域排除 Zone、通道锁定 ChannelLock\n" +
                    "• Resonance Audio：近场低频 Near-field、遮挡 Occlusion、房间反射/混响、3DoF 头追旋转\n" +
                    "• SAF / SPARTA / IEM：球谐编码、AllRAD 思路、球面 panning、镜像源反射、Schroeder 混响、能量可视化\n" +
                    "• SSR：双耳 HRTF 参数化与直达/晚期混合思路（离线重写）\n" +
                    "• libmysofa：KEMAR / SADIE II / 宽声场 HRTF 预设计算（参数化近似，非 SOFA 数据导入）\n" +
                    "• libadm：ADM XML 对象元数据导出（含 position / width / divergence / channelLock）\n" +
                    "• truehdd / OpenJOC / Cavern：DAMF YAML bed+object 导出与对象分工/扩散思路\n" +
                    "• TrueHD / E-AC-3 JOC 码流：已接入 FFmpeg truehd / mlp / eac3 显式解码（5.1/7.1 床 + JOC/Atmos profile 识别 + 多声道对象化）；OpenJOC 的 EMDF/OAMD 对象子流完整重建尚未移植");
            map.setLineSpacing((int) dpg(a, 1.4f), 1f);
            p.addView(map, topWrap(5));
        }

        SeekBar addSlider(LinearLayout parent, String title, float min, float max,
                          FGetter getter, FSetter setter, FFmt fmter) {
            LinearLayout row = new LinearLayout(a);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setMinimumHeight(dp(a, 29));
            TextView lab = label(title, 10.3f, 0xFFB8C7D6);
            lab.setSingleLine(true);
            row.addView(lab, new LinearLayout.LayoutParams(dp(a, 66), ViewGroup.LayoutParams.WRAP_CONTENT));
            SeekBar sb = new SeekBar(a);
            sb.setMax(1000);
            sb.setPadding(0, 0, 0, 0);
            sb.setMinimumHeight(dp(a, 24));
            try {
                sb.setProgressTintList(ColorStateList.valueOf(0xFF4FC3F7));
                sb.setProgressBackgroundTintList(ColorStateList.valueOf(0x332A3B4C));
                sb.setThumbTintList(ColorStateList.valueOf(0xFF8FD8FF));
            } catch (Throwable ignored) { }
            row.addView(sb, new LinearLayout.LayoutParams(0, dp(a, 28), 1f));
            TextView val = label("", 10.2f, 0xFFE6F3FF);
            val.setGravity(Gravity.END);
            val.setSingleLine(true);
            row.addView(val, new LinearLayout.LayoutParams(dp(a, 60), ViewGroup.LayoutParams.WRAP_CONTENT));
            parent.addView(row, topWrap(2));
            final SliderCtl ctl = new SliderCtl();
            ctl.sb = sb;
            ctl.tv = val;
            ctl.min = min;
            ctl.max = max;
            ctl.get = getter;
            ctl.set = setter;
            ctl.fmt = fmter;
            sliders.add(ctl);
            float cur = getter.get();
            sb.setProgress(progressOf(cur, min, max));
            val.setText(fmter.fmt(cur));
            sb.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                @Override public void onProgressChanged(SeekBar s, int progress, boolean fromUser) {
                    if (updating || !fromUser) return;
                    float v = ctl.min + (ctl.max - ctl.min) * clamp(progress / 1000f, 0f, 1f);
                    ctl.set.set(v);
                    st.syncParams();
                    syncSliders();
                    updateInfo();
                    scene.invalidate();
                }
                @Override public void onStartTrackingTouch(SeekBar s) { }
                @Override public void onStopTrackingTouch(SeekBar s) { }
            });
            return sb;
        }

        TextView label(String text, float sizeSp, int color) {
            TextView tv = new TextView(a);
            tv.setText(text);
            tv.setTextSize(sizeSp);
            tv.setTextColor(color);
            return tv;
        }

        TextView infoText(float sizeSp, int color, boolean bold) {
            TextView tv = new TextView(a);
            tv.setTextSize(sizeSp);
            tv.setTextColor(color);
            if (bold) tv.setTypeface(Typeface.DEFAULT_BOLD);
            tv.setLineSpacing((int) dpg(a, 1.5f), 1f);
            return tv;
        }

        TextView sectionLabel(String text) {
            TextView tv = new TextView(a);
            tv.setText(text);
            tv.setTextSize(11f);
            tv.setTextColor(Color.parseColor("#9FB0C2"));
            tv.setTypeface(Typeface.DEFAULT_BOLD);
            return tv;
        }

        LinearLayout.LayoutParams topWrap(int topDp) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = dp(a, topDp);
            return lp;
        }

        LinearLayout.LayoutParams topWrapHeight(int topDp, int heightPx) {
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, heightPx);
            lp.topMargin = dp(a, topDp);
            return lp;
        }

        void addRowBtn(LinearLayout row, Button b, float weight, int rightMarginDp, int heightDp, float textSizeSp) {
            b.setTextSize(textSizeSp);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, dp(a, heightDp), weight);
            lp.rightMargin = dp(a, rightMarginDp);
            row.addView(b, lp);
        }

        // ---------------------------------------------------- 全屏空间预览

        /** 全屏时收起 / 展开右侧效果调节区；收起后整个屏幕都是 3D 声场，右上角保留「调节 ▸」。 */
        void setRightCollapsed(boolean collapsed) {
            if (!fullscreen || rightPanel == null) return;
            rightCollapsed = collapsed;
            rightPanel.setVisibility(collapsed ? View.GONE : View.VISIBLE);
            if (rpExpandBtn != null) rpExpandBtn.setVisibility(collapsed ? View.VISIBLE : View.GONE);
            setStatus(collapsed
                    ? "右侧效果调节区已收起，全屏查看 3D 声场；点右上角「调节 ▸」重新展开。"
                    : "右侧效果调节区已展开，可继续调整对象 / 房间 / 声场 / 互通并预览或生成。");
        }

        void toggleFullscreen() {
            if (hostDialog == null || winLp == null || stage == null || scene == null) return;
            Window w = hostDialog.getWindow();
            if (w == null) return;
            try {
                if (!fullscreen) {
                    // 场景全屏：从场景框移到舞台铺满整个屏幕
                    if (scene.getParent() instanceof ViewGroup) ((ViewGroup) scene.getParent()).removeView(scene);
                    stage.addView(scene, 0, new FrameLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                    normalRoot.setVisibility(View.GONE);
                    // 控制区移到右侧展开的效果调节面板
                    if (ctlBox.getParent() instanceof ViewGroup) ((ViewGroup) ctlBox.getParent()).removeView(ctlBox);
                    if (rightPanel != null) {
                        rightPanel.removeAllViews();
                        LinearLayout rpHeader = new LinearLayout(a);
                        rpHeader.setOrientation(LinearLayout.HORIZONTAL);
                        rpHeader.setGravity(Gravity.CENTER_VERTICAL);
                        TextView rpTitle = new TextView(a);
                        rpTitle.setText("效果调节");
                        rpTitle.setTextSize(12.5f);
                        rpTitle.setTypeface(Typeface.DEFAULT_BOLD);
                        rpTitle.setTextColor(Color.parseColor("#E6F2FF"));
                        rpTitle.setPadding(dp(a, 2), 0, dp(a, 4), 0);
                        rpHeader.addView(rpTitle, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
                        Button collapseBtn = smallButton(a, "收起 ▸", false, false);
                        collapseBtn.setTextSize(10f);
                        collapseBtn.setPadding(0, 0, 0, 0);
                        rpHeader.addView(collapseBtn, new LinearLayout.LayoutParams(dp(a, 62), dp(a, 26)));
                        collapseBtn.setOnClickListener(new View.OnClickListener() {
                            @Override public void onClick(View v) { setRightCollapsed(true); }
                        });
                        LinearLayout.LayoutParams rphlp = new LinearLayout.LayoutParams(
                                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                        rphlp.bottomMargin = dp(a, 6);
                        rightPanel.addView(rpHeader, rphlp);
                        rightPanel.addView(ctlBox, new LinearLayout.LayoutParams(
                                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
                        rightPanel.setVisibility(View.VISIBLE);
                    }
                    rightCollapsed = false;
                    if (rpExpandBtn != null) rpExpandBtn.setVisibility(View.GONE);
                    if (exitBtn != null) exitBtn.setVisibility(View.VISIBLE);
                    if (gripView != null) gripView.setVisibility(View.GONE);
                    if (frameView != null) frameView.setBackground(roundedBg(a, 0, "#F21B222D", "#00000000"));
                    winLp.width = WindowManager.LayoutParams.MATCH_PARENT;
                    winLp.height = WindowManager.LayoutParams.MATCH_PARENT;
                    winLp.x = 0;
                    winLp.y = 0;
                    w.setAttributes(winLp);
                    try {
                        w.addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN
                                | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS);
                    } catch (Throwable ignored) { }
                    try {
                        w.getDecorView().setSystemUiVisibility(
                                View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                                        | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                                        | View.SYSTEM_UI_FLAG_FULLSCREEN
                                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
                    } catch (Throwable ignored) { }
                    fullscreen = true;
                    setStatus("已进入全屏空间预览：整个屏幕显示 3D 声场，右侧为效果调节区；点左上角「退出全屏」返回窗口。");
                } else {
                    if (scene.getParent() instanceof ViewGroup) ((ViewGroup) scene.getParent()).removeView(scene);
                    sceneWrap.addView(scene, 0, new FrameLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                    if (ctlBox.getParent() instanceof ViewGroup) ((ViewGroup) ctlBox.getParent()).removeView(ctlBox);
                    normalRoot.addView(ctlBox, new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
                    if (rightPanel != null) rightPanel.setVisibility(View.GONE);
                    rightCollapsed = false;
                    if (rpExpandBtn != null) rpExpandBtn.setVisibility(View.GONE);
                    normalRoot.setVisibility(View.VISIBLE);
                    if (exitBtn != null) exitBtn.setVisibility(View.GONE);
                    if (gripView != null) gripView.setVisibility(View.VISIBLE);
                    if (frameView != null) frameView.setBackground(roundedBg(a, 16, "#F21B222D", "#40FFFFFF"));
                    winLp.width = curW != null ? curW[0] : WindowManager.LayoutParams.WRAP_CONTENT;
                    winLp.height = curH != null ? curH[0] : WindowManager.LayoutParams.WRAP_CONTENT;
                    winLp.x = curX != null ? curX[0] : 0;
                    winLp.y = curY != null ? curY[0] : 0;
                    w.setAttributes(winLp);
                    try {
                        w.clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN
                                | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS);
                    } catch (Throwable ignored) { }
                    try {
                        w.getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_VISIBLE);
                    } catch (Throwable ignored) { }
                    fullscreen = false;
                    setStatus("已退出全屏，返回全景声窗口。");
                }
            } catch (Throwable t) {
                setStatus("切换全屏失败：" + (t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage()));
            }
            try {
                if (scene != null) {
                    scene.requestLayout();
                    scene.invalidate();
                }
            } catch (Throwable ignored) { }
        }

        // ---------------------------------------------------- 刷新 / 交互

        void switchTab(int idx) {
            if (idx < 0 || idx >= pages.length) return;
            activeTab = idx;
            for (int i = 0; i < pages.length; i++) {
                if (pages[i] != null) pages[i].setVisibility(i == idx ? View.VISIBLE : View.GONE);
                if (tabBtns != null && tabBtns[i] != null) styleButton(tabBtns[i], i == idx, false);
            }
            if (pageScroll != null) pageScroll.scrollTo(0, 0);
        }

        void refreshAll() {
            st.syncParams();
            updateInfo();
            updateSourceUi();
            rebuildObjChips();
            updateLayoutButtons();
            updateProfileButtons();
            updateHrtfButtons();
            updateExportButtons();
            updateToolButtons();
            updateLockButton();
            syncSliders();
            scene.invalidate();
        }

        void refreshLight() {
            st.syncParams();
            updateInfo();
            updateSourceUi();
            scene.invalidate();
        }

        void updateSourceUi() {
            if (tvSrcTrack != null) {
                Clip pc = st.primaryClip;
                if (pc == null) {
                    tvSrcTrack.setText("当前双声道轨道：未选择（可在工程中选中一个双声道片段后重新打开）");
                } else {
                    String tn = "";
                    String cn = "";
                    int ch = 0;
                    try { tn = CyrFfmpeg.trackNameOfClip(pc); } catch (Throwable ignored) { }
                    try { cn = CyrFfmpeg.clipNameOf(pc); } catch (Throwable ignored) { }
                    try { ch = CyrFfmpeg.clipChannelsOf(pc); } catch (Throwable ignored) { }
                    tvSrcTrack.setText("当前双声道轨道：" + (tn == null || tn.isEmpty() ? "" : tn + " · ")
                            + (cn == null || cn.isEmpty() ? "片段" : cn) + "（" + ch + " 声道）");
                }
            }
            if (btnOut != null) {
                btnOut.setText(st.outputMode == 1 ? "输出：改写当前轨道" : "输出：新增全景声轨");
                styleButton(btnOut, st.outputMode == 1, false);
            }
        }

        void toggleOutputMode() {
            st.outputMode = st.outputMode == 1 ? 0 : 1;
            updateSourceUi();
            if (st.outputMode == 1) {
                setStatus("输出方式：改写当前双声道轨道。生成时会把当前音源片段原地替换为多声道全景声（同一轨道，可回退撤销），其他轨道不变。");
            } else {
                setStatus("输出方式：新增全景声轨。生成时在工程末尾新增一条多声道全景声轨，原片段保持不变。");
            }
        }

        void showSourceChooser() {
            try {
                final List<Object> clips = CyrFfmpeg.stereoClips();
                if (clips == null || clips.isEmpty()) {
                    setStatus("工程里没有可用的双声道/单声道片段");
                    toast(state, "工程里没有双声道轨道");
                    return;
                }
                final String[] labels = new String[clips.size()];
                for (int i = 0; i < clips.size(); i++) {
                    Object c = clips.get(i);
                    String tn = "";
                    String cn = "";
                    int ch = 0;
                    try { tn = CyrFfmpeg.trackNameOfClip(c); } catch (Throwable ignored) { }
                    try { cn = CyrFfmpeg.clipNameOf(c); } catch (Throwable ignored) { }
                    try { ch = CyrFfmpeg.clipChannelsOf(c); } catch (Throwable ignored) { }
                    labels[i] = (i + 1) + ". " + (tn == null || tn.isEmpty() ? "音轨" : tn)
                            + " · " + (cn == null || cn.isEmpty() ? "片段" : cn) + " · " + ch + "ch";
                }
                new AlertDialog.Builder(a)
                        .setTitle("选择要处理的双声道轨道")
                        .setItems(labels, new DialogInterface.OnClickListener() {
                            @Override public void onClick(DialogInterface di, int which) {
                                if (which < 0 || which >= clips.size()) return;
                                Object chosen = clips.get(which);
                                if (!(chosen instanceof Clip)) return;
                                String tn = "";
                                String cn = "";
                                try { tn = CyrFfmpeg.trackNameOfClip(chosen); } catch (Throwable ignored) { }
                                try { cn = CyrFfmpeg.clipNameOf(chosen); } catch (Throwable ignored) { }
                                populateObjects(st, chosen);
                                refreshAll();
                                scene.invalidate();
                                setStatus("当前双声道轨道已切换为「" + (tn == null || tn.isEmpty() ? "音轨" : tn)
                                        + " · " + (cn == null ? "片段" : cn) + "」；对象列表已按新轨道重建。");
                            }
                        })
                        .setNegativeButton("取消", null)
                        .show();
            } catch (Throwable t) {
                setStatus("切换音源轨道失败：" + (t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage()));
            }
        }

        void updateInfo() {
            st.syncParams();
            int total = st.objects.size();
            Obj o = st.selectedObj();
            if (tvCount != null) tvCount.setText(total + " 个对象");
            if (o == null) {
                if (tvSel != null) tvSel.setText("没有声音对象");
                if (tvSel2 != null) tvSel2.setText("请导入音频片段");
                if (tvObjFx != null) tvObjFx.setText("");
                if (tvRoom != null) tvRoom.setText("");
                return;
            }
            int idx = st.selected;
            CyrSpatialEngine.ObjInfo info = CyrSpatialEngine.analyze(st.p, o.nx, o.ny, o.nz);
            if (tvSel != null) tvSel.setText(String.format(Locale.US, "选中 对象 %d/%d · %s%s",
                    idx + 1, total, shortText(o.name, 16), o.enabled ? "" : "（已静音）"));
            if (tvSel2 != null) tvSel2.setText(String.format(Locale.US,
                    "距离 %.2fm（%s） · 房间方位 %.0f°（%s） · 仰角 %+.0f° · 增益 %s",
                    info.dist, info.rangeWord, info.azDeg, info.dirWord, info.elDeg, formatGain(o.gainDb)));
            if (tvObjFx != null) tvObjFx.setText(String.format(Locale.US,
                    "宽度 %.0f%% · 发散 %.0f%% · 遮挡 %.0f%% · 近场 %.0f%% · 区域排除 %.0f%% · 通道锁定 %s",
                    o.spread * 100f, o.divergence * 100f, o.occlusion * 100f,
                    o.nearField * 100f, o.zone * 100f, o.channelLock ? "开" : "关"));
            if (tvRoom != null) tvRoom.setText(String.format(Locale.US,
                    "房间 %.1f×%.1f×%.1fm · 位置 (%.2f, %.2f, %.2f)m · 输出 %s → %d 声道%s",
                    st.roomW, st.roomD, st.roomH, info.x, info.y, info.z,
                    st.layout.shortLabel, st.layout.channels,
                    st.layout.isAmbisonic() ? "（AmbiX ACN/SN3D）" : ""));
            if (enableBtn != null) enableBtn.setText(o.enabled ? "当前：启用" : "当前：静音");
            if (tvRoomAc != null) {
                CyrSpatialEngine.RoomModel rm = CyrSpatialEngine.roomModel(st.p);
                float autoRt = clamp(0.16f * (st.roomW * st.roomD * st.roomH)
                        / (2f * (st.roomW * st.roomD + st.roomW * st.roomH + st.roomD * st.roomH) * 0.22f), 0.22f, 2.8f);
                tvRoomAc.setText(String.format(Locale.US,
                        "RT60 %.2fs（自动 %.2fs × %.2f） · 反射 %.0f%% · 混响 %.0f%% · 距离衰减 %.0f%% · LFE %dHz\n听者朝向 偏航 %+.0f° / 俯仰 %+.0f° / 滚转 %+.0f° · 双耳配置 %s · HRTF %s",
                        rm.rt60, autoRt, st.rt60Scale, st.reflAmt * 100f, st.revAmt * 100f,
                        st.distAtten * 100f, Math.round(st.lfeCutoff),
                        st.listenerYaw, st.listenerPitch, st.listenerRoll,
                        st.binauralProfile == 0 ? "直达" : (st.binauralProfile == 1 ? "环境" : "混响"),
                        st.hrtfPreset == 0 ? "KEMAR" : (st.hrtfPreset == 1 ? "SADIE II" : "宽声场")));
            }
            if (tvPerf != null) {
                int cores = Math.max(1, Runtime.getRuntime().availableProcessors());
                int autoW = Math.max(1, cores - 1 - (cores >= 4 ? 1 : 0));
                String th = st.renderThreads <= 0 ? "自动（" + autoW + " 工作线程）" : (st.renderThreads + " 线程（按核心数收敛）");
                tvPerf.setText(String.format(Locale.US,
                        "并行：%s · 分块 %.1fs · 混响连续衔接 · 在途缓存上限 40MB\n输出 L/R 在写盘后流式读取，30s/16ch 级长渲染峰值内存显著下降",
                        th, st.chunkSeconds));
            }
        }

        void syncSliders() {
            updating = true;
            try {
                for (SliderCtl c : sliders) {
                    if (c == null || c.sb == null) continue;
                    float v = c.get.get();
                    c.sb.setProgress(progressOf(v, c.min, c.max));
                    c.tv.setText(c.fmt.fmt(v));
                }
            } finally {
                updating = false;
            }
        }

        void rebuildObjChips() {
            if (objRow == null) return;
            objRow.removeAllViews();
            for (int i = 0; i < st.objects.size(); i++) {
                final int idx = i;
                final Obj o = st.objects.get(i);
                boolean active = i == st.selected;
                Button b = smallButton(a, (i + 1) + " " + shortText(o.name, 8), active, false);
                b.setTextSize(10.5f);
                b.setPadding(dp(a, 9), 0, dp(a, 9), 0);
                if (!active) b.setTextColor(o.enabled ? o.color() : 0xFF7A8794);
                if (!o.enabled) b.setAlpha(0.72f);
                b.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { selectObject(idx); }
                });
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.WRAP_CONTENT, dp(a, 30));
                blp.rightMargin = dp(a, 6);
                objRow.addView(b, blp);
            }
        }

        void updateLayoutButtons() {
            if (layoutBtns == null) return;
            for (int i = 0; i < layoutBtns.length; i++) {
                styleButton(layoutBtns[i], st.layout == CyrSpatialEngine.LAYOUTS[i], false);
            }
        }

        void updateProfileButtons() {
            for (int i = 0; i < btnProfile.length; i++) {
                styleButton(btnProfile[i], st.binauralProfile == i, false);
            }
        }

        void updateHrtfButtons() {
            for (int i = 0; i < btnHrtf.length; i++) {
                styleButton(btnHrtf[i], st.hrtfPreset == i, false);
            }
        }

        void updateExportButtons() {
            if (btnExport[0] == null) return;
            styleButton(btnExport[0], st.exportJson, false);
            styleButton(btnExport[1], st.exportAdm, false);
            styleButton(btnExport[2], st.exportDamf, false);
            if (tvExport != null) {
                tvExport.setText("当前导出：WAV(内嵌 cyrO)"
                        + (st.exportJson ? " · .objects.json" : "")
                        + (st.exportAdm ? " · .adm.xml" : "")
                        + (st.exportDamf ? " · .damf.yaml" : ""));
            }
        }

        void updateToolButtons() {
            if (btnEnergy != null) styleButton(btnEnergy, st.energyViz, false);
            if (btnAuto != null) styleButton(btnAuto, st.autoOrbit, false);
        }

        void updateLockButton() {
            if (btnLock == null) return;
            Obj o = st.selectedObj();
            boolean on = o != null && o.channelLock;
            btnLock.setText("通道锁定 ChannelLock：" + (on ? "开（锁定最近扬声器）" : "关"));
            styleButton(btnLock, on, false);
        }

        void toggleEnergy() {
            st.energyViz = !st.energyViz;
            updateToolButtons();
            scene.invalidate();
            setStatus(st.energyViz ? "能量图：开（按对象方位/增益/距离实时绘制极坐标能量图，IEM EnergyVisualizer 思路）"
                    : "能量图：关");
        }

        void toggleAutoOrbit() {
            st.autoOrbit = !st.autoOrbit;
            if (scene != null) scene.setAutoOrbit(st.autoOrbit);
            updateToolButtons();
            setStatus(st.autoOrbit ? "视角自动旋转：开（可用摇杆/拖动随时接管）" : "视角自动旋转：关");
        }

        void toggleExport(int idx) {
            if (idx == 0) st.exportJson = !st.exportJson;
            else if (idx == 1) st.exportAdm = !st.exportAdm;
            else st.exportDamf = !st.exportDamf;
            updateExportButtons();
            setStatus("导出元数据选项已更新");
        }

        void selectObject(int idx) {
            if (idx < 0 || idx >= st.objects.size()) return;
            st.selected = idx;
            updateInfo();
            rebuildObjChips();
            updateLockButton();
            syncSliders();
            scene.invalidate();
            setStatus("已选择对象 " + (idx + 1) + " · " + shortText(st.objects.get(idx).name, 16));
        }

        void setLayout(CyrSpatialEngine.Layout lay) {
            if (lay == null) return;
            st.layout = lay;
            st.syncParams();
            updateLayoutButtons();
            refreshLight();
            setStatus("输出布局：" + lay.label + " · 自动换算 " + lay.channels + " 声道（" + joinRoles(lay.roles) + "）");
        }

        void setBinauralProfile(int idx) {
            st.binauralProfile = clampInt(idx, 0, 2);
            st.syncParams();
            updateProfileButtons();
            updateInfo();
            setStatus("双耳配置：" + (idx == 0 ? "直达 Direct（干声优先）" : (idx == 1 ? "环境 Ambient（标准早期反射/混响）" : "混响 Reverberant（大空间/混响优先）")));
        }

        void setHrtfPreset(int idx) {
            st.hrtfPreset = clampInt(idx, 0, 2);
            st.syncParams();
            updateHrtfButtons();
            updateInfo();
            setStatus("HRTF 预设：" + (idx == 0 ? "KEMAR（0.63ms ITD）" : (idx == 1 ? "SADIE II（0.58ms ITD）" : "宽声场 Diffuse（0.72ms ITD）")));
        }

        void toggleChannelLock() {
            Obj o = st.selectedObj();
            if (o == null) return;
            o.channelLock = !o.channelLock;
            updateLockButton();
            updateInfo();
            setStatus(o.channelLock ? "对象 " + (st.selected + 1) + " 通道锁定：开（多声道锁定最近扬声器；双耳/AmbiX 收紧宽度）"
                    : "对象 " + (st.selected + 1) + " 通道锁定：关");
        }

        void quickDirection(int which) {
            Obj o = st.selectedObj();
            if (o == null) return;
            switch (which) {
                case 0: o.nx = 0.50f; o.ny = 0.50f; o.nz = 0.86f; break; // 前
                case 1: o.nx = 0.50f; o.ny = 0.50f; o.nz = 0.14f; break; // 后
                case 2: o.nx = 0.14f; o.ny = 0.50f; o.nz = 0.50f; break; // 左
                case 3: o.nx = 0.86f; o.ny = 0.50f; o.nz = 0.50f; break; // 右
                case 4: o.nx = 0.50f; o.ny = 0.90f; o.nz = 0.50f; break; // 上
                default: o.nx = 0.50f; o.ny = 0.10f; o.nz = 0.50f; break; // 下
            }
            syncSliders();
            refreshLight();
            CyrSpatialEngine.ObjInfo info = CyrSpatialEngine.analyze(st.p, o.nx, o.ny, o.nz);
            setStatus("对象 " + (st.selected + 1) + " 已定位到「" + info.dirWord + "」 · 距离 "
                    + String.format(Locale.US, "%.2fm", info.dist) + "（" + info.rangeWord + "）");
        }

        void duplicateSelected() {
            Obj o = st.selectedObj();
            if (o == null) return;
            if (st.objects.size() >= 16) {
                setStatus("最多支持 16 个声音对象；可先删除不需要的对象");
                return;
            }
            Obj c = new Obj();
            c.clip = o.clip;
            c.pcm = o.pcm;
            c.channelIndex = o.channelIndex;
            c.streamLabel = o.streamLabel;
            c.source = o.source;
            c.name = shortText(o.name, 10) + " 副本";
            c.colorIndex = st.objects.size() % PALETTE.length;
            float[] pos = DEFAULT_POS[st.objects.size() % DEFAULT_POS.length];
            c.nx = pos[0];
            c.ny = pos[1];
            c.nz = pos[2];
            c.gainDb = o.gainDb;
            c.spread = o.spread;
            c.divergence = o.divergence;
            c.occlusion = o.occlusion;
            c.nearField = o.nearField;
            c.zone = o.zone;
            c.channelLock = o.channelLock;
            c.enabled = true;
            st.objects.add(c);
            st.selected = st.objects.size() - 1;
            refreshAll();
            setStatus("已复制为对象 " + (st.selected + 1) + "（" + c.name + "），可拖到新的方位");
        }

        void deleteSelected() {
            if (st.objects.size() <= 1) {
                setStatus("至少保留一个声音对象");
                return;
            }
            int idx = st.selected;
            Obj o = st.objects.remove(idx);
            if (st.selected >= st.objects.size()) st.selected = st.objects.size() - 1;
            for (int i = 0; i < st.objects.size(); i++) st.objects.get(i).colorIndex = i % PALETTE.length;
            refreshAll();
            setStatus("已删除对象 " + (idx + 1) + "（" + shortText(o != null ? o.name : "", 12) + "）");
        }

        void toggleSelectedEnabled() {
            Obj o = st.selectedObj();
            if (o == null) return;
            o.enabled = !o.enabled;
            refreshAll();
            setStatus(o.enabled ? "对象 " + (st.selected + 1) + " 已启用，将参与全景声混音"
                    : "对象 " + (st.selected + 1) + " 已静音，不参与本次混音");
        }

        void resetScene() {
            st.roomW = 6f;
            st.roomD = 5f;
            st.roomH = 3f;
            st.layout = CyrSpatialEngine.LAYOUT_514;
            st.camYaw = 35f;
            st.camPitch = 24f;
            st.camZoom = 1f;
            st.reflAmt = 0.5f;
            st.revAmt = 0.5f;
            st.rt60Scale = 1f;
            st.distAtten = 0.5f;
            st.lfeCutoff = 120f;
            st.listenerYaw = 0f;
            st.listenerPitch = 0f;
            st.listenerRoll = 0f;
            st.binauralProfile = 0;
            st.hrtfPreset = 0;
            st.renderThreads = 0;
            st.chunkSeconds = 1.0f;
            st.energyViz = false;
            st.autoOrbit = false;
            st.exportJson = true;
            st.exportAdm = true;
            st.exportDamf = true;
            for (int i = 0; i < st.objects.size(); i++) {
                Obj o = st.objects.get(i);
                float[] pos = DEFAULT_POS[i % DEFAULT_POS.length];
                o.nx = pos[0];
                o.ny = pos[1];
                o.nz = pos[2];
                o.gainDb = 0f;
                o.spread = 0.25f;
                o.divergence = 0f;
                o.occlusion = 0f;
                o.nearField = 0f;
                o.zone = 0f;
                o.channelLock = false;
                o.enabled = true;
                o.colorIndex = i % PALETTE.length;
            }
            st.selected = 0;
            st.syncParams();
            if (scene != null) {
                scene.setAutoOrbit(false);
                scene.resetCamera();
            }
            refreshAll();
            setStatus("已恢复默认房间 6.0×5.0×3.0m、5.1.4 布局、默认视角与声学参数");
        }

        @Override public void onSelectFromScene(int idx) {
            if (idx < 0 || idx >= st.objects.size()) return;
            st.selected = idx;
            refreshAll();
            setStatus("已选中场景中的对象 " + (idx + 1));
        }

        @Override public void onCubeFaceTapped(int face) {
            if (face < 0 || face > 5) return;
            quickDirection(face);
        }

        @Override public void onObjectMoved() {
            st.syncParams();
            syncSliders();
            refreshLight();
        }

        void setStatus(String s) {
            if (status == null) return;
            status.setVisibility(View.VISIBLE);
            status.setText(s);
        }

        // ---------------------------------------------------- 4.0.51 独立音频声源（一段音频 = 1 个对象）

        void pickAudioSource() {
            if (applying) {
                setStatus("正在渲染中，请等待当前渲染完成后再添加声源");
                return;
            }
            if (st.objects.size() >= 16) {
                setStatus("最多支持 16 个声音对象；请先删除不需要的对象");
                toast(state, "对象已满（最多 16 个）");
                return;
            }
            setStatus("请选择要作为独立声源的音频文件…");
            CyrStreamPickerActivity.open(a, new CyrStreamPickerActivity.Callback() {
                @Override public void onPicked(android.net.Uri uri, final String name) {
                    decodeAudioSource(uri, name);
                }
                @Override public void onCancel() {
                    setStatus("已取消选择音频");
                }
            }, "audio/*");
        }

        void decodeAudioSource(final android.net.Uri uri, final String name) {
            final android.content.Context ctx = a.getApplicationContext();
            setStatus("正在解码音频为独立声源：" + shortText(name, 28) + "…");
            new Thread(new Runnable() {
                @Override public void run() {
                    PcmBuffer pcm = null;
                    Throwable err = null;
                    try {
                        // 任意声道数都由 FFmpeg 下混成双声道，整段音频只生成 1 个对象
                        pcm = CyrFfmpeg.decodePcm(ctx, uri, name, true);
                    } catch (Throwable t) {
                        err = t;
                    }
                    final PcmBuffer fpcm = pcm;
                    final Throwable ferr = err;
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            if (dialog == null) return;
                            if (fpcm == null) {
                                String em = ferr != null && ferr.getMessage() != null ? ferr.getMessage() : "音频解码失败（请确认文件可被 FFmpeg 解码）";
                                setStatus("音频声源解码失败：" + em);
                                toast(state, "音频声源解码失败：" + em);
                                return;
                            }
                            addSingleAudioObject(fpcm, name);
                        }
                    });
                }
            }, "cyr-spatial-audio-src").start();
        }

        void addSingleAudioObject(PcmBuffer pcm, String fileName) {
            if (applying) {
                setStatus("正在渲染中，未加入新声源");
                return;
            }
            if (pcm == null || pcm.getFrames() <= 0) {
                setStatus("音频声源为空，无法加入");
                return;
            }
            if (st.objects.size() >= 16) {
                setStatus("最多支持 16 个声音对象；请先删除不需要的对象");
                toast(state, "对象已满（最多 16 个）");
                return;
            }
            int idx = st.objects.size();
            Obj o = new Obj();
            o.clip = null;
            o.pcm = pcm;
            o.channelIndex = -1;
            o.streamLabel = "独立音频声源 · 2声道 · 44.1kHz";
            o.source = fileName == null ? "audio" : fileName;
            o.name = "声源 · " + shortText(fileName == null ? ("音频 " + (idx + 1)) : fileName, 14);
            float[] pos = DEFAULT_POS[idx % DEFAULT_POS.length];
            o.nx = pos[0]; o.ny = pos[1]; o.nz = pos[2];
            o.gainDb = 0f;
            o.spread = 0.25f;
            o.divergence = 0f;
            o.occlusion = 0f;
            o.nearField = 0f;
            o.zone = 0f;
            o.channelLock = false;
            o.enabled = true;
            o.colorIndex = idx % PALETTE.length;
            st.objects.add(o);
            st.selected = idx;
            refreshAll();
            if (scene != null) scene.invalidate();
            float secs = pcm.getFrames() / 44100f;
            setStatus("已将「" + shortText(o.name, 14) + "」作为单个声源加入对象 " + (idx + 1)
                    + String.format(Locale.US, "（%.1f 秒，整段 = 1 个对象）", secs)
                    + "；可拖拽调整方位后点「生成全景声轨」或「预览」");
            toast(state, "已加入音频声源：" + shortText(o.name, 14));
        }

        // ---------------------------------------------------- TrueHD / E-AC-3 JOC 码流解码

        void pickStream() {
            if (applying) {
                setStatus("正在渲染中，请等待当前渲染完成后再导入码流");
                return;
            }
            setStatus("请选择 TrueHD / E-AC-3 JOC / Atmos 码流或包含它的容器文件…");
            CyrStreamPickerActivity.open(a, new CyrStreamPickerActivity.Callback() {
                @Override public void onPicked(android.net.Uri uri, final String name) {
                    decodeStream(uri, name);
                }
                @Override public void onCancel() {
                    setStatus("已取消码流选择");
                }
            });
        }

        void decodeStream(final android.net.Uri uri, final String name) {
            final android.content.Context ctx = a.getApplicationContext();
            setStatus("正在解码码流：" + shortText(name, 28) + "（TrueHD / MLP / E-AC-3 JOC 自动识别）…");
            new Thread(new Runnable() {
                @Override public void run() {
                    CyrFfmpeg.StreamInfo info = null;
                    PcmBuffer pcm = null;
                    Throwable err = null;
                    try {
                        info = CyrFfmpeg.probeAudioStream(ctx, uri, name);
                        pcm = CyrFfmpeg.decodePcm(ctx, uri, name);
                    } catch (Throwable t) {
                        err = t;
                    }
                    final CyrFfmpeg.StreamInfo finfo = info;
                    final PcmBuffer fpcm = pcm;
                    final Throwable ferr = err;
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            if (dialog == null) return;
                            if (fpcm == null) {
                                String em = ferr != null && ferr.getMessage() != null ? ferr.getMessage() : "FFmpeg 解码失败（请确认文件是 TrueHD / E-AC-3 / AC-3 或含其音轨的 MKV/TS/MP4）";
                                setStatus("码流解码失败：" + em);
                                toast(state, "码流解码失败：" + em);
                                return;
                            }
                            addDecodedObjects(fpcm, finfo, name);
                        }
                    });
                }
            }, "cyr-spatial-decode").start();
        }

        static String bedChannelName(int total, int ch) {
            if (total <= 2) return ch == 0 ? "L" : "R";
            if (total >= 12) {
                switch (ch) {
                    case 0: return "FL"; case 1: return "FR"; case 2: return "C"; case 3: return "LFE";
                    case 4: return "BL"; case 5: return "BR"; case 6: return "SL"; case 7: return "SR";
                    case 8: return "TFL"; case 9: return "TFR"; case 10: return "TRL"; case 11: return "TRR";
                    default: return "CH" + (ch + 1);
                }
            }
            if (total >= 10) {
                switch (ch) {
                    case 0: return "FL"; case 1: return "FR"; case 2: return "C"; case 3: return "LFE";
                    case 4: return "SL"; case 5: return "SR"; case 6: return "TFL"; case 7: return "TFR";
                    case 8: return "TRL"; case 9: return "TRR";
                    default: return "CH" + (ch + 1);
                }
            }
            if (total == 8) {
                switch (ch) {
                    case 0: return "FL"; case 1: return "FR"; case 2: return "C"; case 3: return "LFE";
                    case 4: return "BL"; case 5: return "BR"; case 6: return "SL"; case 7: return "SR";
                    default: return "CH" + (ch + 1);
                }
            }
            if (total == 6 || total == 7) {
                switch (ch) {
                    case 0: return "FL"; case 1: return "FR"; case 2: return "C"; case 3: return "LFE";
                    case 4: return "SL"; case 5: return "SR"; default: return "CH" + (ch + 1);
                }
            }
            return "CH" + (ch + 1);
        }

        static float[] bedPosition(int total, int ch) {
            String nm = bedChannelName(total, ch);
            if (nm.equals("FL")) return new float[]{0.20f, 0.45f, 0.82f};
            if (nm.equals("FR")) return new float[]{0.80f, 0.45f, 0.82f};
            if (nm.equals("C")) return new float[]{0.50f, 0.48f, 0.90f};
            if (nm.equals("LFE")) return new float[]{0.50f, 0.12f, 0.55f};
            if (nm.equals("SL")) return new float[]{0.14f, 0.45f, 0.30f};
            if (nm.equals("SR")) return new float[]{0.86f, 0.45f, 0.30f};
            if (nm.equals("BL")) return new float[]{0.22f, 0.45f, 0.12f};
            if (nm.equals("BR")) return new float[]{0.78f, 0.45f, 0.12f};
            if (nm.equals("TFL")) return new float[]{0.26f, 0.88f, 0.62f};
            if (nm.equals("TFR")) return new float[]{0.74f, 0.88f, 0.62f};
            if (nm.equals("TRL")) return new float[]{0.26f, 0.88f, 0.22f};
            if (nm.equals("TRR")) return new float[]{0.74f, 0.88f, 0.22f};
            return DEFAULT_POS[ch % DEFAULT_POS.length];
        }

        void addDecodedObjects(PcmBuffer pcm, CyrFfmpeg.StreamInfo info, String fileName) {
            int ch = pcm.getChannels();
            String label = info != null ? info.label() : ("PCM · " + ch + "声道");
            if (st.objects.size() >= 16) {
                setStatus("声音对象已满 16 个，请先删除部分对象后再导入码流");
                toast(state, "对象已满（最多 16 个）");
                return;
            }
            int room = 16 - st.objects.size();
            int firstNew = st.objects.size();
            int added = 0;
            if (ch <= 2) {
                Obj o = new Obj();
                o.pcm = pcm;
                o.channelIndex = -1;
                o.streamLabel = label;
                o.source = fileName == null ? "码流" : fileName;
                o.name = "码流 · " + shortText(label, 16);
                float[] pos = DEFAULT_POS[firstNew % DEFAULT_POS.length];
                o.nx = pos[0]; o.ny = pos[1]; o.nz = pos[2];
                o.spread = 0.25f;
                o.colorIndex = firstNew % PALETTE.length;
                st.objects.add(o);
                added = 1;
            } else {
                int use = Math.min(Math.min(ch, 12), room);
                for (int c = 0; c < use; c++) {
                    Obj o = new Obj();
                    o.pcm = pcm;
                    o.channelIndex = c;
                    o.streamLabel = label;
                    o.source = fileName == null ? "码流" : fileName;
                    o.name = "码流 " + bedChannelName(ch, c) + " · " + shortText(label, 12);
                    float[] pos = bedPosition(ch, c);
                    o.nx = pos[0]; o.ny = pos[1]; o.nz = pos[2];
                    o.spread = 0.20f;
                    o.gainDb = bedChannelName(ch, c).equals("LFE") ? -3f : 0f;
                    o.colorIndex = (firstNew + c) % PALETTE.length;
                    st.objects.add(o);
                    added++;
                }
            }
            if (added <= 0) {
                setStatus("对象已满，未能加入码流对象");
                return;
            }
            st.selected = firstNew;
            refreshAll();
            if (scene != null) scene.invalidate();
            String extra = info != null && info.atmosJoc
                    ? "（检测到 JOC/Atmos profile，已按多声道床对象化；对象子流完整重建未移植 OpenJOC）"
                    : "（多声道床已按 5.1/7.1/7.1.4 方位自动摆放）";
            setStatus("已解码 " + label + " → 新增 " + added + " 个对象" + extra + "；选中对象可拖拽调整方位后点「生成全景声轨」");
            toast(state, "码流解码完成：" + label + " · " + added + " 个对象");
        }

        // ---------------------------------------------------- 离线渲染 & 写入新轨

        static final class Prepared {
            List<CyrSpatialEngine.ObjectDef> defs;
            CyrSpatialEngine.Params params;
            int rate, baseStart, totalFrames;
        }

        /** 把当前场景里的启用对象转换成渲染定义（生成全景声轨与流式预览共用）。 */
        Prepared prepareRender() {
            st.syncParams();
            final CyrSpatialEngine.Layout lay = st.layout;
            Prepared pr = new Prepared();
            pr.defs = new ArrayList<>();
            List<Pending> pending = new ArrayList<>();
            int baseStart = Integer.MAX_VALUE;
            int rate = 0;
            for (Obj o : st.objects) {
                if (o == null || !o.enabled) continue;
                PcmBuffer pcm = o.pcm;
                if (pcm == null) {
                    try { pcm = CyrFfmpeg.clipPcmOf(o.clip); } catch (Throwable ignored) { }
                }
                if (pcm == null) continue;
                float[] l = pcm.getLeft();
                float[] r = pcm.getRight() != null ? pcm.getRight() : l;
                if (l == null || r == null) continue;
                int fr = pcm.getFrames() > 0 ? pcm.getFrames() : Math.min(l.length, r.length);
                fr = Math.min(fr, Math.min(l.length, r.length));
                if (fr <= 0) continue;
                int start = 0;
                if (o.clip instanceof Clip) {
                    try { start = Math.max(0, ((Clip) o.clip).getTimelineStart()); } catch (Throwable ignored) { }
                }
                if (rate <= 0) rate = pcm.getSampleRate() > 0 ? pcm.getSampleRate() : 44100;
                baseStart = Math.min(baseStart, start);
                Pending po = new Pending();
                po.obj = o;
                po.pcm = pcm;
                po.frames = fr;
                po.start = start;
                pending.add(po);
            }
            if (pending.isEmpty()) {
                pr.rate = 44100;
                pr.baseStart = 0;
                pr.totalFrames = 0;
                pr.params = new CyrSpatialEngine.Params(st.roomW, st.roomD, st.roomH, lay);
                return pr;
            }
            if (rate <= 0) rate = 44100;
            if (baseStart == Integer.MAX_VALUE) baseStart = 0;
            for (Pending po : pending) {
                CyrSpatialEngine.ObjectDef d = new CyrSpatialEngine.ObjectDef();
                d.name = po.obj.name;
                if (po.obj.pcm != null && po.obj.channelIndex >= 0) {
                    java.io.File sf = CyrFfmpeg.pcmSourceFile(po.pcm);
                    int sch = CyrFfmpeg.pcmSourceChannels(po.pcm);
                    int targetCh = po.obj.channelIndex;
                    if (sf != null && targetCh >= 0 && targetCh < sch) {
                        d.sourceFile = sf;
                        d.sourceDataOffset = CyrFfmpeg.pcmSourceOffset(po.pcm);
                        d.sourceChannels = sch;
                        d.sourceChannel = targetCh;
                        d.sourceTotalFrames = CyrFfmpeg.pcmSourceFrames(po.pcm);
                        d.frames = po.frames;
                    } else {
                        d.left = po.pcm.getLeft();
                        d.right = po.pcm.getRight() != null ? po.pcm.getRight() : d.left;
                        d.frames = po.frames;
                    }
                } else {
                    d.left = po.pcm.getLeft();
                    d.right = po.pcm.getRight() != null ? po.pcm.getRight() : d.left;
                    d.frames = po.frames;
                }
                if (po.obj.streamLabel != null && !po.obj.streamLabel.isEmpty()) {
                    d.sourceLabel = po.obj.streamLabel;
                }
                d.offset = Math.max(0, po.start - baseStart);
                d.nx = po.obj.nx;
                d.ny = po.obj.ny;
                d.nz = po.obj.nz;
                d.gainDb = po.obj.gainDb;
                d.spread = po.obj.spread;
                d.divergence = po.obj.divergence;
                d.occlusion = po.obj.occlusion;
                d.nearField = po.obj.nearField;
                d.zone = po.obj.zone;
                d.channelLock = po.obj.channelLock;
                d.enabled = true;
                pr.defs.add(d);
            }
            pr.rate = rate;
            pr.baseStart = baseStart;
            pr.totalFrames = CyrSpatialEngine.totalFrames(pr.defs);
            CyrSpatialEngine.Params params = new CyrSpatialEngine.Params(st.roomW, st.roomD, st.roomH, lay);
            params.reflections = st.reflAmt;
            params.reverb = st.revAmt;
            params.rt60Scale = st.rt60Scale;
            params.distAtten = st.distAtten;
            params.lfeCutoff = st.lfeCutoff;
            params.listenerYaw = st.listenerYaw;
            params.listenerPitch = st.listenerPitch;
            params.listenerRoll = st.listenerRoll;
            params.binauralProfile = st.binauralProfile;
            params.hrtfPreset = st.hrtfPreset;
            params.threads = st.renderThreads;
            params.chunkSeconds = st.chunkSeconds;
            params.chunkMemoryMb = 40;
            pr.params = params;
            return pr;
        }

        void beginApply() {
            if (applying) return;
            stopPreview(true);
            Prepared pr = prepareRender();
            final CyrSpatialEngine.Layout lay = st.layout;
            final int channels = lay.channels;
            final List<CyrSpatialEngine.ObjectDef> defs = pr.defs;
            final int totalFrames = pr.totalFrames;
            if (defs.isEmpty()) {
                setStatus("没有启用且可用的声音对象（请检查对象是否静音或片段是否丢失）");
                toast(state, "没有可渲染的声音对象");
                return;
            }
            if (totalFrames <= 0) {
                setStatus("对象音频为空，无法渲染");
                return;
            }
            final int baseStartFrames = pr.baseStart;
            final int renderRate = pr.rate;
            final int objectCount = defs.size();
            final CyrSpatialEngine.Params params = pr.params;
            final String metaJson = buildMetadata(st, params, defs, renderRate, totalFrames, channels, lay);
            final float[][] env = new float[channels][CyrSpatialEngine.blocksFor(totalFrames)];
            final File dir = new File(a.getFilesDir(), "cyr_spatial");
            if (!dir.exists()) dir.mkdirs();
            final String stamp = System.nanoTime() + "_" + (int) (Math.random() * 1000);
            final File wav = new File(dir, "spatial_" + lay.id + "_" + stamp + ".wav");
            final File jsonFile = new File(dir, "spatial_" + lay.id + "_" + stamp + ".objects.json");
            final File admFile = new File(dir, "spatial_" + lay.id + "_" + stamp + ".adm.xml");
            final File damfFile = new File(dir, "spatial_" + lay.id + "_" + stamp + ".damf.yaml");
            final boolean doJson = st.exportJson;
            final boolean doAdm = st.exportAdm;
            final boolean doDamf = st.exportDamf;
            final String admXml = doAdm ? CyrSpatialEngine.buildAdmXml(defs, params, renderRate, totalFrames, "CyrilMusic Spatial Mix") : null;
            final String damfYaml = doDamf ? CyrSpatialEngine.buildDamfYaml(defs, params, renderRate, totalFrames, "CyrilMusic Spatial Mix") : null;
            final int mode = st.outputMode;
            final Clip sourceClip = st.primaryClip;

            applying = true;
            apply.setEnabled(false);
            apply.setAlpha(0.6f);
            apply.setText("准备渲染…");
            if (btnPreview != null) {
                btnPreview.setEnabled(false);
                btnPreview.setAlpha(0.5f);
            }
            setStatus(String.format(Locale.US,
                    "正在多线程分块渲染 %d 个对象 → %s（%d 声道 · %d Hz · %.2f 秒）…",
                    objectCount, lay.label, channels, renderRate, totalFrames / (double) renderRate));

            new Thread(new Runnable() {
                @Override public void run() {
                    Throwable err = null;
                    PcmBuffer newPcm = null;
                    CyrSpatialEngine.RenderStats stats = null;
                    final Triple[] peakBox = new Triple[1];
                    try {
                        stats = CyrSpatialEngine.renderEx(wav, defs, renderRate, params, metaJson,
                                null, null, env, new CyrSpatialEngine.Progress() {
                            private int lastPct = -1;
                            @Override public void onProgress(int done, int total) {
                                final int pct = total > 0 ? Math.max(0, Math.min(100, (int) (100L * done / total))) : 100;
                                if (pct == lastPct && pct != 100) return;
                                lastPct = pct;
                                MAIN.post(new Runnable() {
                                    @Override public void run() {
                                        if (applying) apply.setText("渲染中 " + pct + "%");
                                    }
                                });
                            }
                        });
                        if (doJson) writeText(jsonFile, metaJson);
                        if (doAdm) writeText(admFile, admXml);
                        if (doDamf) writeText(damfFile, damfYaml);
                        try { System.gc(); } catch (Throwable ignored) { }
                        float[][] lr = CyrFfmpeg.readSpatialStereo(wav, totalFrames);
                        newPcm = CyrFfmpeg.registerSpatialWav(wav, lr[0], lr[1], env);
                        lr = null;
                        if (newPcm == null) throw new Exception("渲染结果登记失败");
                        try {
                            Triple peaks = PeakExtractor.INSTANCE.computeAll(newPcm);
                            peakBox[0] = peaks;
                            if (peaks != null) {
                                try { newPcm.setPeaks(peaks); } catch (Throwable ignored) { }
                            }
                        } catch (Throwable ignored) { }
                    } catch (Throwable t) {
                        err = t;
                        if (newPcm == null) {
                            try { if (wav.exists()) wav.delete(); } catch (Throwable ignored) { }
                            try { if (doJson && jsonFile.exists()) jsonFile.delete(); } catch (Throwable ignored) { }
                            try { if (doAdm && admFile.exists()) admFile.delete(); } catch (Throwable ignored) { }
                            try { if (doDamf && damfFile.exists()) damfFile.delete(); } catch (Throwable ignored) { }
                        }
                    }
                    final Throwable ferr = err;
                    final PcmBuffer fpcm = newPcm;
                    final CyrSpatialEngine.RenderStats fstats = stats;
                    final Triple fpeaks = peakBox[0];
                    MAIN.post(new Runnable() {
                        @Override public void run() {
                            applying = false;
                            apply.setEnabled(true);
                            apply.setAlpha(1f);
                            if (btnPreview != null) {
                                btnPreview.setEnabled(true);
                                btnPreview.setAlpha(1f);
                            }
                            if (ferr != null) {
                                apply.setText("生成全景声轨");
                                String em;
                                if (ferr instanceof OutOfMemoryError) {
                                    em = "内存不足（OOM）：已停止渲染并释放临时缓冲。请缩短片段、减少对象，或改用双耳 / 5.1 / 7.1 布局后重试";
                                } else {
                                    em = ferr.getMessage() == null ? ferr.getClass().getSimpleName() : ferr.getMessage();
                                }
                                setStatus("渲染失败：" + em);
                                toast(state, "全景声渲染失败：" + em);
                                return;
                            }
                            String bid = "spatial_" + lay.id + "_" + System.nanoTime();
                            boolean inserted = false;
                            boolean replaced = false;
                            try {
                                float[] pl = fpeaks != null ? (float[]) fpeaks.getFirst() : null;
                                float[] pr = fpeaks != null ? (float[]) fpeaks.getThird() : null;
                                String trackName = "全景声 · " + lay.shortLabel;
                                String clipName = "3D对象混音 " + lay.shortLabel + " · " + objectCount + "对象";
                                if (mode == 1 && sourceClip != null) {
                                    Clip live = null;
                                    try {
                                        Object r = CyrUndo.resolveClip(sourceClip);
                                        if (r instanceof Clip) live = (Clip) r;
                                    } catch (Throwable ignored) { }
                                    Track host = null;
                                    if (live != null) {
                                        try {
                                            List<Track> ts = Project.INSTANCE.getTracks();
                                            if (ts != null) {
                                                for (Track t : ts) {
                                                    if (t == null) continue;
                                                    List<Clip> cls = (List<Clip>) (Object) t.getClips();
                                                    if (cls != null && cls.contains(live)) { host = t; break; }
                                                }
                                            }
                                        } catch (Throwable ignored) { }
                                    }
                                    if (live != null && host != null) {
                                        CyrUndo.beforeChange();
                                        AudioBufferStore.INSTANCE.put(bid, fpcm);
                                        AudioBufferStore.INSTANCE.retain(bid);
                                        inserted = true;
                                        String oldBid = live.getBufferId();
                                        live.setBufferId(bid);
                                        live.setTimelineStart(baseStartFrames);
                                        live.setLength(totalFrames);
                                        live.setName(clipName);
                                        live.setColor("#FF8A65");
                                        if (pl != null) live.setPeaks(pl);
                                        if (pr != null) live.setPeaksR(pr);
                                        if (oldBid != null && !oldBid.equals(bid)) {
                                            try { CyrFfmpeg.copyChannelEdits(oldBid, bid); } catch (Throwable ignored) { }
                                            try { AudioBufferStore.INSTANCE.release(oldBid); } catch (Throwable ignored) { }
                                        }
                                        host.setName(trackName);
                                        host.setColor("#FF8A65");
                                        Project.INSTANCE.notifyChanged();
                                        replaced = true;
                                    }
                                }
                                if (!replaced) {
                                    CyrUndo.beforeChange();
                                    AudioBufferStore.INSTANCE.put(bid, fpcm);
                                    AudioBufferStore.INSTANCE.retain(bid);
                                    inserted = true;
                                    Clip newClip = addMixTrackToProject(bid, clipName, totalFrames, baseStartFrames,
                                            trackName, pl, pr);
                                    if (newClip == null) {
                                        inserted = false;
                                        throw new Exception("新增全景声轨失败");
                                    }
                                }
                                apply.setText(replaced ? "再次改写" : "再次生成");
                                StringBuilder side = new StringBuilder();
                                if (doJson) side.append(".objects.json ");
                                if (doAdm) side.append(".adm.xml ");
                                if (doDamf) side.append(".damf.yaml ");
                                String perf = "";
                                if (fstats != null) {
                                    perf = String.format(Locale.US, "；并行 %d 线程 / %d 分块 / %.2f 秒",
                                            fstats.threads, fstats.chunks, fstats.elapsedMs / 1000.0);
                                }
                                if (replaced) {
                                    setStatus(String.format(Locale.US,
                                            "已改写当前轨道「%s」：%s · %d 声道 · %d 对象 · %.2f 秒；原双声道片段已原地替换为全景声（可回退撤销）。%s",
                                            trackName, lay.label, channels, objectCount, totalFrames / (double) renderRate, perf));
                                    toast(state, "已改写当前轨道为 " + lay.label + " 全景声（" + channels + " 声道 · " + objectCount + " 对象）");
                                } else {
                                    setStatus(String.format(Locale.US,
                                            "已新增轨道「%s」：%s · %d 声道 · %d 对象 · %.2f 秒；元数据：cyrO%s%s。原片段保持不变。",
                                            trackName, lay.label, channels, objectCount, totalFrames / (double) renderRate,
                                            side.length() > 0 ? " + " + side.toString().trim() : "（未导出 sidecar）", perf));
                                    toast(state, "已生成 " + lay.label + " 全景声（" + channels + " 声道 · " + objectCount + " 对象）");
                                }
                            } catch (Throwable t) {
                                if (!inserted) {
                                    try { AudioBufferStore.INSTANCE.release(bid); } catch (Throwable ignored) { }
                                    try { if (wav.exists()) wav.delete(); } catch (Throwable ignored) { }
                                }
                                apply.setText("生成全景声轨");
                                String em = t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage();
                                setStatus("写入工程失败：" + em);
                                toast(state, "写入全景声轨失败：" + em);
                            }
                        }
                    });
                }
            }, "cyr-spatial-render").start();
        }

        // ==================================================== 流式预览（边渲染边播放）

        void beginPreview() {
            if (applying) {
                toast(state, "正在生成全景声轨，请稍候");
                return;
            }
            if (previewing) {
                stopPreview(false);
                return;
            }
            Prepared pr = prepareRender();
            final CyrSpatialEngine.Layout lay = st.layout;
            if (pr.defs.isEmpty() || pr.totalFrames <= 0) {
                setStatus("没有启用且可用的声音对象，无法预览");
                return;
            }
            // 预览不再截断为 10 秒：从开头流式渲染并播放完整片段，可随时点「停止预览」中断
            final int totalPrev = CyrSpatialEngine.totalFrames(pr.defs);
            if (totalPrev <= 0) {
                setStatus("对象音频为空，无法预览");
                return;
            }
            final CyrSpatialEngine.Params pp = pr.params;
            pp.chunkSeconds = Math.min(0.75f, Math.max(0.5f, st.chunkSeconds));
            pp.threads = st.renderThreads;
            final int rate = pr.rate;
            final File dir = new File(a.getFilesDir(), "cyr_spatial");
            if (!dir.exists()) dir.mkdirs();
            final File wav = new File(dir, "preview_" + lay.id + "_" + System.nanoTime() + ".wav");
            final int gen = ++previewGen;
            previewing = true;
            previewStop = false;
            if (btnPreview != null) {
                btnPreview.setText("停止预览");
                styleButton(btnPreview, true, false);
            }
            if (apply != null) {
                apply.setEnabled(false);
                apply.setAlpha(0.6f);
            }
            final float secs = totalPrev / (float) rate;
            setStatus(String.format(Locale.US,
                    "流式预览准备中：完整 %.1f 秒（%s · %d 声道）…首个分块渲染完就开始出声，边渲染边播放完整片段，可随时点「停止预览」。",
                    secs, lay.label, lay.channels));
            final List<CyrSpatialEngine.ObjectDef> pdefs = pr.defs;
            previewThread = new Thread(new Runnable() {
                @Override public void run() {
                    runPreview(gen, wav, pdefs, rate, pp, totalPrev, lay);
                }
            }, "cyr-spatial-preview");
            previewThread.start();
        }

        void stopPreview(boolean silent) {
            if (!previewing) return;
            previewStop = true;
            previewGen++;
            previewing = false;
            AudioTrack t = previewTrack;
            previewTrack = null;
            if (t != null) {
                try { t.pause(); } catch (Throwable ignored) { }
                try { t.flush(); } catch (Throwable ignored) { }
                try { t.stop(); } catch (Throwable ignored) { }
            }
            if (btnPreview != null) {
                btnPreview.setText("预览");
                styleButton(btnPreview, false, false);
            }
            if (apply != null) {
                apply.setEnabled(true);
                apply.setAlpha(1f);
            }
            if (!silent) setStatus("已停止全景声预览。");
        }

        private void runPreview(int gen, File wav, List<CyrSpatialEngine.ObjectDef> defs,
                                int rate, CyrSpatialEngine.Params params, int totalFrames,
                                CyrSpatialEngine.Layout lay) {
            Throwable err = null;
            AudioTrack track = null;
            final int[] written = {0};
            final int bufBytes = Math.max(4096, Math.min(rate * 2 * 2, 1 << 17));
            try {
                final float[][] gains = previewDownmixGains(lay);
                int minBuf = 0;
                try {
                    minBuf = AudioTrack.getMinBufferSize(rate,
                            AudioFormat.CHANNEL_OUT_STEREO, AudioFormat.ENCODING_PCM_16BIT);
                } catch (Throwable ignored) { }
                int bufSize = Math.max(bufBytes, minBuf);
                AudioAttributes attrs = new AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_MEDIA)
                        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                        .build();
                AudioFormat fmt = new AudioFormat.Builder()
                        .setEncoding(AudioFormat.ENCODING_PCM_16BIT)
                        .setSampleRate(rate)
                        .setChannelMask(AudioFormat.CHANNEL_OUT_STEREO)
                        .build();
                track = new AudioTrack.Builder()
                        .setAudioAttributes(attrs)
                        .setAudioFormat(fmt)
                        .setBufferSizeInBytes(bufSize)
                        .setTransferMode(AudioTrack.MODE_STREAM)
                        .build();
                previewTrack = track;
                track.play();
                final AudioTrack tr = track;
                CyrSpatialEngine.ChunkSink sink = new CyrSpatialEngine.ChunkSink() {
                    @Override public void onChunk(byte[] pcm, int startFrame, int frames) throws IOException {
                        if (previewStop || gen != previewGen) throw new IOException("预览已停止");
                        byte[] stereo = previewDownmixChunk(pcm, frames, gains, lay.channels);
                        int off = 0;
                        while (off < stereo.length) {
                            if (previewStop || gen != previewGen) throw new IOException("预览已停止");
                            int n = tr.write(stereo, off, stereo.length - off, AudioTrack.WRITE_BLOCKING);
                            if (n < 0) throw new IOException("AudioTrack 写入失败（" + n + "）");
                            off += n;
                        }
                        written[0] += frames;
                        final int wf = written[0];
                        MAIN.post(new Runnable() {
                            @Override public void run() {
                                if (gen == previewGen && previewing) {
                                    setStatus(String.format(Locale.US,
                                            "流式预览中：%s · 已播放 %.1f / %.1f 秒（分块渲染同时写入播放，点「停止预览」可中断）",
                                            lay.label, Math.min(wf, totalFrames) / (float) rate, totalFrames / (float) rate));
                                }
                            }
                        });
                    }
                };
                CyrSpatialEngine.renderEx(wav, defs, rate, params, null, null, null, null, null, sink);
                // 最后一个分块写入 AudioTrack 后仍有缓冲区余量在播放，稍微等待让尾音播完
                if (!previewStop && gen == previewGen) {
                    int tailMs = (int) (bufSize * 1000L / Math.max(1L, rate * 4L)) + 120;
                    try { Thread.sleep(Math.min(900, Math.max(150, tailMs))); } catch (InterruptedException ignored) { }
                }
            } catch (Throwable t) {
                err = t;
            } finally {
                if (track != null) {
                    try { if (track.getPlayState() != AudioTrack.PLAYSTATE_STOPPED) track.stop(); } catch (Throwable ignored) { }
                    try { track.release(); } catch (Throwable ignored) { }
                }
                try { if (wav.exists()) wav.delete(); } catch (Throwable ignored) { }
                final Throwable fe = err;
                final boolean stopped = previewStop || gen != previewGen;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (gen != previewGen) return;
                        previewing = false;
                        previewStop = false;
                        previewTrack = null;
                        if (btnPreview != null) {
                            btnPreview.setText("预览");
                            styleButton(btnPreview, false, false);
                        }
                        if (apply != null) {
                            apply.setEnabled(true);
                            apply.setAlpha(1f);
                        }
                        if (fe != null && !stopped) {
                            String em = fe.getMessage() == null ? fe.getClass().getSimpleName() : fe.getMessage();
                            setStatus("预览失败：" + em + "。可改用「生成全景声轨」完整渲染后监听。");
                            toast(state, "全景声预览失败：" + em);
                        } else if (stopped) {
                            setStatus("已停止全景声预览。");
                        } else {
                            setStatus(String.format(Locale.US,
                                    "流式预览播放完成（完整 %.1f 秒 · %s）。可调整参数后再次「预览」，或点「生成全景声轨」写入工程。",
                                    totalFrames / (float) rate, lay.label));
                        }
                    }
                });
            }
        }

        private float[][] previewDownmixGains(CyrSpatialEngine.Layout lay) {
            int n = Math.max(0, lay.channels);
            float[][] g = new float[n][2];
            if (lay.isAmbisonic() && n >= 2) {
                g[0][0] = g[0][1] = 0.7071f;
                g[1][0] = 0.62f;
                g[1][1] = -0.62f;
                return g;
            }
            for (int c = 0; c < n; c++) {
                String role = lay.roles != null && c < lay.roles.length && lay.roles[c] != null
                        ? lay.roles[c].toLowerCase(Locale.US) : "";
                if (role.equals("l")) {
                    g[c][0] = 1f;
                } else if (role.equals("r")) {
                    g[c][1] = 1f;
                } else if (role.equals("lfe")) {
                    g[c][0] = g[c][1] = 0.45f;
                } else if (role.equals("c") || role.startsWith("c")) {
                    g[c][0] = g[c][1] = 0.7071f;
                } else {
                    boolean left = role.startsWith("l") || role.endsWith("l") || role.contains("left");
                    boolean right = role.startsWith("r") || role.endsWith("r") || role.contains("right");
                    if (left) g[c][0] = 0.7f;
                    if (right) g[c][1] = 0.7f;
                    if (!left && !right) {
                        g[c][0] = g[c][1] = 0.55f;
                    }
                }
            }
            return g;
        }

        private byte[] previewDownmixChunk(byte[] pcm, int frames, float[][] gains, int ch) {
            byte[] out = new byte[frames * 4];
            int ip = 0, op = 0;
            final float scale = 0.82f;
            for (int f = 0; f < frames; f++) {
                float l = 0f, r = 0f;
                for (int c = 0; c < ch; c++) {
                    int lo = pcm[ip] & 0xff;
                    int hi = pcm[ip + 1];
                    int v = (short) ((hi << 8) | lo);
                    ip += 2;
                    l += v * gains[c][0];
                    r += v * gains[c][1];
                }
                int li = (int) (l * scale);
                int ri = (int) (r * scale);
                if (li > 32767) li = 32767;
                else if (li < -32768) li = -32768;
                if (ri > 32767) ri = 32767;
                else if (ri < -32768) ri = -32768;
                out[op++] = (byte) (li & 0xff);
                out[op++] = (byte) ((li >> 8) & 0xff);
                out[op++] = (byte) (ri & 0xff);
                out[op++] = (byte) ((ri >> 8) & 0xff);
            }
            return out;
        }
    }

    private static final class Pending {
        Obj obj;
        PcmBuffer pcm;
        int frames;
        int start;
    }

    private static Clip addMixTrackToProject(String bid, String clipName, int frames, int start,
                                             String trackName, float[] peaksL, float[] peaksR) throws Exception {
        Class<?> pcls = Class.forName("com.multitrack.app.model.Project");
        Object project = pcls.getField("INSTANCE").get(null);
        Method addTrack = pcls.getMethod("addTrack");
        Method addClip = pcls.getMethod("addClip",
                Class.forName("com.multitrack.app.model.Track"),
                String.class, String.class, int.class, int.class, String.class);
        Object trackObj = addTrack.invoke(project);
        if (trackObj instanceof Track) {
            Track tr = (Track) trackObj;
            try { tr.setName(trackName); } catch (Throwable ignored) { }
            try { tr.setColor("#FF8A65"); } catch (Throwable ignored) { }
        }
        Object clipObj = addClip.invoke(project, trackObj, bid, clipName, frames, start, "#FF8A65");
        Clip clip = clipObj instanceof Clip ? (Clip) clipObj : null;
        if (clip != null) {
            if (peaksL != null) { try { clip.setPeaks(peaksL); } catch (Throwable ignored) { } }
            if (peaksR != null) { try { clip.setPeaksR(peaksR); } catch (Throwable ignored) { } }
        }
        try { Project.INSTANCE.notifyChanged(); } catch (Throwable ignored) { }
        return clip;
    }

    // ============================================================ 元数据

    private static String buildMetadata(SceneState st, CyrSpatialEngine.Params params,
                                        List<CyrSpatialEngine.ObjectDef> defs,
                                        int rate, int frames, int channels,
                                        CyrSpatialEngine.Layout lay) {
        CyrSpatialEngine.RoomModel rm = CyrSpatialEngine.roomModel(params);
        StringBuilder sb = new StringBuilder(4096);
        sb.append("{\"format\":\"cyr_spatial_objects\",\"version\":2,\"generator\":\"CyrilMusic 4.0.73 CyrSpatial\",");
        sb.append("\"room\":{\"width_m\":").append(f3(params.roomW))
                .append(",\"depth_m\":").append(f3(params.roomD))
                .append(",\"height_m\":").append(f3(params.roomH))
                .append(",\"reverb_rt60_s\":").append(f3(rm.rt60))
                .append(",\"rt60_scale\":").append(f3(params.rt60Scale))
                .append(",\"reflections\":").append(f3(params.reflections))
                .append(",\"reverb\":").append(f3(params.reverb))
                .append(",\"distance_attenuation\":").append(f3(params.distAtten))
                .append(",\"lfe_cutoff_hz\":").append(f1(params.lfeCutoff)).append("},");
        sb.append("\"listener\":{\"position_m\":[0.0,").append(f3(params.roomH * 0.5f))
                .append(",0.0],\"forward\":\"+Z\",\"cube_labels\":[\"前\",\"后\",\"左\",\"右\",\"上\",\"下\"]")
                .append(",\"head_tracking\":{\"yaw_deg\":").append(f2(params.listenerYaw))
                .append(",\"pitch_deg\":").append(f2(params.listenerPitch))
                .append(",\"roll_deg\":").append(f2(params.listenerRoll)).append("}")
                .append(",\"binaural_profile\":").append(params.binauralProfile)
                .append(",\"hrtf_preset\":").append(params.hrtfPreset).append("},");
        sb.append("\"output\":{\"layout\":\"").append(CyrSpatialEngine.metaEscape(lay.id))
                .append("\",\"channels\":").append(channels).append(",\"roles\":[");
        for (int i = 0; i < lay.roles.length; i++) {
            if (i > 0) sb.append(',');
            sb.append('"').append(CyrSpatialEngine.metaEscape(lay.roles[i])).append('"');
        }
        sb.append("],\"sample_rate\":").append(rate).append(",\"frames\":").append(frames)
                .append(",\"binaural\":").append(lay.binaural)
                .append(",\"ambisonics\":").append(lay.isAmbisonic())
                .append(",\"ambi_order\":").append(lay.ambiOrder)
                .append(",\"ambisonic_convention\":\"").append(lay.isAmbisonic() ? "AmbiX/ACN/SN3D" : "none").append("\"")
                .append(",\"objects_chunk\":\"cyrO\",\"render\":\"object-based panning / HOA encoding + image-source early reflections + room reverb + 3DoF listener rotation\"},");
        sb.append("\"export\":{\"objects_json\":").append(st.exportJson)
                .append(",\"adm_xml\":").append(st.exportAdm)
                .append(",\"damf_yaml\":").append(st.exportDamf).append("},");
        sb.append("\"objects\":[");
        for (int i = 0; i < defs.size(); i++) {
            CyrSpatialEngine.ObjectDef d = defs.get(i);
            CyrSpatialEngine.ObjInfo info = CyrSpatialEngine.analyze(params, d.nx, d.ny, d.nz);
            if (i > 0) sb.append(',');
            sb.append("{\"index\":").append(i + 1)
                    .append(",\"name\":\"").append(CyrSpatialEngine.metaEscape(d.name)).append('"')
                    .append(",\"position_m\":[").append(f3(info.x)).append(',').append(f3(info.y)).append(',').append(f3(info.z)).append(']')
                    .append(",\"normalized\":[").append(f3(d.nx)).append(',').append(f3(d.ny)).append(',').append(f3(d.nz)).append(']')
                    .append(",\"azimuth_deg\":").append(f2(info.azDeg))
                    .append(",\"elevation_deg\":").append(f2(info.elDeg))
                    .append(",\"distance_m\":").append(f3(info.dist))
                    .append(",\"range\":\"").append(CyrSpatialEngine.metaEscape(info.rangeWord)).append('"')
                    .append(",\"direction\":\"").append(CyrSpatialEngine.metaEscape(info.dirWord)).append('"')
                    .append(",\"gain_db\":").append(f2(d.gainDb))
                    .append(",\"width\":").append(f3(d.spread))
                    .append(",\"divergence\":").append(f3(d.divergence))
                    .append(",\"occlusion\":").append(f3(d.occlusion))
                    .append(",\"near_field\":").append(f3(d.nearField))
                    .append(",\"zone\":").append(f3(d.zone))
                    .append(",\"channel_lock\":").append(d.channelLock)
                    .append(",\"offset_frames\":").append(d.offset);
            if (d.sourceLabel != null && !d.sourceLabel.isEmpty()) {
                sb.append(",\"source_stream\":\"").append(CyrSpatialEngine.metaEscape(d.sourceLabel)).append('"');
            }
            sb.append(",\"enabled\":true}");
        }
        sb.append("]}");
        return sb.toString();
    }

    private static String f1(float v) {
        if (Float.isNaN(v) || Float.isInfinite(v)) return "0";
        return String.format(Locale.US, "%.1f", v);
    }

    private static void writeText(File f, String text) throws Exception {
        File parent = f.getParentFile();
        if (parent != null && !parent.exists()) parent.mkdirs();
        FileOutputStream fos = new FileOutputStream(f);
        try {
            fos.write(text.getBytes("UTF-8"));
        } finally {
            try { fos.close(); } catch (Throwable ignored) { }
        }
    }

    // ============================================================ 3D 场景视图

    private static final class SpatialView extends View {
        interface Listener {
            void onSelectFromScene(int idx);
            void onObjectMoved();
            void onCubeFaceTapped(int face);
        }

        private final SceneState st;
        private Listener listener;

        // 相机
        private float eyeX, eyeY, eyeZ;
        private float fx, fy, fz, rx, ry, rz, ux, uy, uz;
        private float focal;
        private float camDist;

        private final Paint pFill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint pStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint pText = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint pDash = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path tmpPath = new Path();
        private final Path clipPath = new Path();
        private final RectF tmpRect = new RectF();
        private final float[] pc = new float[4];
        private final float[] sxBuf = new float[16];
        private final float[] syBuf = new float[16];
        private final boolean[] svBuf = new boolean[16];
        private final float[] objSX = new float[16];
        private final float[] objSY = new float[16];
        private final boolean[] objVis = new boolean[16];
        private final float[][] cubePX = new float[6][4];
        private final float[][] cubePY = new float[6][4];
        private final boolean[] cubeVis = new boolean[6];

        private int mode; // 0 none, 1 pending tap/orbit, 2 orbit, 3 drag object, 4 pinch, 5 joystick
        private float downX, downY, lastX, lastY, pinchStart, zoomStart;
        private boolean moved;
        private float joyNX, joyNY;
        private boolean joyActive;
        private boolean autoOrbit;
        private long lastTick;
        private final Runnable ticker = new Runnable() {
            @Override public void run() {
                long now = SystemClock.uptimeMillis();
                if (lastTick == 0L) lastTick = now;
                float dt = Math.min(0.06f, Math.max(0f, (now - lastTick) / 1000f));
                lastTick = now;
                boolean active = false;
                if (mode == 5 || joyActive) {
                    st.camYaw -= joyNX * 125f * dt;
                    st.camPitch = clamp(st.camPitch - joyNY * 85f * dt, -30f, 85f);
                    active = true;
                }
                if (autoOrbit && mode != 5) {
                    st.camYaw += 11f * dt;
                    active = true;
                }
                if (active) invalidate();
                if (mode == 5 || joyActive || autoOrbit) postOnAnimation(this);
                else lastTick = 0L;
            }
        };

        private static final float[][] FACE_N = {
                {0, 0, 1}, {0, 0, -1}, {-1, 0, 0}, {1, 0, 0}, {0, 1, 0}, {0, -1, 0}
        };
        private static final String[] FACE_LABEL = {"前", "后", "左", "右", "上", "下"};
        private static final int[][] FACE_V = {
                {0, 0, 1, 1, 0, 1, 1, 1, 1, 0, 1, 1}, // 前 +Z
                {1, 0, 0, 0, 0, 0, 0, 1, 0, 1, 1, 0}, // 后 -Z
                {0, 0, 0, 0, 0, 1, 0, 1, 1, 0, 1, 0}, // 左 -X
                {1, 0, 1, 1, 0, 0, 1, 1, 0, 1, 1, 1}, // 右 +X
                {0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0}, // 上 +Y
                {0, 0, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1}  // 下 -Y
        };
        private static final int[] FACE_COLOR = {
                0x804FC3F7, 0x665A8DB0, 0x6675CFE0, 0x6675CFE0, 0x8A7EE7FF, 0x552F6F8F
        };

        SpatialView(Context c, SceneState st) {
            super(c);
            this.st = st;
            setClickable(true);
            setFocusable(true);
            GradientDrawable bg = new GradientDrawable(
                    GradientDrawable.Orientation.TL_BR,
                    new int[]{0xFF0E1724, 0xFF080D15});
            bg.setCornerRadius(dp(11));
            bg.setStroke((int) dp(1), 0x33FFFFFF);
            setBackground(bg);
            pStroke.setStyle(Paint.Style.STROKE);
            pStroke.setStrokeWidth(dp(1.1f));
            pText.setTextAlign(Paint.Align.CENTER);
            pText.setTypeface(Typeface.DEFAULT_BOLD);
            pDash.setStyle(Paint.Style.STROKE);
            pDash.setStrokeWidth(dp(1.2f));
            pDash.setPathEffect(new DashPathEffect(new float[]{dp(4f), dp(4f)}, 0f));
        }

        void setListener(Listener l) {
            listener = l;
        }

        void resetCamera() {
            st.camYaw = 35f;
            st.camPitch = 24f;
            st.camZoom = 1f;
            invalidate();
        }

        void setAutoOrbit(boolean on) {
            autoOrbit = on;
            lastTick = 0L;
            if (on) {
                removeCallbacks(ticker);
                postOnAnimation(ticker);
            }
            invalidate();
        }

        void ensureTicker() {
            removeCallbacks(ticker);
            lastTick = 0L;
            postOnAnimation(ticker);
        }

        @Override protected void onDetachedFromWindow() {
            removeCallbacks(ticker);
            super.onDetachedFromWindow();
        }

        private float joyCx() { return dp(32f); }
        private float joyCy() { return getHeight() - dp(40f); }
        private float joyR() { return dp(20f); }

        private boolean inJoystick(float x, float y) {
            return Math.hypot(x - joyCx(), y - joyCy()) <= joyR() + dp(11f);
        }

        private void updateJoy(float x, float y) {
            float r = Math.max(dp(6f), joyR() * 0.82f);
            joyNX = clamp((x - joyCx()) / r, -1f, 1f);
            joyNY = clamp((y - joyCy()) / r, -1f, 1f);
        }

        private float dp(float v) {
            return v * getResources().getDisplayMetrics().density;
        }

        @Override protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            int w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            clipPath.reset();
            clipPath.addRoundRect(0, 0, w, h, dp(11), dp(11), Path.Direction.CW);
            canvas.save();
            canvas.clipPath(clipPath);
            updateCamera(w, h);
            drawRoom(canvas);
            drawEnergyField(canvas);
            drawSpeakers(canvas);
            drawListenerRing(canvas);
            drawObjectLinks(canvas);
            drawCube(canvas);
            drawObjects(canvas);
            drawHud(canvas);
            drawJoystick(canvas);
            canvas.restore();
        }

        private void updateCamera(int w, int h) {
            float W = clamp(st.roomW, 1.5f, 60f);
            float D = clamp(st.roomD, 1.5f, 60f);
            float H = clamp(st.roomH, 1.5f, 20f);
            float tx = 0f, ty = H * 0.44f, tz = 0f;
            float yaw = (float) Math.toRadians(st.camYaw);
            float pitch = (float) Math.toRadians(clamp(st.camPitch, -30f, 85f));
            float base = Math.max(W, D) * 1.15f + H * 0.85f + 1.15f;
            camDist = base / clamp(st.camZoom, 0.55f, 1.9f);
            float cdx = (float) (Math.sin(yaw) * Math.cos(pitch));
            float cdy = (float) Math.sin(pitch);
            float cdz = (float) (Math.cos(yaw) * Math.cos(pitch));
            eyeX = tx + cdx * camDist;
            eyeY = ty + cdy * camDist;
            eyeZ = tz + cdz * camDist;
            fx = tx - eyeX;
            fy = ty - eyeY;
            fz = tz - eyeZ;
            float fl = (float) Math.sqrt(fx * fx + fy * fy + fz * fz);
            if (fl < 1e-5f) { fx = 0; fy = 0; fz = -1; fl = 1; }
            fx /= fl; fy /= fl; fz /= fl;
            // right = forward × worldUp(0,1,0) = (-fz, 0, fx)
            rx = -fz; ry = 0f; rz = fx;
            float rl = (float) Math.sqrt(rx * rx + rz * rz);
            if (rl < 1e-5f) { rx = 1f; rz = 0f; rl = 1f; }
            rx /= rl; rz /= rl;
            // up = right × forward
            ux = ry * fz - rz * fy;
            uy = rz * fx - rx * fz;
            uz = rx * fy - ry * fx;
            float ul = (float) Math.sqrt(ux * ux + uy * uy + uz * uz);
            if (ul < 1e-5f) { ux = 0; uy = 1; uz = 0; ul = 1; }
            ux /= ul; uy /= ul; uz /= ul;
            focal = h * 2.0f;
        }

        private boolean projTo(int idx, float x, float y, float z) {
            float vx = x - eyeX, vy = y - eyeY, vz = z - eyeZ;
            float camX = vx * rx + vy * ry + vz * rz;
            float camY = vx * ux + vy * uy + vz * uz;
            float camZ = vx * fx + vy * fy + vz * fz;
            if (camZ < 0.12f) {
                if (idx >= 0 && idx < svBuf.length) svBuf[idx] = false;
                return false;
            }
            float sx = getWidth() * 0.5f + focal * camX / camZ;
            float sy = getHeight() * 0.5f - focal * camY / camZ;
            if (idx >= 0 && idx < svBuf.length) {
                sxBuf[idx] = sx;
                syBuf[idx] = sy;
                pc[2] = camZ;
                svBuf[idx] = true;
            }
            pc[0] = sx;
            pc[1] = sy;
            pc[2] = camZ;
            return true;
        }

        private void seg(Canvas c, Paint p, float x1, float y1, float z1, float x2, float y2, float z2) {
            if (!projTo(0, x1, y1, z1)) return;
            float ax = pc[0], ay = pc[1];
            if (!projTo(1, x2, y2, z2)) return;
            c.drawLine(ax, ay, pc[0], pc[1], p);
        }

        private void drawRoom(Canvas c) {
            float W = st.roomW, D = st.roomD, H = st.roomH;
            float x0 = -W * 0.5f, x1 = W * 0.5f, z0 = -D * 0.5f, z1 = D * 0.5f;
            pStroke.setStrokeWidth(dp(1.2f));
            // 地板填充
            boolean floorOk = projTo(0, x0, 0, z0) && projTo(1, x1, 0, z0)
                    && projTo(2, x1, 0, z1) && projTo(3, x0, 0, z1);
            if (floorOk) {
                tmpPath.reset();
                tmpPath.moveTo(sxBuf[0], syBuf[0]);
                tmpPath.lineTo(sxBuf[1], syBuf[1]);
                tmpPath.lineTo(sxBuf[2], syBuf[2]);
                tmpPath.lineTo(sxBuf[3], syBuf[3]);
                tmpPath.close();
                pFill.setStyle(Paint.Style.FILL);
                pFill.setColor(0x1A4FC3F7);
                c.drawPath(tmpPath, pFill);
            }
            // 地板边缘
            pStroke.setColor(0x994B6C8C);
            seg(c, pStroke, x0, 0, z0, x1, 0, z0);
            seg(c, pStroke, x1, 0, z0, x1, 0, z1);
            seg(c, pStroke, x1, 0, z1, x0, 0, z1);
            seg(c, pStroke, x0, 0, z1, x0, 0, z0);
            // 地板网格
            pStroke.setStrokeWidth(dp(0.8f));
            pStroke.setColor(0x2E6FA8CE);
            float step = Math.max(W, D) > 10f ? 2f : 1f;
            for (float gx = x0 + step; gx < x1 - 0.01f; gx += step) {
                seg(c, pStroke, gx, 0, z0, gx, 0, z1);
            }
            for (float gz = z0 + step; gz < z1 - 0.01f; gz += step) {
                seg(c, pStroke, x0, 0, gz, x1, 0, gz);
            }
            // 墙体轮廓
            pStroke.setStrokeWidth(dp(1.2f));
            pStroke.setColor(0x704B6C8C);
            seg(c, pStroke, x0, 0, z0, x0, H, z0);
            seg(c, pStroke, x1, 0, z0, x1, H, z0);
            seg(c, pStroke, x1, 0, z1, x1, H, z1);
            seg(c, pStroke, x0, 0, z1, x0, H, z1);
            seg(c, pStroke, x0, H, z0, x1, H, z0);
            seg(c, pStroke, x1, H, z0, x1, H, z1);
            seg(c, pStroke, x1, H, z1, x0, H, z1);
            seg(c, pStroke, x0, H, z1, x0, H, z0);
            // 墙面水平参考线
            pStroke.setStrokeWidth(dp(0.8f));
            pStroke.setColor(0x245B88AB);
            float hStep = H > 5f ? 2f : 1f;
            for (float hy = hStep; hy < H - 0.01f; hy += hStep) {
                seg(c, pStroke, x0, hy, z0, x1, hy, z0);
                seg(c, pStroke, x1, hy, z0, x1, hy, z1);
                seg(c, pStroke, x1, hy, z1, x0, hy, z1);
                seg(c, pStroke, x0, hy, z1, x0, hy, z0);
            }
        }

        private void drawSpeakers(Canvas c) {
            CyrSpatialEngine.Layout lay = st.layout;
            if (lay == null) return;
            float W = st.roomW, D = st.roomD, H = st.roomH;
            float cy = H * 0.5f;
            if (lay.isAmbisonic()) {
                // AmbiX / HOA：绘制斐波那契球面虚拟解码点（AllRAD / EnergyVisualizer 思路）
                int m = 26;
                float rr = Math.min(W, D) * 0.38f;
                float ySpan = Math.max(0.2f, H * 0.36f);
                for (int i = 0; i < m; i++) {
                    float yy = 1f - 2f * (i + 0.5f) / m;
                    float rad = (float) Math.sqrt(Math.max(0f, 1f - yy * yy));
                    float theta = i * 2.399963f;
                    float x = (float) (Math.cos(theta) * rad * rr);
                    float z = (float) (Math.sin(theta) * rad * rr);
                    float y = clamp(cy + yy * ySpan, H * 0.12f, H * 0.92f);
                    if (!projTo(0, x, y, z)) continue;
                    pFill.setStyle(Paint.Style.FILL);
                    pFill.setColor(0x995FC8E8);
                    c.drawCircle(pc[0], pc[1], dp(1.9f), pFill);
                }
                pText.setTypeface(Typeface.DEFAULT);
                pText.setTextSize(dp(7.8f));
                pText.setColor(0xB3B8DCEE);
                pText.setTextAlign(Paint.Align.RIGHT);
                c.drawText("AmbiX " + lay.ambiOrder + "阶 · 26 虚拟解码点", getWidth() - dp(12f), getHeight() - dp(10f), pText);
                pText.setTextAlign(Paint.Align.CENTER);
                pText.setTypeface(Typeface.DEFAULT_BOLD);
                return;
            }
            float rxR = W * 0.43f, rzR = D * 0.43f;
            float topSpan = Math.max(0.1f, Math.min(H * 0.42f, H * 0.5f - 0.08f));
            for (int i = 0; i < lay.channels; i++) {
                String role = lay.roles[i];
                float x, y, z;
                if (i == lay.lfeIndex) {
                    x = 0f; y = Math.max(0.12f, H * 0.12f); z = D * 0.34f;
                } else if (lay.binaural) {
                    double az = Math.toRadians(lay.az[i]);
                    float rr = Math.min(W, D) * 0.30f;
                    x = (float) (Math.sin(az) * rr);
                    z = (float) (Math.cos(az) * rr);
                    y = cy;
                } else {
                    double az = Math.toRadians(lay.az[i]);
                    double el = Math.toRadians(lay.el[i]);
                    x = (float) (Math.sin(az) * Math.cos(el) * rxR);
                    z = (float) (Math.cos(az) * Math.cos(el) * rzR);
                    y = cy + (float) (Math.sin(el) * topSpan);
                    y = clamp(y, H * 0.10f, H * 0.94f);
                }
                if (!projTo(0, x, y, z)) continue;
                float sx = pc[0], sy = pc[1];
                pFill.setStyle(Paint.Style.FILL);
                boolean lfe = i == lay.lfeIndex;
                pFill.setColor(lfe ? 0xCCFFB74D : 0xB38FD8FF);
                c.drawCircle(sx, sy, dp(lfe ? 3.0f : 2.6f), pFill);
                pText.setTypeface(Typeface.DEFAULT);
                pText.setTextSize(dp(7.6f));
                pText.setColor(lfe ? 0xCCFFCF80 : 0xB3B8DCEE);
                float ty = sy - dp(7f);
                if (ty < dp(12f)) ty = sy + dp(12f);
                c.drawText(role, sx, ty, pText);
            }
            pText.setTypeface(Typeface.DEFAULT_BOLD);
        }

        private void drawListenerRing(Canvas c) {
            float W = st.roomW, D = st.roomD, H = st.roomH;
            float r = Math.max(0.32f, Math.min(W, D) * 0.085f);
            pStroke.setStrokeWidth(dp(1.2f));
            pStroke.setColor(0x8A4FC3F7);
            int segs = 28;
            float px = 0, py = 0;
            boolean has = false;
            for (int i = 0; i <= segs; i++) {
                double a = Math.PI * 2.0 * i / segs;
                float x = (float) Math.sin(a) * r;
                float z = (float) Math.cos(a) * r;
                if (projTo(0, x, 0.015f, z)) {
                    float nx = pc[0], ny = pc[1];
                    if (has) c.drawLine(px, py, nx, ny, pStroke);
                    px = nx; py = ny; has = true;
                } else {
                    has = false;
                }
            }
            // 听者朝向箭头（listenerYaw，正=向右转头）
            double yaw = Math.toRadians(st.listenerYaw);
            float fx = (float) Math.sin(yaw), fz = (float) Math.cos(yaw);
            float len = Math.max(0.42f, r * 1.9f);
            if (projTo(0, 0f, 0.03f, 0f)) {
                float cx = pc[0], cy = pc[1];
                if (projTo(1, fx * len, 0.03f, fz * len)) {
                    float tx = pc[0], ty = pc[1];
                    pStroke.setStrokeWidth(dp(1.8f));
                    pStroke.setColor(0xCCFFB74D);
                    c.drawLine(cx, cy, tx, ty, pStroke);
                    pFill.setStyle(Paint.Style.FILL);
                    pFill.setColor(0xE6FFB74D);
                    c.drawCircle(tx, ty, dp(2.4f), pFill);
                }
            }
        }

        private void drawEnergyField(Canvas c) {
            if (!st.energyViz || st.objects.isEmpty()) return;
            float W = st.roomW, D = st.roomD;
            int bins = 36;
            float[] energy = new float[bins];
            float[] objAz = new float[st.objects.size()];
            float[] objW = new float[st.objects.size()];
            float maxE = 0f;
            int nObj = 0;
            for (Obj o : st.objects) {
                if (o == null || !o.enabled) continue;
                CyrSpatialEngine.ObjInfo info = CyrSpatialEngine.analyze(st.p, o.nx, o.ny, o.nz);
                objAz[nObj] = info.azDeg;
                objW[nObj] = CyrSpatialEngine.gainLinear(o.gainDb) / (1f + 0.16f * info.dist);
                nObj++;
            }
            for (int b = 0; b < bins; b++) {
                float az = -180f + (b + 0.5f) * 360f / bins;
                float sum = 0f;
                for (int i = 0; i < nObj; i++) {
                    float d = objAz[i] - az;
                    while (d > 180f) d -= 360f;
                    while (d < -180f) d += 360f;
                    float sigma = 26f;
                    sum += objW[i] * (float) Math.exp(-(d * d) / (2f * sigma * sigma));
                }
                energy[b] = sum;
                if (sum > maxE) maxE = sum;
            }
            if (maxE < 1e-5f) return;
            float maxR = Math.min(W, D) * 0.42f;
            tmpPath.reset();
            boolean started = false;
            float firstX = 0f, firstY = 0f;
            for (int b = 0; b <= bins; b++) {
                int bi = b % bins;
                float az = -180f + (bi + 0.5f) * 360f / bins;
                float e = (float) Math.sqrt(clamp(energy[bi] / maxE, 0f, 1f));
                float rad = maxR * (0.10f + 0.90f * e);
                float x = (float) Math.sin(Math.toRadians(az)) * rad;
                float z = (float) Math.cos(Math.toRadians(az)) * rad;
                if (!projTo(0, x, 0.025f, z)) {
                    started = false;
                    continue;
                }
                if (!started) {
                    tmpPath.moveTo(pc[0], pc[1]);
                    if (b == 0) { firstX = pc[0]; firstY = pc[1]; }
                    started = true;
                } else {
                    tmpPath.lineTo(pc[0], pc[1]);
                }
            }
            tmpPath.close();
            pFill.setStyle(Paint.Style.FILL);
            pFill.setColor(0x2E4FC3F7);
            c.drawPath(tmpPath, pFill);
            pStroke.setStrokeWidth(dp(1.2f));
            pStroke.setColor(0xB34FC3F7);
            c.drawPath(tmpPath, pStroke);
        }

        private void drawJoystick(Canvas c) {
            float cx = joyCx(), cy = joyCy(), r = joyR();
            pFill.setStyle(Paint.Style.FILL);
            pFill.setColor(0x66070E17);
            c.drawCircle(cx, cy, r + dp(3f), pFill);
            pStroke.setStrokeWidth(dp(1.2f));
            pStroke.setColor(joyActive ? 0xE68FD8FF : 0x995B88AB);
            c.drawCircle(cx, cy, r, pStroke);
            pStroke.setColor(0x33FFFFFF);
            c.drawLine(cx - r * 0.66f, cy, cx + r * 0.66f, cy, pStroke);
            c.drawLine(cx, cy - r * 0.66f, cx, cy + r * 0.66f, pStroke);
            float kx = cx + joyNX * r * 0.62f;
            float ky = cy + joyNY * r * 0.62f;
            pFill.setColor(joyActive ? 0xE64FC3F7 : 0xB34FC3F7);
            c.drawCircle(kx, ky, dp(7.2f), pFill);
            pStroke.setColor(0xE6E6F7FF);
            pStroke.setStrokeWidth(dp(1.2f));
            c.drawCircle(kx, ky, dp(7.2f), pStroke);
            pText.setTypeface(Typeface.DEFAULT);
            pText.setTextSize(dp(7.4f));
            pText.setColor(0xB3B8DCEE);
            pText.setTextAlign(Paint.Align.CENTER);
            c.drawText("视角摇杆", cx, cy + r + dp(11f), pText);
            pText.setTypeface(Typeface.DEFAULT_BOLD);
        }

        private void drawObjectLinks(Canvas c) {
            Obj sel = st.selectedObj();
            if (sel == null) return;
            float W = st.roomW, D = st.roomD, H = st.roomH;
            float cy = H * 0.5f;
            float ox = (sel.nx - 0.5f) * W;
            float oy = sel.ny * H;
            float oz = (sel.nz - 0.5f) * D;
            boolean hasCenter = projTo(0, 0f, cy, 0f);
            float cxs = pc[0], cys = pc[1];
            boolean hasObj = projTo(1, ox, oy, oz);
            float oxs = pc[0], oys = pc[1];
            if (hasCenter && hasObj) {
                pDash.setColor(0xA6FFB74D);
                c.drawLine(cxs, cys, oxs, oys, pDash);
            }
            boolean hasFloor = projTo(2, ox, 0.02f, oz);
            if (hasObj && hasFloor) {
                pDash.setColor(0x66D9E6F2);
                c.drawLine(pc[0], pc[1], oxs, oys, pDash);
                // 地面投影椭圆 / 扩散范围
                float depth = pc[2];
                float radPx = Math.max(dp(5f), focal * (0.12f + 0.25f * sel.spread + 0.20f * sel.divergence) / Math.max(0.5f, depth));
                pFill.setStyle(Paint.Style.FILL);
                pFill.setColor(0x26FFB74D);
                c.drawOval(new RectF(pc[0] - radPx, pc[1] - radPx * 0.42f,
                        pc[0] + radPx, pc[1] + radPx * 0.42f), pFill);
                pStroke.setStrokeWidth(dp(1.0f));
                pStroke.setColor(0x66FFB74D);
                c.drawOval(new RectF(pc[0] - radPx, pc[1] - radPx * 0.42f,
                        pc[0] + radPx, pc[1] + radPx * 0.42f), pStroke);
            }
        }

        private void drawCube(Canvas c) {
            for (int i = 0; i < cubeVis.length; i++) cubeVis[i] = false;
            float W = st.roomW, D = st.roomD, H = st.roomH;
            float cx = 0f, cy = H * 0.5f, cz = 0f;
            float S = clamp(Math.min(Math.min(W, D), H) * 0.16f, 0.40f, 0.98f);
            float x0 = cx - S, x1 = cx + S;
            float y0 = cy - S, y1 = cy + S;
            float z0 = cz - S, z1 = cz + S;

            int[] order = new int[6];
            int count = 0;
            float[] dep = new float[6];
            for (int f = 0; f < 6; f++) {
                float nx = FACE_N[f][0], ny = FACE_N[f][1], nz = FACE_N[f][2];
                float fcx = cx + nx * S, fcy = cy + ny * S, fcz = cz + nz * S;
                float vx = eyeX - fcx, vy = eyeY - fcy, vz = eyeZ - fcz;
                float dot = vx * nx + vy * ny + vz * nz;
                if (dot <= 0.015f) continue;
                order[count] = f;
                dep[count] = vx * vx + vy * vy + vz * vz;
                count++;
            }
            // 远面先画
            for (int i = 0; i < count; i++) {
                for (int j = i + 1; j < count; j++) {
                    if (dep[j] > dep[i]) {
                        float td = dep[i]; dep[i] = dep[j]; dep[j] = td;
                        int ti = order[i]; order[i] = order[j]; order[j] = ti;
                    }
                }
            }
            for (int k = 0; k < count; k++) {
                int f = order[k];
                int[] v = FACE_V[f];
                boolean ok = true;
                for (int i = 0; i < 4; i++) {
                    float vx = v[i * 3];
                    float vy = v[i * 3 + 1];
                    float vz = v[i * 3 + 2];
                    float px = (vx == 0) ? x0 : x1;
                    float py = (vy == 0) ? y0 : y1;
                    float pz = (vz == 0) ? z0 : z1;
                    if (!projTo(i, px, py, pz)) { ok = false; break; }
                }
                if (!ok) continue;
                cubeVis[f] = true;
                for (int i = 0; i < 4; i++) {
                    cubePX[f][i] = sxBuf[i];
                    cubePY[f][i] = syBuf[i];
                }
                tmpPath.reset();
                tmpPath.moveTo(sxBuf[0], syBuf[0]);
                tmpPath.lineTo(sxBuf[1], syBuf[1]);
                tmpPath.lineTo(sxBuf[2], syBuf[2]);
                tmpPath.lineTo(sxBuf[3], syBuf[3]);
                tmpPath.close();
                pFill.setStyle(Paint.Style.FILL);
                pFill.setColor(FACE_COLOR[f]);
                c.drawPath(tmpPath, pFill);
                pStroke.setStrokeWidth(dp(1.2f));
                pStroke.setColor(0xD9C7ECFF);
                c.drawPath(tmpPath, pStroke);

                float nx = FACE_N[f][0], ny = FACE_N[f][1], nz = FACE_N[f][2];
                float fcx = cx + nx * S, fcy = cy + ny * S, fcz = cz + nz * S;
                if (!projTo(0, fcx, fcy, fcz)) continue;
                pText.setTypeface(Typeface.DEFAULT_BOLD);
                pText.setTextSize(dp(12.5f));
                pText.setColor(0xFFF2F7FF);
                pText.setShadowLayer(dp(3f), 0f, dp(1f), 0xCC000000);
                Paint.FontMetrics fm = pText.getFontMetrics();
                float baseline = pc[1] - (fm.ascent + fm.descent) * 0.5f;
                c.drawText(FACE_LABEL[f], pc[0], baseline, pText);
                pText.clearShadowLayer();
            }
        }

        private void drawObjects(Canvas c) {
            int n = Math.min(st.objects.size(), objVis.length);
            for (int i = 0; i < objVis.length; i++) objVis[i] = false;
            float W = st.roomW, D = st.roomD, H = st.roomH;
            for (int i = 0; i < n; i++) {
                Obj o = st.objects.get(i);
                float ox = (o.nx - 0.5f) * W;
                float oy = o.ny * H;
                float oz = (o.nz - 0.5f) * D;
                if (projTo(0, ox, oy, oz)) {
                    objVis[i] = true;
                    objSX[i] = pc[0];
                    objSY[i] = pc[1];
                }
            }
            // 先画未选中的，最后画选中对象
            for (int pass = 0; pass < 2; pass++) {
                for (int i = 0; i < n; i++) {
                    boolean isSel = i == st.selected;
                    if ((pass == 0 && isSel) || (pass == 1 && !isSel)) continue;
                    if (!objVis[i]) continue;
                    Obj o = st.objects.get(i);
                    float x = objSX[i], y = objSY[i];
                    float r = (isSel ? dp(11f) : dp(8.5f)) + o.spread * dp(3.5f);
                    int col = o.enabled ? o.color() : 0xFF7D8A97;
                    float alpha = o.enabled ? 1f : 0.45f;
                    if (isSel) {
                        pFill.setStyle(Paint.Style.FILL);
                        pFill.setColor(withAlpha(col, 0x44));
                        c.drawCircle(x, y, r + dp(7f), pFill);
                        pStroke.setStrokeWidth(dp(1.4f));
                        pStroke.setColor(withAlpha(0xFFFFFFFF, 0x99));
                        c.drawCircle(x, y, r + dp(4.5f), pStroke);
                    }
                    pFill.setStyle(Paint.Style.FILL);
                    pFill.setColor(withAlpha(0xFF07121C, isSel ? 0x66 : 0x44));
                    c.drawCircle(x + dp(1.2f), y + dp(2.2f), r, pFill);
                    pFill.setColor(withAlpha(col, Math.round(alpha * 255f)));
                    c.drawCircle(x, y, r, pFill);
                    pStroke.setStrokeWidth(dp(1.3f));
                    pStroke.setColor(withAlpha(0xFFFFFFFF, Math.round(alpha * 0xCC)));
                    c.drawCircle(x, y, r, pStroke);
                    pText.setTypeface(Typeface.DEFAULT_BOLD);
                    pText.setTextSize(isSel ? dp(10.8f) : dp(9.2f));
                    pText.setColor(0xFF07121C);
                    Paint.FontMetrics fm = pText.getFontMetrics();
                    c.drawText(String.valueOf(i + 1), x, y - (fm.ascent + fm.descent) * 0.5f, pText);
                }
            }
        }

        private void drawHud(Canvas c) {
            int w = getWidth();
            Obj sel = st.selectedObj();
            pText.setTypeface(Typeface.DEFAULT_BOLD);
            pText.setTextSize(dp(10f));
            pText.setTextAlign(Paint.Align.LEFT);
            String line1;
            if (sel != null) {
                line1 = "对象 " + (st.selected + 1) + "/" + st.objects.size() + " · " + shortText(sel.name, 14);
            } else {
                line1 = "对象式 3D 声场";
            }
            String line2 = "视角 偏航 " + Math.round(st.camYaw) + "° · 俯仰 " + Math.round(st.camPitch)
                    + "° · 缩放 " + String.format(Locale.US, "%.1f", st.camZoom) + "×"
                    + " · 听者 " + Math.round(st.listenerYaw) + "°";
            String line3 = "摇杆/拖空白=视角 · 双指=缩放 · 点面=方位"
                    + (st.energyViz ? " · 能量图开" : "");
            float tw1 = pText.measureText(line1);
            pText.setTextSize(dp(8.0f));
            float tw2 = pText.measureText(line2);
            float tw3 = pText.measureText(line3);
            float pad = dp(7f), lineH = dp(11.5f);
            float boxW = Math.max(tw1, Math.max(tw2, tw3)) + pad * 2f;
            float boxH = lineH * 3f + pad * 1.1f;
            tmpRect.set(dp(8f), dp(8f), dp(8f) + boxW, dp(8f) + boxH);
            pFill.setStyle(Paint.Style.FILL);
            pFill.setColor(0x99070E17);
            c.drawRoundRect(tmpRect, dp(7f), dp(7f), pFill);
            pStroke.setStrokeWidth(dp(0.8f));
            pStroke.setColor(0x33FFFFFF);
            c.drawRoundRect(tmpRect, dp(7f), dp(7f), pStroke);
            pText.setTextSize(dp(10f));
            pText.setColor(0xFFF2F7FF);
            c.drawText(line1, dp(8f) + pad, dp(8f) + pad * 0.55f + dp(10f), pText);
            pText.setTextSize(dp(8.0f));
            pText.setColor(0xFF9FB6C9);
            c.drawText(line2, dp(8f) + pad, dp(8f) + pad * 0.55f + dp(10f) + lineH, pText);
            pText.setTextSize(dp(7.4f));
            pText.setColor(0xFF7F9AAE);
            c.drawText(line3, dp(8f) + pad, dp(8f) + pad * 0.55f + dp(10f) + lineH * 2f, pText);

            // 右上角布局徽标
            String badge = st.layout.shortLabel + " · " + st.layout.channels + " 声道";
            pText.setTextSize(dp(9f));
            float bw = pText.measureText(badge) + dp(14f);
            tmpRect.set(w - dp(8f) - bw, dp(8f), w - dp(8f), dp(8f) + dp(21f));
            pFill.setColor(0xB31B2E42);
            c.drawRoundRect(tmpRect, dp(10f), dp(10f), pFill);
            pStroke.setColor(0x664FC3F7);
            c.drawRoundRect(tmpRect, dp(10f), dp(10f), pStroke);
            pText.setColor(0xFFB3E5FC);
            pText.setTextAlign(Paint.Align.RIGHT);
            c.drawText(badge, w - dp(8f) - dp(7f), dp(8f) + dp(14.5f), pText);
            pText.setTextAlign(Paint.Align.CENTER);
        }

        // ------------------------------------------------ 触摸交互（旋转 / 缩放 / 拖动对象 / 点地面定位）

        @Override public boolean onTouchEvent(MotionEvent e) {
            int action = e.getActionMasked();
            float x = e.getX(), y = e.getY();
            switch (action) {
                case MotionEvent.ACTION_DOWN: {
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                    downX = lastX = x;
                    downY = lastY = y;
                    moved = false;
                    if (inJoystick(x, y)) {
                        mode = 5;
                        joyActive = true;
                        updateJoy(x, y);
                        ensureTicker();
                        invalidate();
                        return true;
                    }
                    int hit = hitObject(x, y);
                    if (hit >= 0) {
                        mode = 3;
                        if (st.selected != hit) {
                            st.selected = hit;
                            if (listener != null) listener.onSelectFromScene(hit);
                        } else {
                            invalidate();
                        }
                    } else {
                        mode = 1;
                    }
                    return true;
                }
                case MotionEvent.ACTION_POINTER_DOWN: {
                    if (mode == 5) return true;
                    if (e.getPointerCount() >= 2) {
                        mode = 4;
                        pinchStart = (float) Math.hypot(e.getX(0) - e.getX(1), e.getY(0) - e.getY(1));
                        zoomStart = st.camZoom;
                    }
                    return true;
                }
                case MotionEvent.ACTION_POINTER_UP: {
                    if (mode == 5) return true;
                    mode = 0;
                    return true;
                }
                case MotionEvent.ACTION_MOVE: {
                    if (mode == 5) {
                        updateJoy(x, y);
                        invalidate();
                        return true;
                    }
                    if (mode == 4 && e.getPointerCount() >= 2) {
                        float d = (float) Math.hypot(e.getX(0) - e.getX(1), e.getY(0) - e.getY(1));
                        if (pinchStart > dp(8f)) {
                            st.camZoom = clamp(zoomStart * d / pinchStart, 0.55f, 1.9f);
                            invalidate();
                        }
                        return true;
                    }
                    if (mode == 3) {
                        Obj o = st.selectedObj();
                        if (o != null) {
                            float planeY = o.ny * st.roomH;
                            if (rayToPlane(x, y, planeY, pc)) {
                                float W = st.roomW, D = st.roomD;
                                float wx = clamp(pc[0], -W * 0.5f + 0.10f, W * 0.5f - 0.10f);
                                float wz = clamp(pc[2], -D * 0.5f + 0.10f, D * 0.5f - 0.10f);
                                o.nx = clamp((wx + W * 0.5f) / W, 0.03f, 0.97f);
                                o.nz = clamp((wz + D * 0.5f) / D, 0.03f, 0.97f);
                                if (listener != null) listener.onObjectMoved();
                                invalidate();
                            }
                        }
                        return true;
                    }
                    if (mode == 1 || mode == 2) {
                        float dx = x - lastX, dy = y - lastY;
                        if (!moved && Math.hypot(x - downX, y - downY) > dp(4.5f)) {
                            moved = true;
                            mode = 2;
                        }
                        if (mode == 2) {
                            st.camYaw -= dx * 0.42f;
                            st.camPitch = clamp(st.camPitch + dy * 0.34f, -30f, 85f);
                            invalidate();
                        }
                        lastX = x;
                        lastY = y;
                        return true;
                    }
                    return true;
                }
                case MotionEvent.ACTION_UP: {
                    if (mode == 5) {
                        joyActive = false;
                        joyNX = 0f;
                        joyNY = 0f;
                        if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                        mode = 0;
                        invalidate();
                        return true;
                    }
                    if (mode == 1 && !moved) {
                        int face = hitCubeFace(x, y);
                        if (face >= 0) {
                            if (listener != null) listener.onCubeFaceTapped(face);
                        } else {
                        // 点按空白/地面：把选中对象放到该地面点
                        Obj o = st.selectedObj();
                        if (o != null && rayToPlane(x, y, 0f, pc)) {
                            float W = st.roomW, D = st.roomD;
                            if (pc[0] >= -W * 0.5f && pc[0] <= W * 0.5f
                                    && pc[2] >= -D * 0.5f && pc[2] <= D * 0.5f) {
                                o.nx = clamp((pc[0] + W * 0.5f) / W, 0.03f, 0.97f);
                                o.nz = clamp((pc[2] + D * 0.5f) / D, 0.03f, 0.97f);
                                if (listener != null) listener.onObjectMoved();
                                invalidate();
                            }
                        }
                        }
                        performClick();
                    }
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                    mode = 0;
                    return true;
                }
                case MotionEvent.ACTION_CANCEL: {
                    joyActive = false;
                    joyNX = 0f;
                    joyNY = 0f;
                    if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                    mode = 0;
                    invalidate();
                    return true;
                }
            }
            return true;
        }

        @Override public boolean performClick() {
            super.performClick();
            return true;
        }

        private int hitObject(float x, float y) {
            int n = Math.min(st.objects.size(), objVis.length);
            float threshold = dp(25f);
            int best = -1;
            float bestD = Float.MAX_VALUE;
            for (int i = n - 1; i >= 0; i--) {
                if (!objVis[i]) continue;
                float d = (float) Math.hypot(x - objSX[i], y - objSY[i]);
                float r = threshold + st.objects.get(i).spread * dp(6f);
                if (d <= r && d < bestD) {
                    best = i;
                    bestD = d;
                }
            }
            return best;
        }

        private int hitCubeFace(float x, float y) {
            for (int f = 0; f < 6; f++) {
                if (!cubeVis[f]) continue;
                float[] xs = cubePX[f], ys = cubePY[f];
                boolean pos = false, neg = false;
                for (int i = 0; i < 4; i++) {
                    int j = (i + 1) & 3;
                    float cross = (xs[j] - xs[i]) * (y - ys[i]) - (ys[j] - ys[i]) * (x - xs[i]);
                    if (cross > 0f) pos = true;
                    else if (cross < 0f) neg = true;
                }
                if (!(pos && neg)) return f;
            }
            return -1;
        }

        private boolean rayToPlane(float px, float py, float planeY, float[] out) {
            if (focal <= 0f || getWidth() <= 0 || getHeight() <= 0) return false;
            float ndcX = (px - getWidth() * 0.5f) / focal;
            float ndcY = -(py - getHeight() * 0.5f) / focal;
            float dx = fx + rx * ndcX + ux * ndcY;
            float dy = fy + ry * ndcX + uy * ndcY;
            float dz = fz + rz * ndcX + uz * ndcY;
            if (Math.abs(dy) < 1e-4f) return false;
            float t = (planeY - eyeY) / dy;
            if (t <= 0.05f) return false;
            out[0] = eyeX + dx * t;
            out[1] = eyeY + dy * t;
            out[2] = eyeZ + dz * t;
            return true;
        }
    }

    // ============================================================ 通用 UI 小工具

    private static int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((clampInt(alpha, 0, 255)) << 24);
    }

    private static int clampInt(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }


    private static String formatGain(float db) {
        if (Math.abs(db) < 0.05f) return "0 dB";
        return String.format(Locale.US, "%+.1f dB", db);
    }

    private static int progressOf(float value, float min, float max) {
        float f = clamp((value - min) / (max - min), 0f, 1f);
        return Math.round(f * 1000f);
    }

    private static String shortText(String s, int max) {
        if (s == null) return "";
        s = s.trim();
        if (s.length() <= max) return s;
        return s.substring(0, Math.max(0, max - 1)) + "…";
    }

    private static String joinRoles(String[] roles) {
        StringBuilder sb = new StringBuilder();
        if (roles == null) return sb.toString();
        for (int i = 0; i < roles.length; i++) {
            if (i > 0) sb.append(' ');
            sb.append(roles[i]);
        }
        return sb.toString();
    }

    private static String f2(float v) {
        if (Float.isNaN(v) || Float.isInfinite(v)) return "0";
        return String.format(Locale.US, "%.2f", v);
    }

    private static String f3(float v) {
        if (Float.isNaN(v) || Float.isInfinite(v)) return "0";
        return String.format(Locale.US, "%.3f", v);
    }

    private static float clamp(float v, float lo, float hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    private static Button smallButton(Activity a, String text, boolean active, boolean danger) {
        Button b = new Button(a);
        b.setText(text);
        b.setTextSize(11);
        b.setAllCaps(false);
        b.setMinWidth(0);
        b.setMinHeight(0);
        b.setPadding(0, 0, 0, 0);
        b.setGravity(Gravity.CENTER);
        b.setElevation(0);
        b.setStateListAnimator(null);
        styleButton(b, active, danger);
        return b;
    }

    private static void styleButton(Button b, boolean active, boolean danger) {
        GradientDrawable bg = new GradientDrawable();
        if (danger && active) {
            bg.setColor(Color.parseColor("#55E05A5A"));
            bg.setStroke(dp(b.getContext(), 1), Color.parseColor("#B3FF8A80"));
            b.setTextColor(Color.parseColor("#FFD9D9"));
        } else if (active) {
            bg.setColor(Color.parseColor("#334FC3F7"));
            bg.setStroke(dp(b.getContext(), 1), Color.parseColor("#B34FC3F7"));
            b.setTextColor(Color.parseColor("#B3E5FC"));
        } else {
            bg.setColor(Color.parseColor("#22FFFFFF"));
            bg.setStroke(dp(b.getContext(), 1), Color.parseColor("#26FFFFFF"));
            b.setTextColor(Color.parseColor("#D9F4FF"));
        }
        bg.setCornerRadius(dp(b.getContext(), 15));
        b.setBackground(bg);
        b.setBackgroundTintList(null);
    }

    private static void toast(Object state, String msg) {
        if (state != null) {
            try {
                Method m = state.getClass().getMethod("showToast", String.class);
                m.invoke(state, msg);
                return;
            } catch (Throwable ignored) { }
        }
        try {
            Context c = activity != null ? activity : AppCtxProvider.app();
            if (c != null) Toast.makeText(c, msg, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) { }
    }

    private static int dp(Context c, int v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static float dpg(Context c, float v) {
        return v * c.getResources().getDisplayMetrics().density;
    }
}