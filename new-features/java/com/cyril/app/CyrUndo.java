package com.cyril.app;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;

import com.multitrack.app.audio.AudioBufferStore;
import com.multitrack.app.audio.PcmBuffer;
import com.multitrack.app.model.Clip;
import com.multitrack.app.model.Project;
import com.multitrack.app.model.Track;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * 专业多轨编辑器的撤销 / 重做（快照式历史）。
 * - 结构编辑（添加/删除/剪贴/粘贴/分割/拖动/换轨/排序/加轨等）直接钩在 Project / Track 的写入入口；
 * - 片段效果（增益/淡入淡出/归一化/反转/降噪等）同时备份音频缓冲，撤销时恢复 PCM；
 * - 历史快照持有 AudioBufferStore 引用，删除片段后原始 PCM 仍可恢复。
 */
public final class CyrUndo {
    private static final String TAG = "cyr_undo_bar";
    private static final Object LOCK = new Object();
    private static final int MAX_STEPS = 30;
    private static final long COALESCE_MS = 320L;
    private static final int MAX_AUDIO_STATES = 5;
    private static final long MAX_AUDIO_BYTES = 96L * 1024L * 1024L;

    private static final ArrayDeque<State> past = new ArrayDeque<>();
    private static final ArrayDeque<State> future = new ArrayDeque<>();
    private static final ArrayList<State> audioStates = new ArrayList<>();
    private static long lastChangeAt = 0L;
    private static boolean restoring = false;

    private static volatile Object editorState;
    private static Activity activity;
    private static LinearLayout bar;
    private static Button undoBtn;
    private static Button redoBtn;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private CyrUndo() {
    }

    // ------------------------------------------------------------------ UI

