package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * 4.2.0：从多轨编辑 / CYR 神经档返回播放页时的播放状态保护。
 * 4.2.4：修复“退出后台再打开清掉歌曲与进度”：
 *  1) 播放进度同时写入 SharedPreferences 快照（commit 同步落盘），不依赖可能在进程被杀时丢失的异步协程写库；
 *  2) persistTick 只在播放器已经 ready、控制器已连接且有当前媒体项时才写，避免冷启动连接瞬间把 0 写进数据库；
 *  3) 恢复前用快照修复 queues/queue_items（歌曲被重扫换 id 或队列被清理时也能恢复），并在扫描删歌时保护队列/快照里的歌曲；
 *  4) MediaController 断开（暂停态划掉任务后服务 stopSelf）时 connect() 重新建连，isQueueLoaded 也要求已连接。
 */
public final class CyrPlaybackGuard {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    // 4.4.0：延长到 6.5 秒并全程保持保护，避免返回瞬间 isPlaying=true 就提前收队、随后被延迟恢复协程暂停后无人抢播
    private static final long[] CHECK_DELAYS_MS = {120L, 300L, 550L, 900L, 1400L, 2200L, 3200L, 4500L, 6500L};
    private static final String PREFS = "cyr_playback_snapshot";
    private static final String KEY_META = "meta";
    private static final String KEY_ITEMS = "items";
    private static final String DB_NAME = "cyril_player.db";

    private static volatile boolean returnRequested = false;
    private static volatile boolean wasPlaying = false;
    private static volatile int token = 0;
    private static volatile long returnGraceUntilMs = 0L;
    private static volatile Field fController;
    private static volatile Field fSongs;
    private static volatile Field fState;
    private static volatile Field fActiveQueueId;
    private static volatile long lastPersistTickMs = 0L;
    private static volatile String lastItemsKey = null;
    private static volatile String lastItemsJson = null;
    private static volatile long lastQNameId = -1L;
    private static volatile String lastQName = null;
    private static volatile String lastQType = null;
    // 4.2.9：冷启动恢复进度强制校验（数据库游标被写 0 / 恢复路径竞态时，就绪后按快照补 seek）
    private static volatile boolean pendingRestoreArmed = false;
    private static volatile long pendingRestoreSongId = 0L;
    private static volatile long pendingRestorePos = 0L;
    private static volatile long pendingRestoreDeadlineMs = 0L;
    private static volatile long lastRestoreSeekMs = 0L;
    // 4.3.1：冷启动强制恢复看门狗。不依赖 publish/ticker 是否启动：onResume 后主动轮询，
    // 把被写回 0 的进度 seek 回快照位置；若连当前歌曲都不是快照歌曲，就按快照重新 activate 队列。
    private static volatile boolean restoreWatchStarted = false;
    private static volatile boolean restoreWatchActive = false;
    private static volatile long restoreWatchStartMs = 0L;
    private static volatile boolean restoreWatchKicked = false;
    private static volatile long watchTargetQid = 0L;
    private static volatile long watchTargetSongId = 0L;
    private static volatile long watchTargetPos = 0L;
    private static volatile int watchTargetIdx = -1;
    private static volatile String watchTargetPath = null;
    private static volatile long watchLastSeekAtMs = 0L;
    private static volatile long lastUserTouchAtMs = 0L;
    private static volatile boolean selfActivating = false;
    private static final long RESTORE_WATCH_MAX_MS = 20000L;
    private static final Runnable RESTORE_WATCH = new Runnable() {
        @Override public void run() {
            if (!restoreWatchActive) return;
            boolean again = restoreWatchTick();
            if (again && restoreWatchActive) MAIN.postDelayed(this, 260L);
        }
    };

    private CyrPlaybackGuard() { }

    /** 进入多轨编辑页前记下当前是否在播放（不立即启动检查，返回时再判定）。 */
    public static void rememberPlayingState() {
        try {
            if (livePlaying()) wasPlaying = true;
        } catch (Throwable ignored) { }
    }

    /** 进入“返回播放页”流程：DawSwitch.applyRouteState(false)、DawSwitch.openPlayer、多轨返回键调用。 */
    public static void markReturnToPlayer() {
        int t;
        boolean playingNow = false;
        try { playingNow = livePlaying(); } catch (Throwable ignored) { }
        synchronized (CyrPlaybackGuard.class) {
            token++;
            t = token;
            returnRequested = true;
            if (playingNow) wasPlaying = true;
            // 4.4.0：只有确实在播放时才设置返回宽限期，避免冷启动后未播放就进编辑器、快速返回时误跳过冷启动恢复
            if (wasPlaying) returnGraceUntilMs = SystemClock.uptimeMillis() + 15000L;
        }
        if (wasPlaying) arm(t);
    }

    /** 打开 CYR Studio 前调用：记录播放状态并标记“离开主界面”，兼容系统返回键直接回到主界面的路径。 */
    public static void onOpenCyr() {
        try {
            if (livePlaying()) {
                synchronized (CyrPlaybackGuard.class) {
                    wasPlaying = true;
                    returnRequested = true;
                    returnGraceUntilMs = SystemClock.uptimeMillis() + 15000L;
                }
            }
        } catch (Throwable ignored) { }
    }

