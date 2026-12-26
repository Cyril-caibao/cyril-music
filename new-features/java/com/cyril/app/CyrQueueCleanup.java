package com.cyril.app;

import android.content.Context;
import android.util.Log;

import java.lang.reflect.Method;

/**
 * 旧的播放队列逻辑每点一次歌都会新建一个同名队列，最多堆到 20 个。
 * 这里只处理“全部歌曲”这一类手动队列：安装一个 AFTER INSERT 触发器，
 * 新队列插入后删掉同名的旧队列及其条目；启动时顺便清理已经存在的重复队列。
 *
 * 全部使用反射访问 Room 的 SupportSQLiteDatabase，避免新增编译依赖。
 */
public final class CyrQueueCleanup {

    private static final String TAG = "CyrQueueCleanup";
    private static final String NAME = "全部歌曲";
    private static final String TYPE = "manual";
    private static final String WHERE = "name = '" + NAME + "' AND sourceType = '" + TYPE + "'";
    private static volatile boolean done = false;

    private CyrQueueCleanup() {
    }

    public static void ensure(Context ctx) {
        if (done || ctx == null) return;
        synchronized (CyrQueueCleanup.class) {
            if (done) return;
            try {
                Object app = ctx.getApplicationContext();
                Object container = app.getClass().getMethod("getContainer").invoke(app);
                Object db = container.getClass().getMethod("getDb").invoke(container);
                Object helper = db.getClass().getMethod("getOpenHelper").invoke(db);
                Object sdb = helper.getClass().getMethod("getWritableDatabase").invoke(helper);
                Method execSQL = sdb.getClass().getMethod("execSQL", String.class);

                // 先装触发器，之后每次新建“全部歌曲”队列都会自动删掉旧同名队列。
                execSQL.invoke(sdb,
                        "CREATE TRIGGER IF NOT EXISTS cyr_dedupe_all_songs " +
                        "AFTER INSERT ON queues " +
                        "WHEN NEW.name = '" + NAME + "' AND NEW.sourceType = '" + TYPE + "' " +
                        "BEGIN " +
                        "DELETE FROM queue_items WHERE queueId IN (" +
                        "SELECT id FROM queues WHERE name = NEW.name AND sourceType = NEW.sourceType AND id <> NEW.id); " +
                        "DELETE FROM queues WHERE name = NEW.name AND sourceType = NEW.sourceType AND id <> NEW.id; " +
                        "END");

                // 清掉已经存在的重复队列，只保留 updatedAt 最新的一个。
                execSQL.invoke(sdb,
                        "DELETE FROM queue_items WHERE queueId IN (" +
                        "SELECT id FROM queues WHERE " + WHERE + " AND id <> (" +
                        "SELECT id FROM queues WHERE " + WHERE + " ORDER BY updatedAt DESC, id DESC LIMIT 1))");
                execSQL.invoke(sdb,
                        "DELETE FROM queues WHERE " + WHERE + " AND id <> (" +
                        "SELECT id FROM queues WHERE " + WHERE + " ORDER BY updatedAt DESC, id DESC LIMIT 1)");

                done = true;
                Log.i(TAG, "queue dedupe ready");
            } catch (Throwable t) {
                Log.w(TAG, "queue dedupe failed", t);
            }
        }
    }
}