    /** 由 EditorScreen 注入：进入专业多轨编辑界面时挂上撤销 / 重做按钮。 */
    public static void attach(Activity a, Object state) {
        if (a == null) return;
        editorState = state;
        // Compose 每次重组都会走到这里：已挂载时只更新状态引用，O(1) 返回，
        // 不再每帧 refreshUi()/setAlpha/setEnabled 触发视图重绘。
        if (bar != null && bar.getParent() != null && activity == a) return;
        try {
            if (bar != null) detach();
            editorState = state;
            if (a.getWindow().getDecorView().findViewWithTag(TAG) != null) {
                // 极少数 Activity 重建情况下清理旧按钮
                View old = a.getWindow().getDecorView().findViewWithTag(TAG);
                if (old.getParent() instanceof ViewGroup) ((ViewGroup) old.getParent()).removeView(old);
            }
            activity = a;
            LinearLayout row = new LinearLayout(a);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setTag(TAG);

            Button ub = makeButton(a, "回退");
            Button rb = makeButton(a, "前进");
            // 4.0.52：回退 / 前进移入顶部菜单导航栏一行（与「能量频谱」同高），不再悬浮在概览/时间线上方
            LinearLayout.LayoutParams lp1 = new LinearLayout.LayoutParams(dp(a, 46), dp(a, 27));
            lp1.rightMargin = dp(a, 4);
            row.addView(ub, lp1);
            row.addView(rb, new LinearLayout.LayoutParams(dp(a, 46), dp(a, 27)));

            final FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.gravity = Gravity.TOP | Gravity.END;
            lp.topMargin = statusBarTop(a) + dp(a, 4);
            // 右侧依次为：齿轮(≈12dp) + 能量频谱按钮(≈58dp) + 8dp 间距
            lp.rightMargin = dp(a, 118);
            a.addContentView(row, lp);
            try {
                View dv = a.getWindow().getDecorView();
                Runnable fix = new Runnable() {
                    @Override public void run() {
                        try {
                            int want = statusBarTop(a) + dp(a, 4);
                            if (lp.topMargin != want) {
                                lp.topMargin = want;
                                row.setLayoutParams(lp);
                            }
                        } catch (Throwable ignored) { }
                    }
                };
                dv.postDelayed(fix, 250L);
                dv.postDelayed(fix, 900L);
            } catch (Throwable ignored) { }

            bar = row;
            undoBtn = ub;
            redoBtn = rb;
            ub.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    if (isFxBusy()) {
                        toast("正在处理效果，请稍候");
                        return;
                    }
                    boolean ok = undo();
                    toast(ok ? "已回退" : "没有可回退的操作");
                    refreshUi();
                }
            });
            rb.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    if (isFxBusy()) {
                        toast("正在处理效果，请稍候");
                        return;
                    }
                    boolean ok = redo();
                    toast(ok ? "已前进" : "没有可前进的操作");
                    refreshUi();
                }
            });
            refreshUi();
        } catch (Throwable ignored) {
        }
    }

    /** EditorScreen 销毁时调用：只移除悬浮按钮，历史在本次会话内保留。 */
    public static void detach() {
        try {
            if (bar != null && bar.getParent() instanceof ViewGroup) {
                ((ViewGroup) bar.getParent()).removeView(bar);
            }
        } catch (Throwable ignored) {
        }
        bar = null;
        undoBtn = null;
        redoBtn = null;
        activity = null;
        editorState = null;
    }

    private static Button makeButton(Activity a, String text) {
        final Button b = new Button(a);
        b.setText(text);
        b.setTextSize(10.5f);
        b.setTextColor(Color.parseColor("#D9F4FF"));
        b.setAllCaps(false);
        b.setMinWidth(0);
        b.setMinHeight(0);
        b.setPadding(0, 0, 0, 0);
        b.setGravity(Gravity.CENTER);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(Color.parseColor("#33131B28"));
        bg.setCornerRadius(dp(a, 14));
        bg.setStroke(dp(a, 1), Color.parseColor("#3DFFFFFF"));
        b.setBackground(bg);
        b.setBackgroundTintList(null);
        b.setElevation(0);
        b.setStateListAnimator(null);
        return b;
    }

    /** 状态栏高度（WindowInsets → 系统资源 → 28dp 兜底），用来把按钮放进状态栏下方的顶部导航栏。 */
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

    private static int dp(Activity a, int v) {
        return (int) (v * a.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static void toast(String msg) {
        Object st = editorState;
        if (st != null) {
            try {
                Method m = st.getClass().getMethod("showToast", String.class);
                m.invoke(st, msg);
                return;
            } catch (Throwable ignored) {
            }
        }
        try {
            if (activity != null) {
                android.widget.Toast.makeText(activity, msg, android.widget.Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable ignored) {
        }
    }

    private static boolean isFxBusy() {
        Object st = editorState;
        if (st == null) return false;
        try {
            Object v = st.getClass().getMethod("getFxBusy").invoke(st);
            return v instanceof Boolean && ((Boolean) v).booleanValue();
        } catch (Throwable ignored) {
            return false;
        }
    }

    // ------------------------------------------------------------ 外部钩子

    /** Project / Track 的写方法入口：无效果时自动合并同一批连续写入。 */
    public static void beforeChange() {
        if (restoring) return;
        try {
            synchronized (LOCK) {
                if (restoring) return;
                long now = SystemClock.uptimeMillis();
                if (lastChangeAt != 0L && now >= lastChangeAt && now - lastChangeAt < COALESCE_MS) {
                    lastChangeAt = now;
                    return;
                }
                State cur = capture();
                if (cur == null) return;
                lastChangeAt = now;
                if (!past.isEmpty()) {
                    State top = past.peekLast();
                    if (top != null && top.audio == null && top.sameModel(cur)) {
                        releaseStateLocked(cur);
                        refreshUi();
                        return;
                    }
                }
                clearFutureLocked();
                past.addLast(cur);
                trimPastLocked();
                refreshUi();
            }
        } catch (Throwable ignored) {
        }
    }

    /** EditorState.applyEffect / applyFx 入口：片段效果（含音频修改）先压快照。 */
    public static void beforeEffect(Object state, String kind) {
        if (restoring || state == null || kind == null) return;
        try {
            synchronized (LOCK) {
                editorState = state;
                if ("eq".equals(kind)) return;
                Object clipObj = invokeNoArg(state, "findSelectedClip");
                if (!(clipObj instanceof Clip)) return;
                Clip clip = (Clip) clipObj;
                String bid = clip.getBufferId();
                PcmBuffer buf = bid == null ? null : AudioBufferStore.INSTANCE.get(bid);
                if (buf == null) return;
                boolean clipOnly = "gainup".equals(kind) || "gaindown".equals(kind)
                        || "fadein".equals(kind) || "fadeout".equals(kind)
                        || "silenceDetect".equals(kind);
                State cur = capture();
                if (cur == null) return;
                if (!clipOnly) {
                    try {
                        float[] l = buf.getLeft();
                        float[] r = buf.getRight();
                        if (l != null && r != null) {
                            long bytes = ((long) l.length + (long) r.length) * 4L;
                            if (bytes <= MAX_AUDIO_BYTES) {
                                AudioSnap as = new AudioSnap();
                                as.left = l.clone();
                                as.right = r.clone();
                                as.frames = buf.getFrames();
                                as.bytes = bytes;
                                if (cur.audio == null) cur.audio = new LinkedHashMap<>();
                                cur.audio.put(bid, as);
                                cur.audioBytes = bytes;
                            }
                        }
                    } catch (Throwable ignored) {
                        // 内存不足时仍保留结构撤销
                    }
                }
                clearFutureLocked();
                past.addLast(cur);
                if (cur.audio != null) registerAudioLocked(cur);
                trimPastLocked();
                lastChangeAt = 0L;
                refreshUi();
            }
        } catch (Throwable ignored) {
        }
    }

    // ---------------------------------------------------------- Undo / Redo

    public static boolean undo() {
        synchronized (LOCK) {
            if (restoring) return false;
            try {
                while (!past.isEmpty()) {
                    State target = past.removeLast();
                    State cur = capture();
                    if (cur != null && target != null && target.audio == null && target.sameModel(cur)) {
                        releaseStateLocked(cur);
                        releaseStateLocked(target);
                        continue;
                    }
                    if (cur != null) {
                        if (target != null && target.audio != null) {
                            attachLiveAudioLocked(cur, target.audio.keySet());
                        }
                        future.addLast(cur);
                    }
                    boolean ok = restoreFromLocked(target);
                    if (ok) {
                        lastChangeAt = 0L;
                        refreshUi();
                        return true;
                    }
                }
            } catch (Throwable ignored) {
            }
            refreshUi();
            return false;
        }
    }

    public static boolean redo() {
        synchronized (LOCK) {
            if (restoring) return false;
            try {
                while (!future.isEmpty()) {
                    State target = future.removeLast();
                    State cur = capture();
                    if (cur != null && target != null && target.audio == null && target.sameModel(cur)) {
                        releaseStateLocked(cur);
                        releaseStateLocked(target);
                        continue;
                    }
                    if (cur != null) {
                        if (target != null && target.audio != null) {
                            attachLiveAudioLocked(cur, target.audio.keySet());
                        }
                        past.addLast(cur);
                        trimPastLocked();
                    }
                    boolean ok = restoreFromLocked(target);
                    if (ok) {
                        lastChangeAt = 0L;
                        refreshUi();
                        return true;
                    }
                }
            } catch (Throwable ignored) {
            }
            refreshUi();
            return false;
        }
    }

    public static boolean canUndo() {
        synchronized (LOCK) {
            return !past.isEmpty();
        }
    }

    public static boolean canRedo() {
        synchronized (LOCK) {
            return !future.isEmpty();
        }
    }

    // ------------------------------------------------------------- 快照模型

    private static State capture() {
        try {
            State s = new State();
            s.selectedClipId = currentSelectedClipId();
            try {
                s.channelEdits = CyrFfmpeg.snapshotChannelEdits();
            } catch (Throwable ignored) {
            }
            List<Track> tracks = (List<Track>) (Object) Project.INSTANCE.getTracks();
            if (tracks != null) {
                for (Track t : tracks) {
                    if (t == null) continue;
                    TrackSnap ts = new TrackSnap();
                    ts.id = t.getId();
                    ts.name = t.getName();
                    ts.color = t.getColor();
                    ts.volume = t.getVolume();
                    ts.pan = t.getPan();
                    ts.mute = t.getMute();
                    ts.solo = t.getSolo();
                    ts.armed = t.getArmed();
                    List<Clip> clips = (List<Clip>) (Object) t.getClips();
                    if (clips != null) {
                        for (Clip c : clips) {
                            if (c == null) continue;
                            ClipSnap cs = new ClipSnap();
                            cs.id = c.getId();
                            cs.bufferId = c.getBufferId();
                            cs.name = c.getName();
                            cs.color = c.getColor();
                            cs.length = c.getLength();
                            cs.timelineStart = c.getTimelineStart();
                            cs.fadeIn = c.getFadeIn();
                            cs.fadeOut = c.getFadeOut();
                            cs.gain = c.getGain();
                            cs.pan = c.getPan();
                            cs.peaks = c.getPeaks();
                            cs.peaksR = c.getPeaksR();
                            ts.clips.add(cs);
                            if (cs.bufferId != null) s.bufferIds.add(cs.bufferId);
                        }
                    }
                    s.tracks.add(ts);
                }
            }
            for (String id : s.bufferIds) {
                try {
                    AudioBufferStore.INSTANCE.retain(id);
                } catch (Throwable ignored) {
                }
            }
            return s;
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean restoreFromLocked(State s) {
        if (s == null) return false;
        boolean ok = false;
        try {
            restoring = true;
            List<Track> live = (List<Track>) (Object) Project.INSTANCE.getTracks();
            if (live == null) return false;
            // 原地复用仍在工程里的 Track / Clip 对象（按 id 匹配），只改属性、顺序与增删。
            // 原因：Timeline 的 WaveClipView 手势闭包会捕获 clip / track 引用；如果撤销/前进时
            // 重建了所有对象，手势松手时调用 moveClip(旧clip) 找不到当前工程里的 clip，拖动就会弹回原位。
            Map<String, Track> liveTracks = new LinkedHashMap<>();
            Map<String, Clip> liveClips = new LinkedHashMap<>();
            for (Track t : live) {
                if (t == null) continue;
                try { if (t.getId() != null) liveTracks.put(t.getId(), t); } catch (Throwable ignored) {}
                List<Clip> cs = (List<Clip>) (Object) t.getClips();
                if (cs != null) {
                    for (Clip c : cs) {
                        if (c == null) continue;
                        try { if (c.getId() != null) liveClips.put(c.getId(), c); } catch (Throwable ignored) {}
                        if (c.getBufferId() == null) continue;
                        try {
                            AudioBufferStore.INSTANCE.release(c.getBufferId());
                        } catch (Throwable ignored) {
                        }
                    }
                }
            }
            List<Track> built = new ArrayList<>();
            for (int ti = 0; ti < s.tracks.size(); ti++) {
                TrackSnap ts = s.tracks.get(ti);
                Track t = liveTracks.remove(ts.id);
                if (t == null) {
                    t = new Track(ti);
                    setFinalField(t, Track.class, "id", ts.id);
                }
                try { t.setName(ts.name == null ? ("音轨 " + (ti + 1)) : ts.name); } catch (Throwable ignored) {}
                try { if (ts.color != null) t.setColor(ts.color); } catch (Throwable ignored) {}
                try { t.setVolume(ts.volume); } catch (Throwable ignored) {}
                try { t.setPan(ts.pan); } catch (Throwable ignored) {}
                try { t.setMute(ts.mute); } catch (Throwable ignored) {}
                try { t.setSolo(ts.solo); } catch (Throwable ignored) {}
                try { t.setArmed(ts.armed); } catch (Throwable ignored) {}
                List<Clip> tclips = (List<Clip>) (Object) t.getClips();
                List<Clip> desired = new ArrayList<>();
                for (ClipSnap cs : ts.clips) {
                    Clip c = liveClips.remove(cs.id);
                    if (c == null) {
                        c = new Clip();
                        setFinalField(c, Clip.class, "id", cs.id);
                    }
                    try { c.setBufferId(cs.bufferId == null ? "" : cs.bufferId); } catch (Throwable ignored) {}
                    try { c.setName(cs.name == null ? "音频" : cs.name); } catch (Throwable ignored) {}
                    try { c.setColor(cs.color == null ? "#3d7bff" : cs.color); } catch (Throwable ignored) {}
                    try { c.setLength(cs.length); } catch (Throwable ignored) {}
                    try { c.setTimelineStart(cs.timelineStart); } catch (Throwable ignored) {}
                    try { c.setFadeIn(cs.fadeIn); } catch (Throwable ignored) {}
                    try { c.setFadeOut(cs.fadeOut); } catch (Throwable ignored) {}
                    try { c.setGain(cs.gain); } catch (Throwable ignored) {}
                    try { c.setPan(cs.pan); } catch (Throwable ignored) {}
                    try { c.setPeaks(cs.peaks == null ? new float[0] : cs.peaks); } catch (Throwable ignored) {}
                    try { c.setPeaksR(cs.peaksR == null ? new float[0] : cs.peaksR); } catch (Throwable ignored) {}
                    desired.add(c);
                    if (cs.bufferId != null) {
                        try {
                            AudioBufferStore.INSTANCE.retain(cs.bufferId);
                        } catch (Throwable ignored) {
                        }
                    }
                }
                if (tclips != null) {
                    tclips.clear();
                    tclips.addAll(desired);
                }
                built.add(t);
            }
            live.clear();
            live.addAll(built);
            // 恢复效果处理前的 PCM（数组再拷贝一份，避免后续效果直接改坏历史快照）
            if (s.audio != null) {
                for (Map.Entry<String, AudioSnap> e : s.audio.entrySet()) {
                    try {
                        PcmBuffer b = AudioBufferStore.INSTANCE.get(e.getKey());
                        AudioSnap a = e.getValue();
                        if (b != null && a != null && a.left != null && a.right != null) {
                            b.setLeft(a.left.clone());
                            b.setRight(a.right.clone());
                            b.setFrames(a.frames);
                        }
                    } catch (Throwable ignored) {
                    }
                }
            }
            try {
                CyrFfmpeg.restoreChannelEdits(s.channelEdits);
            } catch (Throwable ignored) {
            }
            try {
                Project.INSTANCE.notifyChanged();
            } catch (Throwable ignored) {
            }
            restoreEditorSelection(s.selectedClipId);
            ok = true;
        } catch (Throwable ignored) {
            ok = false;
        } finally {
            restoring = false;
            releaseStateLocked(s);
        }
        return ok;
    }

    /** 撤销/前进后，UI 手势闭包可能还拿着旧的 Clip 对象；按 id 解析为工程里当前的 Clip。 */
    public static Clip resolveClip(Clip c) {
        if (c == null) return null;
        try {
            String id = c.getId();
            List<Track> tracks = (List<Track>) (Object) Project.INSTANCE.getTracks();
            if (tracks != null) {
                for (Track t : tracks) {
                    if (t == null) continue;
                    List<Clip> cs = (List<Clip>) (Object) t.getClips();
                    if (cs == null) continue;
                    for (Clip x : cs) {
                        if (x == c) return c;
                        if (x != null && id != null && id.equals(x.getId())) return x;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return c;
    }

    /** 撤销/前进后解析工程中当前的 Track（避免跨轨拖动拿到旧 Track 对象）。 */
    public static Track resolveTrack(Track t) {
        if (t == null) return null;
        try {
            String id = t.getId();
            List<Track> tracks = (List<Track>) (Object) Project.INSTANCE.getTracks();
            if (tracks != null) {
                for (Track x : tracks) {
                    if (x == t) return t;
                    if (x != null && id != null && id.equals(x.getId())) return x;
                }
            }
        } catch (Throwable ignored) {
        }
        return t;
    }

    private static void setFinalField(Object obj, Class<?> cls, String name, Object val) {
        if (obj == null || val == null) return;
        try {
            Field f = cls.getDeclaredField(name);
            f.setAccessible(true);
            f.set(obj, val);
        } catch (Throwable ignored) {
        }
    }

    private static void attachLiveAudioLocked(State dst, java.util.Set<String> ids) {
        if (dst == null || ids == null || ids.isEmpty()) return;
        long total = 0L;
        for (String id : ids) {
            try {
                PcmBuffer buf = AudioBufferStore.INSTANCE.get(id);
                if (buf == null) continue;
                float[] l = buf.getLeft();
                float[] r = buf.getRight();
                if (l == null || r == null) continue;
                long bytes = ((long) l.length + (long) r.length) * 4L;
                if (bytes > MAX_AUDIO_BYTES) continue;
                AudioSnap as = new AudioSnap();
                as.left = l.clone();
                as.right = r.clone();
                as.frames = buf.getFrames();
                as.bytes = bytes;
                if (dst.audio == null) dst.audio = new LinkedHashMap<>();
                dst.audio.put(id, as);
                total += bytes;
            } catch (Throwable ignored) {
            }
        }
        if (dst.audio != null) {
            dst.audioBytes = total;
            registerAudioLocked(dst);
        }
    }

    private static void releaseStateLocked(State s) {
        if (s == null) return;
        try {
            for (String id : s.bufferIds) {
                try {
                    AudioBufferStore.INSTANCE.release(id);
                } catch (Throwable ignored) {
                }
            }
            s.bufferIds.clear();
            clearAudioLocked(s);
            s.tracks.clear();
        } catch (Throwable ignored) {
        }
    }

    private static void clearFutureLocked() {
        while (!future.isEmpty()) {
            releaseStateLocked(future.removeLast());
        }
    }

    private static void trimPastLocked() {
        while (past.size() > MAX_STEPS) {
            releaseStateLocked(past.removeFirst());
        }
    }

    private static void registerAudioLocked(State s) {
        if (s == null || s.audio == null) return;
        audioStates.add(s);
        trimAudioLocked();
    }

    private static void trimAudioLocked() {
        while (audioStates.size() > 1) {
            long total = 0L;
            for (State x : audioStates) total += x.audioBytes;
            if (audioStates.size() <= MAX_AUDIO_STATES && total <= MAX_AUDIO_BYTES) break;
            State oldest = audioStates.remove(0);
            if (oldest != null && oldest.audio != null) {
                oldest.audio = null;
                oldest.audioBytes = 0L;
            }
        }
    }

    private static void clearAudioLocked(State s) {
        if (s == null || s.audioBytes == 0L && s.audio == null) return;
        s.audio = null;
        s.audioBytes = 0L;
        for (int i = audioStates.size() - 1; i >= 0; i--) {
            if (audioStates.get(i) == s) audioStates.remove(i);
        }
    }

    // ------------------------------------------------------ EditorState 桥接

    private static String currentSelectedClipId() {
        Object st = editorState;
        if (st == null) return null;
        try {
            Object v = invokeNoArg(st, "getSelectedClipId");
            return v instanceof String ? (String) v : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static Object invokeNoArg(Object target, String name) {
        if (target == null) return null;
        try {
            Method m = target.getClass().getMethod(name);
            return m.invoke(target);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void restoreEditorSelection(String selectedClipId) {
        Object st = editorState;
        if (st == null) return;
        try {
            boolean exists = false;
            if (selectedClipId != null) {
                List<Track> tracks = (List<Track>) (Object) Project.INSTANCE.getTracks();
                if (tracks != null) {
                    search:
                    for (Track t : tracks) {
                        List<Clip> cs = (List<Clip>) (Object) t.getClips();
                        if (cs == null) continue;
                        for (Clip c : cs) {
                            if (c != null && selectedClipId.equals(c.getId())) {
                                exists = true;
                                break search;
                            }
                        }
                    }
                }
            }
            try {
                Method m = st.getClass().getMethod("setSelectedClipId", String.class);
                m.invoke(st, exists ? selectedClipId : "");
            } catch (Throwable ignored) {
            }
            try {
                Method m = st.getClass().getMethod("setDraggingClipId", String.class);
                m.invoke(st, "");
            } catch (Throwable ignored) {
            }
            try {
                Method m = st.getClass().getMethod("setDragActive", boolean.class);
                m.invoke(st, Boolean.FALSE);
            } catch (Throwable ignored) {
            }
        } catch (Throwable ignored) {
        }
    }

    private static void refreshUi() {
        try {
            if (Looper.myLooper() == Looper.getMainLooper()) {
                applyButtonState(canUndo(), canRedo());
            } else {
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        applyButtonState(canUndo(), canRedo());
                    }
                });
            }
        } catch (Throwable ignored) {
        }
    }

    private static void applyButtonState(boolean canU, boolean canR) {
        Button ub = undoBtn;
        Button rb = redoBtn;
        if (ub != null) {
            ub.setEnabled(canU);
            ub.setAlpha(canU ? 1.0f : 0.35f);
        }
        if (rb != null) {
            rb.setEnabled(canR);
            rb.setAlpha(canR ? 1.0f : 0.35f);
        }
    }

    // --------------------------------------------------------------- 数据类

    private static final class State {
        final ArrayList<TrackSnap> tracks = new ArrayList<>();
        final HashSet<String> bufferIds = new HashSet<>();
        Map<String, AudioSnap> audio;
        long audioBytes = 0L;
        String selectedClipId;
        Map<String, float[]> channelEdits;

        boolean sameModel(State o) {
            if (o == null) return false;
            if (tracks.size() != o.tracks.size()) return false;
            for (int i = 0; i < tracks.size(); i++) {
                if (!tracks.get(i).same(o.tracks.get(i))) return false;
            }
            return sameEdits(channelEdits, o.channelEdits);
        }

        private static boolean sameEdits(Map<String, float[]> a, Map<String, float[]> b) {
            int na = a == null ? 0 : a.size();
            int nb = b == null ? 0 : b.size();
            if (na != nb) return false;
            if (na == 0) return true;
            if (a == null || b == null) return false;
            for (Map.Entry<String, float[]> e : a.entrySet()) {
                float[] bv = b.get(e.getKey());
                if (bv == null || !java.util.Arrays.equals(e.getValue(), bv)) return false;
            }
            return true;
        }
    }

    private static final class TrackSnap {
        String id;
        String name;
        String color;
        float volume;
        float pan;
        boolean mute;
        boolean solo;
        boolean armed;
        final ArrayList<ClipSnap> clips = new ArrayList<>();

        boolean same(TrackSnap o) {
            if (o == null) return false;
            if (!eq(id, o.id) || !eq(name, o.name) || !eq(color, o.color)) return false;
            if (Float.compare(volume, o.volume) != 0 || Float.compare(pan, o.pan) != 0) return false;
            if (mute != o.mute || solo != o.solo || armed != o.armed) return false;
            if (clips.size() != o.clips.size()) return false;
            for (int i = 0; i < clips.size(); i++) {
                if (!clips.get(i).same(o.clips.get(i))) return false;
            }
            return true;
        }
    }

    private static final class ClipSnap {
        String id;
        String bufferId;
        String name;
        String color;
        int length;
        int timelineStart;
        int fadeIn;
        int fadeOut;
        float gain;
        float pan;
        float[] peaks;
        float[] peaksR;

        boolean same(ClipSnap o) {
            if (o == null) return false;
            if (!eq(id, o.id) || !eq(bufferId, o.bufferId) || !eq(name, o.name) || !eq(color, o.color)) return false;
            if (length != o.length || timelineStart != o.timelineStart || fadeIn != o.fadeIn || fadeOut != o.fadeOut) return false;
            return Float.compare(gain, o.gain) == 0 && Float.compare(pan, o.pan) == 0;
        }
    }

    private static final class AudioSnap {
        float[] left;
        float[] right;
        int frames;
        long bytes;
    }

    private static boolean eq(Object a, Object b) {
        return a == null ? b == null : a.equals(b);
    }
}