    /**
     * 4.4.0：返回播放页后的短时间内，禁止任何“恢复上次队列(activate autoPlay=false)”流程把正在播放/刚被暂停的歌重新装载并暂停。
     * 之前即便界面保护检查挡住了，PlayerApp 重组、扫描结束或 refreshLibrary 触发的 restoreLastIfAny / restoreLastPlayback
     * 仍可能延迟执行 activate(autoPlay=false)，导致歌曲在返回后又被暂停。
     */
    public static boolean shouldSkipRestore() {
        try {
            if (returnRequested) return true;
            if (SystemClock.uptimeMillis() < returnGraceUntilMs) return true;
            Object c = controller();
            if (isConnected(c)) {
                Class<?> cls = c.getClass();
                boolean ip = Boolean.TRUE.equals(cls.getMethod("isPlaying").invoke(c));
                boolean pwr = Boolean.TRUE.equals(cls.getMethod("getPlayWhenReady").invoke(c));
                if (ip || pwr) return true;
            }
            if (isQueueLoaded()) return true;
        } catch (Throwable ignored) { }
        return false;
    }

    /** MainActivity.onPause：记录离开主界面时是否正在播放，并同步落盘一份快照。 */
    public static void onMainPause() {
        try {
            if (livePlaying()) {
                wasPlaying = true;
            } else if (!returnRequested) {
                wasPlaying = false;
            }
        } catch (Throwable ignored) { }
        snapshotNow();
    }

    /** MainActivity.onResume：若本次是返回播放页，再补一次保护检查；同时启动冷启动恢复看门狗。 */
    public static void onMainResume() {
        int t;
        boolean doArm = false;
        synchronized (CyrPlaybackGuard.class) {
            if (returnRequested) {
                returnRequested = false;
                t = token;
                doArm = wasPlaying;
                if (doArm) returnGraceUntilMs = SystemClock.uptimeMillis() + 15000L;
            } else {
                t = token;
            }
        }
        if (doArm) arm(t);
        armRestoreWatch();
    }

    /** 4.3.1：用户主动操作（播放/暂停/切歌/拖动进度）立即取消冷启动恢复看门狗，避免把用户操作抢回旧进度。 */
    public static void onUserTouch() {
        lastUserTouchAtMs = SystemClock.uptimeMillis();
        if (restoreWatchActive) {
            restoreWatchActive = false;
            MAIN.removeCallbacks(RESTORE_WATCH);
        }
    }

    /** 用户主动暂停（播放页按钮 / 通知栏按钮）：取消本次自动恢复保护。 */
    public static void onUserPause() {
        synchronized (CyrPlaybackGuard.class) {
            token++;
            returnRequested = false;
            wasPlaying = false;
            returnGraceUntilMs = 0L;
        }
    }

    /** 内部暂停（定时停止 / 错误自动恢复）：同样不抢播。 */
    public static void onInternalPause() {
        synchronized (CyrPlaybackGuard.class) {
            token++;
            returnRequested = false;
            wasPlaying = false;
            returnGraceUntilMs = 0L;
        }
    }

    /**
     * 主播放器当前是否不仅控制器里有队列，而且 PlaybackManager 内存里的 songs 也已装载、控制器真正的连接着。
     * 4.2.4：暂停态划掉任务后 PlaybackService 会 stopSelf 释放播放器，但进程可能还活着，
     * 此时 controller 字段是断开对象；不判定 isConnected 会误以为队列还在而跳过恢复。
     */
    public static boolean isQueueLoaded() {
        try {
            Object pm = playbackManager();
            if (pm == null) return false;
            Field f = fSongs;
            if (f == null) {
                f = pm.getClass().getDeclaredField("songs");
                f.setAccessible(true);
                fSongs = f;
            }
            Object songs = f.get(pm);
            if (!(songs instanceof List) || ((List<?>) songs).isEmpty()) return false;
            Object c = controller();
            if (c == null) return false;
            if (!isConnected(c)) return false;
            Object n = c.getClass().getMethod("getMediaItemCount").invoke(c);
            return (n instanceof Integer) && ((Integer) n).intValue() > 0;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean isConnected(Object c) {
        if (c == null) return false;
        try {
            Object connected = c.getClass().getMethod("isConnected").invoke(c);
            return connected instanceof Boolean && ((Boolean) connected).booleanValue();
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * 4.2.3：播放器每一轮 publish（约 500ms）调用，节流到 2 秒写一次当前播放进度。
     * 4.2.4：只在播放器 ready、当前媒体项存在时写；冷启动连接瞬间 state 还是 activate 临时置的
     * position=0/ready=false，旧实现会在这里把数据库里的真实进度覆盖成 0。
     */
    public static void persistTick(Object pm) {
        try {
            if (pm == null) return;
            enforceRestore(pm);
            if (!hasValidState(pm)) return;
            long now = SystemClock.uptimeMillis();
            if (now - lastPersistTickMs < 2000L) return;
            lastPersistTickMs = now;
            invokeOnAppBackground(pm);
            saveSnapshot(pm);
        } catch (Throwable ignored) { }
    }

    /** 4.2.3：立即持久化当前进度（播放服务 onTaskRemoved、暂停事件调用）。 */
    public static void persistProgressNow() {
        try {
            Object pm = playbackManager();
            invokeOnAppBackground(pm);
            saveSnapshot(pm);
        } catch (Throwable ignored) { }
    }

    /** 4.2.4：同步落盘当前播放会话快照（onPause / onTaskRemoved 调用）。 */
    public static void snapshotNow() {
        try {
            saveSnapshot(playbackManager());
        } catch (Throwable ignored) { }
    }

    // ---------------------------------------------------------------------
    // 4.3.1 冷启动恢复看门狗（直接轮询 PlaybackManager，不依赖 publish 是否启动）
    // ---------------------------------------------------------------------

    private static volatile int restoreWatchKickCount = 0;
    private static volatile long restoreWatchLastKickAtMs = 0L;

    private static void armRestoreWatch() {
        // 4.4.0：从 CYR/多轨返回播放页的宽限期内绝不启动“恢复上次队列”看门狗，避免 activate(autoPlay=false) 把歌暂停
        try {
            if (returnRequested) return;
            if (SystemClock.uptimeMillis() < returnGraceUntilMs) return;
        } catch (Throwable ignored) { }
        // 进程内再次回到前台时：若播放队列仍在（播放器正常），无需重新看护；
        // 若进程还活着但播放服务已停止、控制器断开，也允许重新按最新快照恢复一次。
        if (restoreWatchActive) return;
        if (restoreWatchStarted && isQueueLoaded()) return;
        restoreWatchStarted = true;
        try {
            Context app = AppCtxProvider.app();
            if (app == null) return;
            SharedPreferences sp = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            String meta = sp.getString(KEY_META, null);
            String items = sp.getString(KEY_ITEMS, null);
            if (meta == null || items == null) return;
            JSONObject o = new JSONObject(meta);
            long pos = o.optLong("pos", 0L);
            long songId = o.optLong("songId", 0L);
            long qid = o.optLong("qid", 0L);
            int idx = o.optInt("idx", -1);
            long at = o.optLong("at", 0L);
            if (pos <= 1500L || songId == 0L || qid <= 0L || idx < 0) return;
            if (at > 0L && System.currentTimeMillis() - at > 30L * 24L * 3600L * 1000L) return;
            String path = null;
            JSONArray arr = new JSONArray(items);
            if (idx < arr.length()) {
                JSONObject it = arr.optJSONObject(idx);
                if (it != null) {
                    String p = it.optString("path", null);
                    if (p != null && p.length() > 0) path = p;
                }
            }
            watchTargetQid = qid;
            watchTargetSongId = songId;
            watchTargetPos = pos;
            watchTargetIdx = idx;
            watchTargetPath = path;
            restoreWatchStartMs = SystemClock.uptimeMillis();
            restoreWatchKicked = false;
            restoreWatchKickCount = 0;
            restoreWatchLastKickAtMs = 0L;
            watchLastSeekAtMs = 0L;
            restoreWatchActive = true;
            MAIN.removeCallbacks(RESTORE_WATCH);
            MAIN.postDelayed(RESTORE_WATCH, 300L);
        } catch (Throwable ignored) { }
    }

    private static boolean restoreWatchTick() {
        try {
            long now = SystemClock.uptimeMillis();
            if (!restoreWatchActive) return false;
            // 4.4.0：看护期间若用户从 CYR/多轨返回且原本在播放，立即停表，不执行 reactivate
            if (returnRequested || now < returnGraceUntilMs) {
                restoreWatchActive = false;
                return false;
            }
            if (now - restoreWatchStartMs > RESTORE_WATCH_MAX_MS) {
                restoreWatchActive = false;
                return false;
            }
            if (lastUserTouchAtMs > restoreWatchStartMs) {
                restoreWatchActive = false;
                return false;
            }
            Object pm = playbackManager();
            if (pm == null) return true;
            Object ui = null;
            try { ui = readUi(pm); } catch (Throwable ignored) { }
            boolean loaded = ui != null && boolCall(ui, "getReady") && longCall(ui, "getSongId") != 0L;
            Object c = controller();
            boolean connected = isConnected(c);
            long stateSong = (ui == null) ? 0L : longCall(ui, "getSongId");
            long dur = (ui == null) ? 0L : longCall(ui, "getDurationMs");
            long cur = 0L;
            if (connected && c != null) cur = longCall(c, "getCurrentPosition");
            else if (ui != null) cur = longCall(ui, "getPositionMs");
            long elapsed = now - restoreWatchStartMs;

            boolean sameSong = loaded && (stateSong == watchTargetSongId || matchesTargetPath(pm, stateSong));
            if (sameSong) {
                if (!connected || c == null) {
                    // 歌曲对但控制器已断开（暂停后服务被系统停掉、进程还活着）：超时后主动重新激活队列
                    if (elapsed >= 1500L && restoreWatchKickCount < 4
                            && now - restoreWatchLastKickAtMs > 2500L) {
                        restoreWatchLastKickAtMs = now;
                        restoreWatchKickCount++;
                        restoreWatchKicked = true;
                        kickRestoreFromSnapshot(pm);
                    }
                    return true;
                }
                Object item = null;
                try { item = c.getClass().getMethod("getCurrentMediaItem").invoke(c); } catch (Throwable ignored) { }
                if (item == null) return true;
                long target = watchTargetPos;
                if (dur > 2000L && target > dur - 1200L) target = Math.max(0L, dur - 2000L);
                long diff = cur - target;
                if (diff < 0L) diff = -diff;
                if (diff <= 2500L && cur > 1000L) {
                    // 位置已经正确：同步写一次数据库游标与快照，然后结束看门狗
                    restoreWatchActive = false;
                    try { invokeOnAppBackground(pm); } catch (Throwable ignored) { }
                    try { saveSnapshot(pm); } catch (Throwable ignored) { }
                    return false;
                }
                if (target > 1500L && now - watchLastSeekAtMs > 550L) {
                    watchLastSeekAtMs = now;
                    try { c.getClass().getMethod("seekTo", long.class).invoke(c, target); } catch (Throwable ignored) { }
                }
                return true;
            }

            // 不是快照歌曲：先给原恢复流程 1.8 秒；仍未恢复到快照歌曲就主动按快照重新激活队列
            if (elapsed >= 1800L && restoreWatchKickCount < 4
                    && now - restoreWatchLastKickAtMs > 2500L) {
                restoreWatchLastKickAtMs = now;
                restoreWatchKickCount++;
                restoreWatchKicked = true;
                kickRestoreFromSnapshot(pm);
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** 当前播放的歌是否就是快照里的歌（按 path 比对，重扫换 songId 也能认出来）。 */
    private static boolean matchesTargetPath(Object pm, long stateSong) {
        if (watchTargetPath == null || watchTargetPath.length() == 0) return false;
        try {
            Object songsObj = field(pm, "songs");
            if (!(songsObj instanceof List)) return false;
            List<?> songs = (List<?>) songsObj;
            for (int i = 0; i < songs.size(); i++) {
                Object s = songs.get(i);
                if (s == null) continue;
                if (longCall(s, "getId") == stateSong) {
                    String p = strCall(s, "getPath");
                    if (p != null && p.equals(watchTargetPath)) {
                        watchTargetSongId = stateSong;
                        return true;
                    }
                    return false;
                }
            }
        } catch (Throwable ignored) { }
        return false;
    }

    /**
     * 主动按快照恢复：先修复数据库队列，再把 AppContainer.playbackClaimed 置 true 防止扫描结束后二次 activate 把位置重置，
     * 然后用反射调用 PlaybackManager.activate(qid, false, 快照下标, null, Continuation)。
     * activate 用 cursor 下标定位时会把起始位置置 0，随后看门狗 ticks 会把进度 seek 回快照位置。
     */
    private static boolean kickRestoreFromSnapshot(Object pm) {
        try {
            // 4.4.0：返回播放页宽限期内禁止按快照重新 activate（该调用 autoPlay=false，会直接让正在播放的歌暂停）
            if (returnRequested || SystemClock.uptimeMillis() < returnGraceUntilMs) return false;
            repairFromSnapshot();
            if (watchTargetQid <= 0L || watchTargetIdx < 0) return false;
            Class<?> contCls = Class.forName("kotlin.coroutines.Continuation");
            Method m = pm.getClass().getMethod("activate", long.class, boolean.class,
                    Integer.class, Long.class, contCls);
            selfActivating = true;
            try {
                m.invoke(pm, watchTargetQid, Boolean.FALSE, Integer.valueOf(watchTargetIdx),
                        null, newRestoreContinuation(contCls));
            } finally {
                selfActivating = false;
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void restorePlaybackClaimed(boolean value) {
        try {
            Context app = AppCtxProvider.app();
            if (app == null) return;
            Object container = app.getClass().getMethod("getContainer").invoke(app);
            if (container == null) return;
            Field f = container.getClass().getDeclaredField("playbackClaimed");
            f.setAccessible(true);
            f.setBoolean(container, value);
        } catch (Throwable ignored) { }
    }

    /** 用 JDK 动态代理实现 kotlin.coroutines.Continuation（编译期 classpath 没有 kotlin 标准库）。 */
    private static Object newRestoreContinuation(Class<?> contCls) throws Exception {
        Object emptyCtx = null;
        try {
            Class<?> e = Class.forName("kotlin.coroutines.EmptyCoroutineContext");
            Field inst = e.getField("INSTANCE");
            emptyCtx = inst.get(null);
        } catch (Throwable ignored) { }
        final Object ctx = emptyCtx;
        return java.lang.reflect.Proxy.newProxyInstance(contCls.getClassLoader(),
                new Class<?>[]{contCls}, new java.lang.reflect.InvocationHandler() {
                    @Override public Object invoke(Object proxy, Method method, Object[] args) {
                        String n = method.getName();
                        if ("getContext".equals(n)) return ctx;
                        if ("resumeWith".equals(n)) {
                            MAIN.post(new Runnable() {
                                @Override public void run() {
                                    if (restoreWatchActive) {
                                        MAIN.removeCallbacks(RESTORE_WATCH);
                                        MAIN.post(RESTORE_WATCH);
                                    }
                                }
                            });
                            return null;
                        }
                        if ("toString".equals(n)) return "CyrPlaybackGuardContinuation";
                        if ("hashCode".equals(n)) return System.identityHashCode(proxy);
                        if ("equals".equals(n)) return (args != null && args.length > 0) && proxy == args[0];
                        return null;
                    }
                });
    }

    /** 4.2.9：冷启动恢复后，如果播放器实际位置仍停在 0（数据库被清零/恢复竞态），按快照强制 seek 回上次进度。 */
    private static void enforceRestore(Object pm) {
        if (!pendingRestoreArmed) return;
        try {
            long now = SystemClock.uptimeMillis();
            if (now > pendingRestoreDeadlineMs) {
                pendingRestoreArmed = false;
                return;
            }
            Object ui = readUi(pm);
            if (ui == null) return;
            if (!boolCall(ui, "getReady")) return;
            if (longCall(ui, "getSongId") != pendingRestoreSongId) return;
            Object c = controller();
            if (!isConnected(c)) return;
            Object item = c.getClass().getMethod("getCurrentMediaItem").invoke(c);
            if (item == null) return;
            long cur = longCall(c, "getCurrentPosition");
            long target = pendingRestorePos;
            if (target <= 1200L) {
                pendingRestoreArmed = false;
                return;
            }
            long diff = cur - target;
            if (diff < 0) diff = -diff;
            if (diff <= 2500L) {
                pendingRestoreArmed = false;
                return;
            }
            if (cur <= 1200L && now - lastRestoreSeekMs > 450L) {
                lastRestoreSeekMs = now;
                c.getClass().getMethod("seekTo", long.class).invoke(c, target);
            }
        } catch (Throwable ignored) { }
    }

    private static boolean hasValidState(Object pm) {
        try {
            Object ui = readUi(pm);
            if (ui == null) return false;
            if (!boolCall(ui, "getReady")) return false;
            if (longCall(ui, "getSongId") == 0L) return false;
            Object c = controller();
            if (!isConnected(c)) return false;
            Object item = c.getClass().getMethod("getCurrentMediaItem").invoke(c);
            if (item == null) return false;
            long pos = longCall(ui, "getPositionMs");
            if (pos <= 0 && !boolCall(ui, "isPlaying")) {
                // 暂停在 0:00 一般不是有效恢复点；只有真的正在播放开头才写 0，避免把已有进度清零
                return false;
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static void invokeOnAppBackground(Object pm) {
        if (pm == null) return;
        try {
            pm.getClass().getMethod("onAppBackground").invoke(pm);
        } catch (Throwable ignored) { }
    }

    // ---------------------------------------------------------------------
    // 4.2.4 同步快照
    // ---------------------------------------------------------------------

    private static SharedPreferences prefs() {
        try {
            Context app = AppCtxProvider.app();
            if (app == null) return null;
            return app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        } catch (Throwable t) {
            return null;
        }
    }

    /**
     * 4.2.5：state 字段实际是 kotlinx.coroutines.flow.ReadonlyStateFlow（包级私有类），
     * 之前直接 flow.getClass().getMethod("getValue").invoke(flow) 会抛 IllegalAccessException，
     * 被上层 catch 吞掉后 readUi 永远返回 null —— 导致 4.2.4 的 persistTick 与同步快照
     * 一次都没有真正执行。这里改为通过公开的 StateFlow 接口方法调用，绕开非公开实现类。
     */
    private static Object readUi(Object pm) throws Exception {
        if (pm == null) return null;
        Object flow = pm.getClass().getMethod("getState").invoke(pm);
        if (flow == null) return null;
        Class<?> sf = Class.forName("kotlinx.coroutines.flow.StateFlow");
        return sf.getMethod("getValue").invoke(flow);
    }

    private static void saveSnapshot(Object pm) {
        try {
            if (pm == null) return;
            SharedPreferences sp = prefs();
            if (sp == null) return;
            Object ui = readUi(pm);
            if (ui == null) return;
            if (!boolCall(ui, "getReady")) return;
            long songId = longCall(ui, "getSongId");
            if (songId == 0L) return;
            // 4.2.5：只有控制器真正连上、且已经装载了当前媒体项时才允许写快照，
            // 避免冷启动 connect/publish 瞬间把 0 进度覆盖到上次会话的快照上。
            Object cchk = controller();
            if (!isConnected(cchk)) return;
            Object curItem = cchk.getClass().getMethod("getCurrentMediaItem").invoke(cchk);
            if (curItem == null) return;
            boolean playing = boolCall(ui, "isPlaying");
            long pos = longCall(ui, "getPositionMs");
            // 控制器里的实时位置更新；UI state 最多滞后半秒。仅当实时位置>0时采用，
            // 暂停在 0:00 的情况下面还有针对旧快照的保护。
            long livePos = longCall(cchk, "getCurrentPosition");
            if (livePos > pos) pos = livePos;
            if (pos < 0) pos = 0;

            Object songsObj = field(pm, "songs");
            if (!(songsObj instanceof List)) return;
            List<?> songs = (List<?>) songsObj;
            if (songs.isEmpty()) return;

            long qid = 0L;
            Object aq = field(pm, "activeQueueId");
            if (aq instanceof Number) qid = ((Number) aq).longValue();
            if (qid <= 0L) return;

            int idx = -1;
            long dur = 0L;
            long sig = 17L;
            long firstId = 0L;
            long lastId = 0L;
            for (int i = 0; i < songs.size(); i++) {
                Object s = songs.get(i);
                if (s == null) continue;
                long id = longCall(s, "getId");
                if (i == 0) firstId = id;
                lastId = id;
                sig = sig * 31L + id;
                if (id == songId) {
                    idx = i;
                    dur = longCall(s, "getDurationMs");
                }
            }
            if (idx < 0) return;
            if (dur > 0 && pos > dur) pos = dur;

            // 同一首歌如果拿到了 0 位置（冷启动恢复瞬间、服务重建、时间线事件都会出现），
            // 绝不覆盖之前保存的有效进度；只有用户刚刚主动拖动/重播（10 秒内）才允许写 0。
            if (pos <= 1000L) {
                String old = sp.getString(KEY_META, null);
                if (old != null) {
                    try {
                        JSONObject o = new JSONObject(old);
                        long oldSong = o.optLong("songId", 0L);
                        long oldPos = o.optLong("pos", 0L);
                        boolean sameSong = oldSong == songId
                                || (watchTargetPath != null && watchTargetSongId == songId);
                        long sinceTouch = SystemClock.uptimeMillis() - lastUserTouchAtMs;
                        if (sameSong && oldPos > 1500L && sinceTouch > 10000L) return;
                    } catch (Throwable ignored) { }
                }
            }
            // 4.3.1：冷启动看门狗还在运行时，如果当前歌曲不是快照歌曲或位置仍为 0，不覆盖旧快照
            if (restoreWatchActive && watchTargetPos > 1500L) {
                if (songId != watchTargetSongId && pos <= 1500L
                        && SystemClock.uptimeMillis() - lastUserTouchAtMs > 10000L) return;
            }

            // 队列内容不变时只写很小的 meta（每 2 秒一次也不会有磁盘/主线程压力），
            // 队列内容变化（换队列、随机、扫描重排）才重建完整 items。
            String itemsKey = qid + "|" + songs.size() + "|" + firstId + "|" + lastId + "|" + sig;
            String itemsJson = lastItemsJson;
            boolean itemsChanged = !itemsKey.equals(lastItemsKey) || itemsJson == null || !itemsKey.equals(sp.getString("items_key", ""));
            SharedPreferences.Editor ed = sp.edit();
            if (itemsChanged) {
                JSONArray items = new JSONArray();
                for (int i = 0; i < songs.size(); i++) {
                    Object s = songs.get(i);
                    if (s == null) continue;
                    JSONObject it = new JSONObject();
                    it.put("id", longCall(s, "getId"));
                    String path = strCall(s, "getPath");
                    it.put("path", path == null ? "" : path);
                    it.put("dur", longCall(s, "getDurationMs"));
                    items.put(it);
                }
                itemsJson = items.toString();
                ed.putString(KEY_ITEMS, itemsJson);
                ed.putString("items_key", itemsKey);
                lastItemsKey = itemsKey;
                lastItemsJson = itemsJson;
            }

            JSONObject meta = new JSONObject();
            meta.put("qid", qid);
            meta.put("idx", idx);
            meta.put("pos", pos);
            meta.put("songId", songId);
            String qn = queueNameCached(qid);
            if (qn != null) meta.put("qname", qn);
            String qt = lastQType;
            if (qt != null) meta.put("qtype", qt);
            meta.put("at", System.currentTimeMillis());
            ed.putString(KEY_META, meta.toString());
            ed.commit();
        } catch (Throwable ignored) { }
    }

    /** 4.2.5：缓存当前活动队列名/类型，写入快照，恢复重建时沿用原队列名。 */
    private static String queueNameCached(long qid) {
        if (qid <= 0L) return null;
        if (qid == lastQNameId && lastQName != null) return lastQName;
        SQLiteDatabase db = null;
        try {
            Context app = AppCtxProvider.app();
            if (app == null) return null;
            File file = app.getDatabasePath(DB_NAME);
            if (file == null || !file.exists()) return null;
            db = SQLiteDatabase.openDatabase(file.getPath(), null, SQLiteDatabase.OPEN_READONLY);
            Cursor c = db.rawQuery("SELECT name, sourceType FROM queues WHERE id = ? LIMIT 1", new String[]{String.valueOf(qid)});
            try {
                if (c.moveToFirst()) {
                    String nm = c.getString(0);
                    String tp = c.getString(1);
                    if (nm != null && nm.length() > 0) {
                        lastQNameId = qid;
                        lastQName = nm;
                        lastQType = tp;
                        return nm;
                    }
                }
            } finally {
                c.close();
            }
        } catch (Throwable ignored) {
        } finally {
            if (db != null) {
                try { db.close(); } catch (Throwable ignored) { }
            }
        }
        return null;
    }

    // ---------------------------------------------------------------------
    // 4.2.4 恢复前修复队列（歌曲重扫换 id / 队列被清 / 进度被写 0 时兜底）
    // ---------------------------------------------------------------------

    /**
     * 在 PlaybackManager.restoreLastIfAny 与 AppContainer.restoreLastPlayback 入口调用。
     * 用同步 SQLite 打开 Room 同一个库，按快照把队列恢复到上次会话：
     *  - 歌曲按 path 重新映射到当前 songs.id（扫描换 id 也能接上）；
     *  - queues / queue_items 缺失则重建，游标与进度用快照值覆盖；
     *  - 如果数据库里已有另一个比快照更新的活动队列（用户后来又换过队列），不动它。
     */
    public static void repairFromSnapshot() {
        SQLiteDatabase db = null;
        try {
            Context app = AppCtxProvider.app();
            if (app == null) return;
            SharedPreferences sp = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
            String itemsJson = sp.getString(KEY_ITEMS, null);
            String metaJson = sp.getString(KEY_META, null);
            if (itemsJson == null || metaJson == null) return;
            JSONObject o;
            JSONObject meta;
            JSONArray items;
            try {
                items = new JSONArray(itemsJson);
                meta = new JSONObject(metaJson);
            } catch (Throwable t) {
                return;
            }
            long qid = meta.optLong("qid", 0L);
            long at = meta.optLong("at", 0L);
            long pos = meta.optLong("pos", 0L);
            int idx = meta.optInt("idx", 0);
            String qname = meta.optString("qname", "全部歌曲");
            String qtype = meta.optString("qtype", "manual");
            if (qname == null || qname.length() == 0) qname = "全部歌曲";
            if (qtype == null || qtype.length() == 0) qtype = "manual";
            if (qid <= 0L || items.length() == 0) return;

            File file = app.getDatabasePath(DB_NAME);
            if (file == null || !file.exists()) return;
            db = SQLiteDatabase.openDatabase(file.getPath(), null, SQLiteDatabase.OPEN_READWRITE);
            db.beginTransaction();
            try {
                long activeId = -1L;
                long activeUpdated = 0L;
                Cursor c = db.rawQuery("SELECT id, updatedAt FROM queues ORDER BY updatedAt DESC, id DESC LIMIT 1", null);
                try {
                    if (c.moveToFirst()) {
                        activeId = c.getLong(0);
                        activeUpdated = c.getLong(1);
                    }
                } finally {
                    c.close();
                }
                // 另有一个比快照更新的队列，说明快照过期，交给数据库正常恢复
                if (activeId > 0L && activeId != qid && activeUpdated > at) {
                    db.setTransactionSuccessful();
                    return;
                }

                List<Long> resolved = new ArrayList<>();
                int newIdx = -1;
                int fallbackAfter = -1;
                boolean sameSongAtIdx = true;
                for (int i = 0; i < items.length(); i++) {
                    JSONObject it = items.optJSONObject(i);
                    if (it == null) continue;
                    long oldId = it.optLong("id", 0L);
                    String path = it.optString("path", "");
                    Long songId = findSongId(db, path, oldId);
                    if (songId == null) {
                        if (i == idx) sameSongAtIdx = false;
                        continue;
                    }
                    if (i == idx) {
                        newIdx = resolved.size();
                    } else if (i > idx && fallbackAfter < 0) {
                        fallbackAfter = resolved.size();
                    }
                    resolved.add(songId);
                }
                if (resolved.isEmpty()) {
                    db.setTransactionSuccessful();
                    return;
                }
                if (newIdx < 0) {
                    newIdx = (fallbackAfter >= 0) ? fallbackAfter : (resolved.size() - 1);
                    sameSongAtIdx = false;
                }
                if (!sameSongAtIdx) pos = 0L;

                boolean queueExists = false;
                long queueUpdated = 0L;
                int dbCursorIdx = -1;
                long dbCursorPos = -1L;
                Cursor qc = db.rawQuery("SELECT id, updatedAt, cursorIndex, cursorPositionMs FROM queues WHERE id = ?", new String[]{String.valueOf(qid)});
                try {
                    if (qc.moveToFirst()) {
                        queueExists = true;
                        queueUpdated = qc.getLong(1);
                        dbCursorIdx = qc.getInt(2);
                        dbCursorPos = qc.getLong(3);
                    }
                } finally {
                    qc.close();
                }
                long now = System.currentTimeMillis();
                if (!queueExists) {
                    db.execSQL("INSERT INTO queues (id, name, sourceType, sourceId, cursorIndex, cursorPositionMs, shuffleMode, repeatMode, isActive, updatedAt) "
                                    + "VALUES (?, ?, ?, 0, ?, ?, 0, 0, 1, ?)",
                            new Object[]{qid, qname, qtype, newIdx, pos, now});
                    try { db.execSQL("UPDATE queues SET isActive = 0 WHERE id != ?", new Object[]{qid}); } catch (Throwable ignored) { }
                    lastQNameId = qid;
                    lastQName = qname;
                    lastQType = qtype;
                }

                boolean itemsMatch = true;
                Cursor ic = db.rawQuery("SELECT songId FROM queue_items WHERE queueId = ? ORDER BY 'order' ASC, id ASC", new String[]{String.valueOf(qid)});
                try {
                    if (ic.getCount() != resolved.size()) {
                        itemsMatch = false;
                    } else {
                        int k = 0;
                        while (ic.moveToNext()) {
                            if (ic.getLong(0) != resolved.get(k)) {
                                itemsMatch = false;
                                break;
                            }
                            k++;
                        }
                    }
                } finally {
                    ic.close();
                }
                if (!itemsMatch) {
                    db.execSQL("DELETE FROM queue_items WHERE queueId = ?", new Object[]{qid});
                    for (int i = 0; i < resolved.size(); i++) {
                        db.execSQL("INSERT INTO queue_items (queueId, songId, 'order') VALUES (?, ?, ?)",
                                new Object[]{qid, resolved.get(i), i});
                    }
                }
                // 4.3.1：同队列的队列游标一律以同步快照为准（快照在暂停/后台/每 2 秒/划掉任务时写入，
                // 是用户离开时的最新进度；DB 里的游标可能被冷启动/服务停止的异步写 0 覆盖）。
                boolean dbIsNewer = queueExists && queueUpdated > at + 30000L;
                boolean dbResetToZero = queueExists && dbCursorPos < 1500L && pos > 1500L;
                boolean snapshotApplied = (!dbIsNewer || dbResetToZero || queueExists);
                if (snapshotApplied) {
                    db.execSQL("UPDATE queues SET cursorIndex = ?, cursorPositionMs = ?, updatedAt = ? WHERE id = ?",
                            new Object[]{newIdx, pos, now, qid});
                }
                // 4.2.9：只在确实采用快照进度时才启用强制校验，避免数据库已是更新的另一首歌时误 armed
                if (snapshotApplied && pos > 1200L && newIdx >= 0 && newIdx < resolved.size()) {
                    pendingRestoreSongId = resolved.get(newIdx).longValue();
                    pendingRestorePos = pos;
                    pendingRestoreDeadlineMs = SystemClock.uptimeMillis() + 30000L;
                    lastRestoreSeekMs = 0L;
                    pendingRestoreArmed = true;
                }
                db.setTransactionSuccessful();
            } finally {
                db.endTransaction();
            }
        } catch (Throwable ignored) {
        } finally {
            if (db != null) {
                try {
                    db.close();
                } catch (Throwable ignored) { }
            }
        }
    }

    private static Long findSongId(SQLiteDatabase db, String path, long oldId) {
        if (path != null && !path.isEmpty()) {
            Cursor c = db.rawQuery("SELECT id FROM songs WHERE path = ? LIMIT 1", new String[]{path});
            try {
                if (c.moveToFirst()) return Long.valueOf(c.getLong(0));
            } catch (Throwable ignored) {
            } finally {
                c.close();
            }
        }
        if (oldId != 0L) {
            Cursor c = db.rawQuery("SELECT id FROM songs WHERE id = ? LIMIT 1", new String[]{String.valueOf(oldId)});
            try {
                if (c.moveToFirst()) return Long.valueOf(c.getLong(0));
            } catch (Throwable ignored) {
            } finally {
                c.close();
            }
        }
        return null;
    }

    // ---------------------------------------------------------------------
    // 4.2.4 扫描删歌保护：队列/快照引用的歌曲、文件仍在磁盘的歌曲不删；整库查不到时不批量删
    // ---------------------------------------------------------------------

    public static List<Long> filterDeletable(List<?> missing) {
        List<Long> out = new ArrayList<>();
        if (missing == null || missing.isEmpty()) return out;
        SQLiteDatabase db = null;
        try {
            Context app = AppCtxProvider.app();
            if (app == null) return out;
            File file = app.getDatabasePath(DB_NAME);
            if (file == null || !file.exists()) return out;
            db = SQLiteDatabase.openDatabase(file.getPath(), null, SQLiteDatabase.OPEN_READWRITE);

            long total = 0L;
            Cursor tc = db.rawQuery("SELECT COUNT(*) FROM songs", null);
            try {
                if (tc.moveToFirst()) total = tc.getLong(0);
            } finally {
                tc.close();
            }
            // 一次扫描要把整库都删光，几乎一定是 MediaStore/权限的瞬时空结果，整批放弃
            if (total > 0L && missing.size() >= total) return out;

            Set<Long> protect = new HashSet<>();
            Cursor qc = db.rawQuery("SELECT DISTINCT songId FROM queue_items", null);
            try {
                while (qc.moveToNext()) protect.add(qc.getLong(0));
            } finally {
                qc.close();
            }
            try {
                SharedPreferences sp = app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
                String itemsJson = sp.getString(KEY_ITEMS, null);
                if (itemsJson != null) {
                    JSONArray items = new JSONArray(itemsJson);
                    for (int i = 0; i < items.length(); i++) {
                        JSONObject it = items.optJSONObject(i);
                        if (it == null) continue;
                        long id = it.optLong("id", 0L);
                        if (id != 0L) protect.add(id);
                        Long cur = findSongId(db, it.optString("path", ""), id);
                        if (cur != null) protect.add(cur);
                    }
                }
            } catch (Throwable ignored) { }

            for (Object mo : missing) {
                if (!(mo instanceof Number)) continue;
                long id = ((Number) mo).longValue();
                if (protect.contains(id)) continue;
                boolean keep = false;
                Cursor pc = db.rawQuery("SELECT path FROM songs WHERE id = ? LIMIT 1", new String[]{String.valueOf(id)});
                try {
                    if (pc.moveToFirst()) {
                        String p = pc.getString(0);
                        if (p != null && !p.isEmpty()) {
                            try {
                                if (new File(p).exists()) keep = true;
                            } catch (Throwable ignored) { }
                        }
                    }
                } catch (Throwable ignored) {
                } finally {
                    pc.close();
                }
                if (keep) continue;
                out.add(id);
            }
            return out;
        } catch (Throwable t) {
            // 任何异常都不删歌，优先保住播放队列
            out.clear();
            return out;
        } finally {
            if (db != null) {
                try {
                    db.close();
                } catch (Throwable ignored) { }
            }
        }
    }

    // ---------------------------------------------------------------------
    // 反射小工具 & 返回播放页保护
    // ---------------------------------------------------------------------

    private static Object field(Object target, String name) {
        try {
            Field f = target.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(target);
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean boolCall(Object target, String name) {
        try {
            Object v = target.getClass().getMethod(name).invoke(target);
            return v instanceof Boolean && ((Boolean) v).booleanValue();
        } catch (Throwable t) {
            return false;
        }
    }

    private static long longCall(Object target, String name) {
        try {
            Object v = target.getClass().getMethod(name).invoke(target);
            return v instanceof Number ? ((Number) v).longValue() : 0L;
        } catch (Throwable t) {
            return 0L;
        }
    }

    private static String strCall(Object target, String name) {
        try {
            Object v = target.getClass().getMethod(name).invoke(target);
            return v instanceof String ? (String) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void arm(final int myToken) {
        final int len = CHECK_DELAYS_MS.length;
        for (int i = 0; i < len; i++) {
            final boolean last = i == len - 1;
            MAIN.postDelayed(new Runnable() {
                @Override public void run() {
                    checkAndResume(myToken, last);
                }
            }, CHECK_DELAYS_MS[i]);
        }
    }

    private static void checkAndResume(int myToken, boolean last) {
        if (myToken != token || !wasPlaying) return;
        try {
            Object c = controller();
            if (!isConnected(c)) {
                if (last) stopGuard(myToken);
                return;
            }
            Class<?> cls = c.getClass();
            boolean ip = Boolean.TRUE.equals(cls.getMethod("isPlaying").invoke(c));
            if (ip) {
                // 4.4.0：返回瞬间还在播不代表之后不会被延迟的恢复/重组协程暂停；继续观察到保护窗口结束
                if (last) stopGuard(myToken);
                return;
            }
            boolean pwr = Boolean.TRUE.equals(cls.getMethod("getPlayWhenReady").invoke(c));
            if (pwr) { // playWhenReady=true 正在缓冲，交给播放器，但保护窗口不提前结束
                if (last) stopGuard(myToken);
                return;
            }
            Object st = cls.getMethod("getPlaybackState").invoke(c);
            int state = (st instanceof Integer) ? ((Integer) st).intValue() : 0;
            if (state == 1 || state == 4) { // IDLE / ENDED 不抢播
                stopGuard(myToken);
                return;
            }
            Object n = cls.getMethod("getMediaItemCount").invoke(c);
            if (!(n instanceof Integer) || ((Integer) n).intValue() <= 0) {
                if (last) stopGuard(myToken);
                return;
            }
            cls.getMethod("play").invoke(c);
            if (last) stopGuard(myToken);
        } catch (Throwable ignored) { }
    }

    private static void stopGuard(int myToken) {
        synchronized (CyrPlaybackGuard.class) {
            if (myToken == token) {
                wasPlaying = false;
                returnRequested = false;
                token++;
            }
        }
    }

    private static boolean livePlaying() {
        try {
            Object c = controller();
            if (!isConnected(c)) return false;
            Class<?> cls = c.getClass();
            boolean ip = Boolean.TRUE.equals(cls.getMethod("isPlaying").invoke(c));
            boolean pwr = Boolean.TRUE.equals(cls.getMethod("getPlayWhenReady").invoke(c));
            return ip || pwr;
        } catch (Throwable t) {
            return false;
        }
    }

    private static Object playbackManager() {
        try {
            Context app = AppCtxProvider.app();
            if (app == null) return null;
            Object container = app.getClass().getMethod("getContainer").invoke(app);
            if (container == null) return null;
            return container.getClass().getMethod("getPlayback").invoke(container);
        } catch (Throwable t) {
            return null;
        }
    }

    private static Object controller() {
        try {
            Object pm = playbackManager();
            if (pm == null) return null;
            Field f = fController;
            if (f == null) {
                f = pm.getClass().getDeclaredField("controller");
                f.setAccessible(true);
                fController = f;
            }
            return f.get(pm);
        } catch (Throwable t) {
            return null;
        }
    }
}
