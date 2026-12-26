package com.cyril.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import com.arthenica.ffmpegkit.FFmpegKit;
import com.arthenica.ffmpegkit.FFmpegKitConfig;
import com.arthenica.ffmpegkit.FFmpegSession;
import com.arthenica.ffmpegkit.FFprobeKit;
import com.arthenica.ffmpegkit.FFprobeSession;
import com.arthenica.ffmpegkit.Level;
import com.arthenica.ffmpegkit.MediaInformation;
import com.arthenica.ffmpegkit.MediaInformationSession;
import com.arthenica.ffmpegkit.ReturnCode;
import com.arthenica.ffmpegkit.Statistics;
import com.arthenica.ffmpegkit.StreamInformation;
import com.multitrack.app.player.data.SongEntity;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicLong;

/**
 * CyrilCodeZ 终端广播协议的业务实现：曲库/歌单查询、播放控制、FFmpeg 探测与转码。
 * 所有反射只针对本 App 自己的 PlaybackManager/AppContainer，不使用隐藏 API。
 */
final class MusicBridge {
    private static final String TAG = "CyrilMusicBridge";
    private static final String PREFS = "cyril_terminal";
    private static final String DB_NAME = "cyril_player.db";
    private static final String TEMP_ALL_ID = "all";

    private static final AtomicLong JOB_SEQ = new AtomicLong(1);
    private static final Map<String, FfJob> JOBS = Collections.synchronizedMap(new LinkedHashMap<String, FfJob>());

    private MusicBridge() {
    }

    static JSONObject dispatch(Context ctx, String command, JSONObject params) {
        if (ctx == null) return error("上下文为空");
        if (command == null || command.trim().length() == 0) return error("缺少 command");
        if (params == null) params = new JSONObject();
        String cmd = command.trim();
        try {
            switch (cmd) {
                case "list_playlists":
                    return listPlaylists(ctx);
                case "cd":
                    return cd(ctx, params);
                case "ps":
                    return ps(ctx);
                case "whoami":
                    return whoami(ctx);
                case "rm":
                    return rm(ctx, params);
                case "play":
                    return play(ctx, params);
                case "play_song":
                    return playSong(ctx, params);
                case "pause":
                    return pause(ctx);
                case "resume":
                    return resume(ctx);
                case "toggle":
                    return toggle(ctx);
                case "stop":
                    return stop(ctx);
                case "next":
                    return next(ctx, true);
                case "prev":
                    return next(ctx, false);
                case "seek":
                    return seek(ctx, params);
                case "volume":
                    return volume(ctx, params);
                case "loop":
                    return loop(ctx, params);
                case "search":
                    return search(ctx, params);
                case "ffmpeg_probe":
                    return ffmpegProbe(ctx, params);
                case "ffmpeg_formats":
                    return ffmpegFormats();
                case "ffmpeg_convert":
                    return ffmpegConvert(ctx, params);
                case "ffmpeg_job":
                    return ffmpegJob(params);
                default:
                    return error("未知命令：" + cmd);
            }
        } catch (Throwable t) {
            Log.w(TAG, "command failed: " + cmd, t);
            return error(t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage());
        }
    }

    // ------------------------------------------------------------------ JSON helpers

    private static JSONObject ok() {
        JSONObject o = new JSONObject();
        try { o.put("ok", true); } catch (Throwable ignored) { }
        return o;
    }

    private static JSONObject error(String msg) {
        JSONObject o = new JSONObject();
        try {
            o.put("ok", false);
            o.put("error", msg == null || msg.length() == 0 ? "未知错误" : msg);
        } catch (Throwable ignored) { }
        return o;
    }

    private static String str(JSONObject o, String key, String def) {
        if (o == null || !o.has(key) || o.isNull(key)) return def;
        Object v = o.opt(key);
        if (v == null) return def;
        String s = String.valueOf(v).trim();
        return s.length() == 0 ? def : s;
    }

    private static long lng(JSONObject o, String key, long def) {
        if (o == null || !o.has(key) || o.isNull(key)) return def;
        Object v = o.opt(key);
        if (v instanceof Number) return ((Number) v).longValue();
        try { return Long.parseLong(String.valueOf(v).trim()); } catch (Throwable ignored) { return def; }
    }

    private static int integer(JSONObject o, String key, int def) {
        if (o == null || !o.has(key) || o.isNull(key)) return def;
        Object v = o.opt(key);
        if (v instanceof Number) return ((Number) v).intValue();
        try { return Integer.parseInt(String.valueOf(v).trim()); } catch (Throwable ignored) { return def; }
    }

    private static boolean bool(JSONObject o, String key, boolean def) {
        if (o == null || !o.has(key) || o.isNull(key)) return def;
        Object v = o.opt(key);
        if (v instanceof Boolean) return (Boolean) v;
        return "true".equalsIgnoreCase(String.valueOf(v)) || "1".equals(String.valueOf(v));
    }

    private static SharedPreferences prefs(Context ctx) {
        return ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    // ------------------------------------------------------------------ database

    private static SQLiteDatabase openDb(Context ctx) {
        try {
            File f = ctx.getDatabasePath(DB_NAME);
            if (f == null || !f.exists()) return null;
            SQLiteDatabase db = SQLiteDatabase.openDatabase(f.getAbsolutePath(), null, SQLiteDatabase.OPEN_READWRITE);
            try { db.execSQL("PRAGMA busy_timeout=3000"); } catch (Throwable ignored) { }
            return db;
        } catch (Throwable t) {
            Log.w(TAG, "open db failed", t);
            return null;
        }
    }

    private static void closeDb(SQLiteDatabase db) {
        if (db != null) {
            try { db.close(); } catch (Throwable ignored) { }
        }
    }

    static final class Song {
        long id;
        String uri = "";
        String path = "";
        String title = "";
        String artist = "";
        String album = "";
        long durationMs;

        String file() {
            if (path != null && path.length() > 0) return path;
            return title == null ? "" : title;
        }

        String baseName() {
            if (path == null || path.length() == 0) return "";
            int p = Math.max(path.lastIndexOf('/'), path.lastIndexOf('\\'));
            return p >= 0 ? path.substring(p + 1) : path;
        }

        SongEntity entity() {
            String u = safe(uri);
            if (u.length() == 0 && path != null && path.length() > 0) {
                try { u = Uri.fromFile(new File(path)).toString(); } catch (Throwable ignored) { }
            }
            return new SongEntity(id, u, safe(path), 0L, safe(title), safe(artist), safe(album),
                    "", "", "", 0, 0, 0, durationMs, 0L, 0L, null, false, 0, 0, 0L, 0L);
        }

        JSONObject json(int index, boolean includePlaying, boolean playing) {
            JSONObject o = new JSONObject();
            try {
                if (index > 0) o.put("index", index);
                o.put("id", "s" + id);
                o.put("title", safe(title));
                o.put("artist", safe(artist));
                o.put("album", safe(album));
                o.put("file", file());
                o.put("duration_ms", durationMs);
                if (includePlaying && playing) o.put("playing", true);
            } catch (Throwable ignored) { }
            return o;
        }
    }

    private static String safe(String s) {
        return s == null ? "" : s;
    }

    private static Song fromEntity(SongEntity e) {
        Song s = new Song();
        s.id = e.getId();
        s.uri = safe(e.getUri());
        s.path = safe(e.getPath());
        s.title = safe(e.getTitle());
        s.artist = safe(e.getArtist());
        s.album = safe(e.getAlbum());
        s.durationMs = e.getDurationMs();
        return s;
    }

    private static List<Song> querySongs(SQLiteDatabase db, String sql, String[] args) {
        List<Song> out = new ArrayList<>();
        if (db == null) return out;
        Cursor c = null;
        try {
            c = db.rawQuery(sql, args);
            while (c.moveToNext()) {
                Song s = new Song();
                s.id = c.getLong(0);
                s.uri = safe(c.getString(1));
                s.path = safe(c.getString(2));
                s.title = safe(c.getString(3));
                s.artist = safe(c.getString(4));
                s.album = safe(c.getString(5));
                s.durationMs = c.getLong(6);
                out.add(s);
            }
        } catch (Throwable t) {
            Log.w(TAG, "query songs failed", t);
        } finally {
            if (c != null) try { c.close(); } catch (Throwable ignored) { }
        }
        return out;
    }

    private static List<Song> allSongs(SQLiteDatabase db) {
        return querySongs(db, "SELECT id,uri,path,title,artist,album,durationMs FROM songs ORDER BY title COLLATE NOCASE ASC, id ASC", null);
    }

    private static Song songById(SQLiteDatabase db, long id) {
        List<Song> l = querySongs(db, "SELECT id,uri,path,title,artist,album,durationMs FROM songs WHERE id=? LIMIT 1", new String[]{String.valueOf(id)});
        return l.isEmpty() ? null : l.get(0);
    }

    private static final class Playlist {
        String id;
        String name;
        boolean virtualAll;
        long dbId;
        int count;
    }

    private static List<Playlist> listPlaylists(Context ctx, SQLiteDatabase db) {
        List<Playlist> out = new ArrayList<>();
        List<Song> allSongsList = allSongs(db);
        if (db != null) {
            ensureDefaultPlaylist(db, allSongsList);
            Cursor c = null;
            try {
                c = db.rawQuery("SELECT id,name FROM playlists ORDER BY createdAt ASC, id ASC", null);
                while (c.moveToNext()) {
                    Playlist p = new Playlist();
                    p.dbId = c.getLong(0);
                    p.id = "pl:" + p.dbId;
                    p.name = safe(c.getString(1));
                    p.count = playlistCount(db, p.dbId);
                    out.add(p);
                }
            } catch (Throwable t) {
                Log.w(TAG, "query playlists failed", t);
            } finally {
                if (c != null) try { c.close(); } catch (Throwable ignored) { }
            }
        }
        Playlist all = new Playlist();
        all.id = TEMP_ALL_ID;
        all.name = "全部歌曲";
        all.virtualAll = true;
        all.count = allSongsList.size();
        out.add(all);
        return out;
    }

    /** 首次使用且还没有任何用户歌单时，建立可编辑的“默认列表”，让终端 rm 等操作有真实落点。 */
    private static void ensureDefaultPlaylist(SQLiteDatabase db, List<Song> songs) {
        if (db == null || songs == null || songs.isEmpty()) return;
        try {
            Cursor c = db.rawQuery("SELECT COUNT(*) FROM playlists", null);
            int n = 0;
            try { if (c.moveToFirst()) n = c.getInt(0); } finally { c.close(); }
            if (n > 0) return;
        } catch (Throwable t) {
            return;
        }
        try {
            db.beginTransaction();
            try {
                db.execSQL("INSERT INTO playlists(name,createdAt) VALUES(?,?)",
                        new Object[]{"默认列表", System.currentTimeMillis()});
                long pid = -1;
                Cursor c = db.rawQuery("SELECT last_insert_rowid()", null);
                try { if (c.moveToFirst()) pid = c.getLong(0); } finally { c.close(); }
                if (pid <= 0) throw new Exception("create playlist failed");
                int order = 0;
                for (Song s : songs) {
                    db.execSQL("INSERT INTO playlist_items(playlistId,songId,`order`) VALUES(?,?,?)",
                            new Object[]{pid, s.id, order++});
                }
                db.setTransactionSuccessful();
            } finally {
                try { db.endTransaction(); } catch (Throwable ignored) { }
            }
        } catch (Throwable t) {
            Log.w(TAG, "ensure default playlist failed", t);
        }
    }

    private static int playlistCount(SQLiteDatabase db, long playlistId) {
        if (db == null) return 0;
        Cursor c = null;
        try {
            c = db.rawQuery("SELECT COUNT(*) FROM playlist_items WHERE playlistId=?", new String[]{String.valueOf(playlistId)});
            if (c.moveToFirst()) return c.getInt(0);
        } catch (Throwable ignored) {
        } finally {
            if (c != null) try { c.close(); } catch (Throwable ignored) { }
        }
        return 0;
    }

    private static List<Song> playlistSongs(SQLiteDatabase db, Playlist p) {
        if (p == null || db == null) return new ArrayList<>();
        if (p.virtualAll) return allSongs(db);
        return querySongs(db,
                "SELECT s.id,s.uri,s.path,s.title,s.artist,s.album,s.durationMs " +
                        "FROM playlist_items pi JOIN songs s ON s.id=pi.songId " +
                        "WHERE pi.playlistId=? ORDER BY pi.`order` ASC, pi.id ASC",
                new String[]{String.valueOf(p.dbId)});
    }

    private static Playlist findPlaylist(List<Playlist> list, String token, Context ctx, SQLiteDatabase db) {
        if (list == null || list.isEmpty() || token == null) return null;
        String t = token.trim();
        if (t.length() == 0) return null;
        for (Playlist p : list) {
            if (p.id.equalsIgnoreCase(t)) return p;
        }
        if (t.startsWith("pl:")) {
            try {
                long id = Long.parseLong(t.substring(3));
                for (Playlist p : list) if (!p.virtualAll && p.dbId == id) return p;
            } catch (Throwable ignored) { }
        }
        for (Playlist p : list) {
            if (p.name.equalsIgnoreCase(t)) return p;
        }
        for (Playlist p : list) {
            if (p.name.toLowerCase(Locale.ROOT).contains(t.toLowerCase(Locale.ROOT))) return p;
        }
        try {
            int n = Integer.parseInt(t);
            if (n >= 1 && n <= list.size()) return list.get(n - 1);
            if (n >= 0 && n < list.size()) return list.get(n);
        } catch (Throwable ignored) { }
        return null;
    }

    private static Playlist currentPlaylist(Context ctx, SQLiteDatabase db) {
        List<Playlist> list = listPlaylists(ctx, db);
        String savedId = prefs(ctx).getString("current_playlist_id", TEMP_ALL_ID);
        Playlist cur = null;
        for (Playlist p : list) {
            if (p.id.equals(savedId)) { cur = p; break; }
        }
        if (cur == null) {
            for (Playlist p : list) {
                if (!p.virtualAll) { cur = p; break; }
            }
        }
        if (cur == null) cur = list.get(0);
        prefs(ctx).edit().putString("current_playlist_id", cur.id).apply();
        return cur;
    }

    // ------------------------------------------------------------------ playlist commands

    private static JSONObject listPlaylists(Context ctx) {
        SQLiteDatabase db = openDb(ctx);
        try {
            List<Playlist> list = listPlaylists(ctx, db);
            Playlist cur = currentPlaylist(ctx, db);
            JSONArray arr = new JSONArray();
            for (Playlist p : list) {
                JSONObject o = new JSONObject();
                o.put("id", p.id);
                o.put("name", p.name);
                o.put("count", p.count);
                arr.put(o);
            }
            JSONObject r = ok();
            r.put("current", cur.name);
            r.put("playlists", arr);
            return r;
        } catch (Throwable t) {
            return error(t.getMessage());
        } finally {
            closeDb(db);
        }
    }

    private static JSONObject cd(Context ctx, JSONObject params) {
        SQLiteDatabase db = openDb(ctx);
        try {
            String token = str(params, "playlist", str(params, "target", str(params, "name", null)));
            if (token == null) return error("缺少 playlist");
            List<Playlist> list = listPlaylists(ctx, db);
            Playlist p = findPlaylist(list, token, ctx, db);
            if (p == null) return error("没有这个歌单：" + token);
            prefs(ctx).edit().putString("current_playlist_id", p.id).putString("current_playlist_name", p.name).apply();
            JSONObject r = ok();
            r.put("current", p.name);
            r.put("count", p.count);
            return r;
        } catch (Throwable t) {
            return error(t.getMessage());
        } finally {
            closeDb(db);
        }
    }

    private static JSONObject ps(Context ctx) {
        SQLiteDatabase db = openDb(ctx);
        try {
            Playlist cur = currentPlaylist(ctx, db);
            List<Song> songs = playlistSongs(db, cur);
            long playingId = currentPlayingSongId(ctx);
            JSONArray arr = new JSONArray();
            for (int i = 0; i < songs.size(); i++) {
                Song s = songs.get(i);
                arr.put(s.json(i + 1, true, playingId != 0 && playingId == s.id));
            }
            JSONObject r = ok();
            r.put("current", cur.name);
            r.put("songs", arr);
            return r;
        } catch (Throwable t) {
            return error(t.getMessage());
        } finally {
            closeDb(db);
        }
    }

    private static JSONObject rm(Context ctx, JSONObject params) {
        SQLiteDatabase db = openDb(ctx);
        try {
            if (db == null) return error("曲库数据库还没有初始化");
            Playlist cur = currentPlaylist(ctx, db);
            if (cur.virtualAll) {
                return error("“全部歌曲”是曲库视图，不能移除；请先 cd 到具体歌单");
            }
            final class Entry { long itemId; Song song; int index; }
            List<Entry> entries = new ArrayList<>();
            Cursor c = null;
            try {
                c = db.rawQuery("SELECT pi.id, s.id, s.uri, s.path, s.title, s.artist, s.album, s.durationMs " +
                                "FROM playlist_items pi JOIN songs s ON s.id=pi.songId " +
                                "WHERE pi.playlistId=? ORDER BY pi.`order` ASC, pi.id ASC",
                        new String[]{String.valueOf(cur.dbId)});
                while (c.moveToNext()) {
                    Entry e = new Entry();
                    e.itemId = c.getLong(0);
                    Song s = new Song();
                    s.id = c.getLong(1);
                    s.uri = safe(c.getString(2));
                    s.path = safe(c.getString(3));
                    s.title = safe(c.getString(4));
                    s.artist = safe(c.getString(5));
                    s.album = safe(c.getString(6));
                    s.durationMs = c.getLong(7);
                    e.song = s;
                    e.index = entries.size() + 1;
                    entries.add(e);
                }
            } finally {
                if (c != null) try { c.close(); } catch (Throwable ignored) { }
            }
            List<String> targets = new ArrayList<>();
            JSONArray ta = params.optJSONArray("targets");
            if (ta != null) {
                for (int i = 0; i < ta.length(); i++) {
                    String t = ta.optString(i, "").trim();
                    if (t.length() > 0) targets.add(t);
                }
            }
            if (targets.isEmpty()) {
                String t = str(params, "target", null);
                if (t != null) targets.add(t);
            }
            if (targets.isEmpty() && params.has("index")) {
                targets.add("#" + integer(params, "index", -1));
            }
            if (targets.isEmpty()) return error("缺少 targets");

            Set<Long> removeIds = new HashSet<>();
            List<String> removedTitles = new ArrayList<>();
            for (String target : targets) {
                Entry matched = null;
                String t = target.trim();
                if (t.startsWith("#") || t.matches("\\d+")) {
                    int idx = -1;
                    try { idx = Integer.parseInt(t.startsWith("#") ? t.substring(1) : t); } catch (Throwable ignored) { }
                    if (idx >= 1 && idx <= entries.size()) {
                        Entry e = entries.get(idx - 1);
                        if (!removeIds.contains(e.itemId)) matched = e;
                    }
                }
                if (matched == null && t.toLowerCase(Locale.ROOT).startsWith("id:")) {
                    String idv = t.substring(3).trim();
                    long sid = parseSongId(idv);
                    for (Entry e : entries) {
                        if (removeIds.contains(e.itemId)) continue;
                        if ((sid > 0 && e.song.id == sid) || e.song.id == parseLong(idv, -2)) {
                            matched = e;
                            break;
                        }
                    }
                }
                if (matched == null) {
                    String q = t.toLowerCase(Locale.ROOT);
                    for (Entry e : entries) {
                        if (removeIds.contains(e.itemId)) continue;
                        String title = e.song.title.toLowerCase(Locale.ROOT);
                        String file = e.song.baseName().toLowerCase(Locale.ROOT);
                        if (title.equals(q) || file.equals(q)) { matched = e; break; }
                    }
                    if (matched == null) {
                        for (Entry e : entries) {
                            if (removeIds.contains(e.itemId)) continue;
                            String title = e.song.title.toLowerCase(Locale.ROOT);
                            String file = e.song.baseName().toLowerCase(Locale.ROOT);
                            if (title.contains(q) || file.contains(q)) { matched = e; break; }
                        }
                    }
                }
                if (matched != null) {
                    removeIds.add(matched.itemId);
                    removedTitles.add(matched.song.title.length() > 0 ? matched.song.title : matched.song.baseName());
                }
            }
            if (removeIds.isEmpty()) return error("当前歌单里没有找到要移除的歌曲");
            db.beginTransaction();
            try {
                for (Long id : removeIds) db.execSQL("DELETE FROM playlist_items WHERE id=?", new Object[]{id});
                db.setTransactionSuccessful();
            } finally {
                try { db.endTransaction(); } catch (Throwable ignored) { }
            }
            JSONArray removed = new JSONArray();
            for (String s : removedTitles) removed.put(s);
            JSONObject r = ok();
            r.put("removed", removed);
            r.put("count", playlistCount(db, cur.dbId));
            return r;
        } catch (Throwable t) {
            return error(t.getMessage());
        } finally {
            closeDb(db);
        }
    }

    // ------------------------------------------------------------------ search

    private static int score(Song s, String q) {
        if (q == null || q.length() == 0) return 0;
        String query = q.toLowerCase(Locale.ROOT);
        String title = s.title.toLowerCase(Locale.ROOT);
        String artist = s.artist.toLowerCase(Locale.ROOT);
        String album = s.album.toLowerCase(Locale.ROOT);
        String path = s.path.toLowerCase(Locale.ROOT);
        String base = s.baseName().toLowerCase(Locale.ROOT);
        if (title.equals(query)) return 100;
        if (base.equals(query)) return 95;
        if (title.startsWith(query)) return 85;
        if (title.contains(query)) return 75;
        if (base.contains(query)) return 65;
        if (artist.equals(query)) return 70;
        if (artist.contains(query)) return 55;
        if (album.contains(query)) return 45;
        if (path.contains(query)) return 35;
        // multi-keyword: all tokens appear somewhere
        String[] parts = query.split("\\s+");
        if (parts.length > 1) {
            StringBuilder all = new StringBuilder();
            all.append(title).append(' ').append(artist).append(' ').append(album).append(' ').append(base);
            String hay = all.toString();
            boolean ok = true;
            for (String p : parts) if (p.length() > 0 && !hay.contains(p)) { ok = false; break; }
            if (ok) return 60;
        }
        return 0;
    }

    private static List<Song> searchSongs(List<Song> all, String query) {
        final Map<Song, Integer> scores = new HashMap<>();
        List<Song> out = new ArrayList<>();
        if (all == null || query == null) return out;
        for (Song s : all) {
            int sc = score(s, query);
            if (sc > 0) {
                scores.put(s, sc);
                out.add(s);
            }
        }
        Collections.sort(out, new Comparator<Song>() {
            @Override
            public int compare(Song a, Song b) {
                int sa = scores.containsKey(a) ? scores.get(a) : 0;
                int sb = scores.containsKey(b) ? scores.get(b) : 0;
                if (sa != sb) return sb - sa;
                return safe(a.title).compareToIgnoreCase(safe(b.title));
            }
        });
        return out;
    }

    private static JSONObject search(Context ctx, JSONObject params) {
        SQLiteDatabase db = openDb(ctx);
        try {
            String query = str(params, "query", str(params, "q", ""));
            int limit = integer(params, "limit", 20);
            if (limit < 1) limit = 1;
            if (limit > 100) limit = 100;
            List<Song> all = allSongs(db);
            List<Song> hits = searchSongs(all, query);
            JSONArray arr = new JSONArray();
            for (int i = 0; i < hits.size() && i < limit; i++) {
                arr.put(hits.get(i).json(i + 1, false, false));
            }
            JSONObject r = ok();
            r.put("results", arr);
            return r;
        } catch (Throwable t) {
            return error(t.getMessage());
        } finally {
            closeDb(db);
        }
    }

    // ------------------------------------------------------------------ playback reflection

    private static Object playback(Context ctx) {
        try {
            Context app = AppCtxProvider.app();
            if (app == null) app = ctx.getApplicationContext();
            Object container = app.getClass().getMethod("getContainer").invoke(app);
            return container.getClass().getMethod("getPlayback").invoke(container);
        } catch (Throwable t) {
            Log.w(TAG, "get playback failed", t);
            return null;
        }
    }

    private static Object fieldGet(Object obj, String name) {
        if (obj == null) return null;
        try {
            Field f = obj.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(obj);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static boolean fieldSet(Object obj, String name, Object value) {
        if (obj == null) return false;
        try {
            Field f = obj.getClass().getDeclaredField(name);
            f.setAccessible(true);
            f.set(obj, value);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static Object invokeMethod(Object obj, String name, Object... args) {
        if (obj == null) return null;
        try {
            for (Method m : obj.getClass().getMethods()) {
                if (!m.getName().equals(name)) continue;
                Class<?>[] pt = m.getParameterTypes();
                if (pt.length != args.length) continue;
                boolean ok = true;
                for (int i = 0; i < pt.length; i++) {
                    if (args[i] == null) {
                        if (pt[i].isPrimitive()) { ok = false; break; }
                    } else if (!boxed(pt[i]).isInstance(args[i])) {
                        ok = false;
                        break;
                    }
                }
                if (!ok) continue;
                m.setAccessible(true);
                return m.invoke(obj, args);
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static Class<?> boxed(Class<?> c) {
        if (!c.isPrimitive()) return c;
        if (c == int.class) return Integer.class;
        if (c == long.class) return Long.class;
        if (c == float.class) return Float.class;
        if (c == double.class) return Double.class;
        if (c == boolean.class) return Boolean.class;
        if (c == short.class) return Short.class;
        if (c == byte.class) return Byte.class;
        if (c == char.class) return Character.class;
        return c;
    }

    private static Object controller(Object playback) {
        return fieldGet(playback, "controller");
    }

    private static Object ui(Object playback) {
        if (playback == null) return null;
        try {
            Object stateFlow = playback.getClass().getMethod("getState").invoke(playback);
            return stateFlow.getClass().getMethod("getValue").invoke(stateFlow);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static boolean uiBool(Object ui, String name) {
        Object v = invokeMethod(ui, name);
        return v instanceof Boolean && (Boolean) v;
    }

    private static long uiLong(Object ui, String name) {
        Object v = invokeMethod(ui, name);
        return v instanceof Number ? ((Number) v).longValue() : 0L;
    }

    private static int uiInt(Object ui, String name) {
        Object v = invokeMethod(ui, name);
        return v instanceof Number ? ((Number) v).intValue() : 0;
    }

    private static List<?> queueSongs(Object playback) {
        Object v = fieldGet(playback, "songs");
        if (v instanceof List) return (List<?>) v;
        return Collections.emptyList();
    }

    private static boolean controllerPlaying(Object c) {
        Object v = invokeMethod(c, "isPlaying");
        return v instanceof Boolean && (Boolean) v;
    }

    private static long controllerPosition(Object c) {
        Object v = invokeMethod(c, "getCurrentPosition");
        return v instanceof Number ? ((Number) v).longValue() : 0L;
    }

    private static int controllerPlaybackState(Object c) {
        Object v = invokeMethod(c, "getPlaybackState");
        return v instanceof Number ? ((Number) v).intValue() : 0;
    }

    private static int controllerCurrentIndex(Object c) {
        Object v = invokeMethod(c, "getCurrentMediaItemIndex");
        return v instanceof Number ? ((Number) v).intValue() : -1;
    }

    private static long controllerMediaCount(Object c) {
        Object v = invokeMethod(c, "getMediaItemCount");
        return v instanceof Number ? ((Number) v).longValue() : 0L;
    }

    private static long currentPlayingSongId(Context ctx) {
        try {
            Object p = playback(ctx);
            if (p == null) return 0L;
            Object ui = ui(p);
            long id = ui == null ? 0L : uiLong(ui, "getSongId");
            if (id != 0L) return id;
            Object c = controller(p);
            if (c != null) {
                int idx = controllerCurrentIndex(c);
                List<?> q = queueSongs(p);
                if (idx >= 0 && idx < q.size() && q.get(idx) instanceof SongEntity) {
                    return ((SongEntity) q.get(idx)).getId();
                }
            }
        } catch (Throwable ignored) {
        }
        return 0L;
    }

    private static Song findQueueSong(Object playback, int index) {
        List<?> q = queueSongs(playback);
        if (index >= 0 && index < q.size() && q.get(index) instanceof SongEntity) {
            return fromEntity((SongEntity) q.get(index));
        }
        return null;
    }

    private static Song currentSong(Context ctx, Object playback) {
        if (playback == null) return null;
        Object c = controller(playback);
        if (c != null) {
            int idx = controllerCurrentIndex(c);
            Song s = findQueueSong(playback, idx);
            if (s != null) return s;
        }
        Object ui = ui(playback);
        long sid = ui == null ? 0L : uiLong(ui, "getSongId");
        if (sid != 0L) {
            List<?> q = queueSongs(playback);
            for (Object o : q) {
                if (o instanceof SongEntity && ((SongEntity) o).getId() == sid) return fromEntity((SongEntity) o);
            }
            SQLiteDatabase db = openDb(ctx);
            try {
                Song s = songById(db, sid);
                if (s != null) return s;
            } finally {
                closeDb(db);
            }
        }
        return null;
    }

    private static String stateNow(Object playback, String fallback) {
        try {
            Object c = controller(playback);
            if (c != null) {
                if (controllerPlaying(c)) return "playing";
                int ps = controllerPlaybackState(c);
                if (ps == 1 || ps == 4) return "stopped"; // IDLE / ENDED
                return "paused";
            }
            Object ui = ui(playback);
            if (ui != null) return uiBool(ui, "isPlaying") ? "playing" : "paused";
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private static JSONObject playingJson(Context ctx, Object playback, Song preferred, String preferredState) {
        try {
            Song song = preferred != null ? preferred : currentSong(ctx, playback);
            if (song == null) return null;
            String state = preferredState != null ? preferredState : stateNow(playback, "paused");
            long pos = 0L;
            Object c = controller(playback);
            if (preferred == null) {
                if (c != null) pos = controllerPosition(c);
                else {
                    Object ui = ui(playback);
                    if (ui != null) pos = uiLong(ui, "getPositionMs");
                }
            }
            if (pos < 0) pos = 0;
            long dur = song.durationMs;
            if (dur <= 0 && preferred == null) {
                Object ui = ui(playback);
                if (ui != null) dur = uiLong(ui, "getDurationMs");
                if (dur <= 0 && c != null) {
                    Object d = invokeMethod(c, "getDuration");
                    if (d instanceof Number && ((Number) d).longValue() > 0) dur = ((Number) d).longValue();
                }
            }
            JSONObject o = new JSONObject();
            o.put("id", "s" + song.id);
            o.put("title", safe(song.title));
            o.put("artist", safe(song.artist));
            o.put("position_ms", pos);
            o.put("duration_ms", dur);
            o.put("state", state);
            return o;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void attachPlaying(JSONObject reply, Context ctx, Object playback, Song preferred, String preferredState) {
        try {
            JSONObject pj = playingJson(ctx, playback, preferred, preferredState);
            if (pj != null) reply.put("playing", pj);
            else reply.put("playing", JSONObject.NULL);
        } catch (Throwable ignored) {
        }
    }

    /** 反射 PlaybackManager.Pending + apply：直接替换播放队列并按指定位置开始播放。 */
    private static boolean applyQueue(Context ctx, Object playback, List<Song> songs, int startIdx,
                                      long posMs, boolean autoPlay, boolean shuffle, int repeatMode) {
        if (playback == null || songs == null || songs.isEmpty()) return false;
        try {
            if (startIdx < 0) startIdx = 0;
            if (startIdx >= songs.size()) startIdx = songs.size() - 1;
            ArrayList<SongEntity> entities = new ArrayList<>();
            for (Song s : songs) entities.add(s.entity());

            Class<?> pendingCls = null;
            for (Class<?> c : playback.getClass().getDeclaredClasses()) {
                if (c.getSimpleName().equals("Pending")) { pendingCls = c; break; }
            }
            if (pendingCls == null) throw new Exception("找不到 Pending 类");
            Constructor<?> ctor = null;
            for (Constructor<?> k : pendingCls.getDeclaredConstructors()) {
                if (k.getParameterTypes().length == 6) { ctor = k; break; }
            }
            if (ctor == null) throw new Exception("找不到 Pending 构造器");
            ctor.setAccessible(true);
            Object pending = ctor.newInstance(entities, startIdx, Math.max(0L, posMs), autoPlay, repeatMode, shuffle);

            Object c = controller(playback);
            if (c != null) {
                Method apply = null;
                for (Method m : playback.getClass().getDeclaredMethods()) {
                    if (m.getName().equals("apply") && m.getParameterTypes().length == 2) { apply = m; break; }
                }
                if (apply == null) throw new Exception("找不到 apply 方法");
                apply.setAccessible(true);
                int expected = shuffle ? 0 : startIdx;
                fieldSet(playback, "expectedIndex", Integer.valueOf(expected));
                fieldSet(playback, "queueCursor", expected);
                apply.invoke(playback, c, pending);
                Object ordered = fieldGet(playback, "songs");
                if (ordered instanceof List) fieldSet(playback, "queueOrder", ordered);
                fieldSet(playback, "activeQueueId", null);
                applySavedVolume(ctx, c);
                return true;
            } else {
                fieldSet(playback, "pending", pending);
                fieldSet(playback, "queueOrder", new ArrayList<SongEntity>(entities));
                fieldSet(playback, "activeQueueId", null);
                int expected = shuffle ? 0 : startIdx;
                fieldSet(playback, "expectedIndex", Integer.valueOf(expected));
                fieldSet(playback, "queueCursor", expected);
                playback.getClass().getMethod("connect").invoke(playback);
                scheduleVolumeAfterConnect(ctx, playback, prefs(ctx).getInt("volume", 100));
                return true;
            }
        } catch (Throwable t) {
            Log.w(TAG, "applyQueue failed", t);
            return false;
        }
    }

    private static void applySavedVolume(Context ctx, Object controller) {
        if (controller == null) return;
        int vol = prefs(ctx).getInt("volume", 100);
        if (vol < 0) vol = 0;
        if (vol > 100) vol = 100;
        try {
            Method m = null;
            for (Method k : controller.getClass().getMethods()) {
                if (k.getName().equals("setVolume") && k.getParameterTypes().length == 1) { m = k; break; }
            }
            if (m != null) {
                m.setAccessible(true);
                m.invoke(controller, Float.valueOf(vol / 100f));
            }
        } catch (Throwable ignored) {
        }
    }

    private static void scheduleVolumeAfterConnect(final Context ctx, final Object playback, final int vol) {
        final Handler h = new Handler(Looper.getMainLooper());
        final int[] tries = {0};
        Runnable r = new Runnable() {
            @Override
            public void run() {
                Object c = controller(playback);
                if (c != null) {
                    applySavedVolume(ctx, c);
                    return;
                }
                if (tries[0]++ < 12) h.postDelayed(this, 250L);
            }
        };
        h.postDelayed(r, 250L);
    }

    private static boolean resumePlayback(Context ctx, Object playback) {
        if (playback == null) return false;
        Object c = controller(playback);
        if (c != null) {
            if (controllerMediaCount(c) == 0) return false;
            if (!controllerPlaying(c)) invokeMethod(c, "play");
            return true;
        }
        List<Song> q = new ArrayList<>();
        for (Object o : queueSongs(playback)) if (o instanceof SongEntity) q.add(fromEntity((SongEntity) o));
        if (q.isEmpty()) return false;
        Object ui = ui(playback);
        int idx = ui == null ? 0 : uiInt(ui, "getIndex");
        long pos = ui == null ? 0L : uiLong(ui, "getPositionMs");
        int repeat = ui == null ? (prefs(ctx).getBoolean("loop", false) ? 2 : 0) : uiInt(ui, "getRepeatMode");
        return applyQueue(ctx, playback, q, idx, pos, true, false, repeat);
    }

    private static boolean hasQueue(Object playback) {
        if (playback == null) return false;
        if (!queueSongs(playback).isEmpty()) return true;
        Object ui = ui(playback);
        return ui != null && uiInt(ui, "getCount") > 0;
    }

    private static JSONObject play(Context ctx, JSONObject params) {
        Object playback = playback(ctx);
        if (playback == null) return error("播放器尚未初始化");
        String mode = str(params, "mode", "");
        if ("resume".equalsIgnoreCase(mode)) {
            boolean ok = resumePlayback(ctx, playback);
            if (!ok) return error("当前没有可继续播放的队列");
            JSONObject r = ok();
            attachPlaying(r, ctx, playback, null, "playing");
            return r;
        }
        JSONArray items = params.optJSONArray("items");
        if (items == null || items.length() == 0) return error("缺少 items");
        SQLiteDatabase db = openDb(ctx);
        try {
            Playlist cur = currentPlaylist(ctx, db);
            List<Song> curSongs = playlistSongs(db, cur);
            List<Song> all = allSongs(db);
            Map<Long, Song> byId = new HashMap<>();
            for (Song s : all) byId.put(s.id, s);
            List<Song> queue = new ArrayList<>();
            for (int i = 0; i < items.length(); i++) {
                Object raw = items.opt(i);
                JSONObject item = raw instanceof JSONObject ? (JSONObject) raw : null;
                Song s = null;
                if (item != null) {
                    s = resolveItem(item, curSongs, all, byId);
                } else if (raw != null) {
                    String v = String.valueOf(raw);
                    long sid = parseSongId(v);
                    if (sid > 0) s = byId.get(sid);
                    if (s == null) {
                        List<Song> hits = searchSongs(all, v);
                        if (!hits.isEmpty()) s = hits.get(0);
                    }
                }
                if (s != null) queue.add(s);
            }
            if (queue.isEmpty()) return error("items 里没有找到可播放的歌曲");
            boolean shuffle = bool(params, "shuffle", false);
            boolean loop = bool(params, "loop", prefs(ctx).getBoolean("loop", false));
            prefs(ctx).edit().putBoolean("loop", loop).apply();
            boolean ok = applyQueue(ctx, playback, queue, 0, 0L, true, shuffle, loop ? 2 : 0);
            if (!ok) return error("建立播放队列失败");
            Song target = queue.get(0);
            JSONObject r = ok();
            attachPlaying(r, ctx, playback, target, "playing");
            return r;
        } finally {
            closeDb(db);
        }
    }

    private static Song resolveItem(JSONObject item, List<Song> curSongs, List<Song> all, Map<Long, Song> byId) {
        String idv = str(item, "id", "");
        if (idv.length() > 0) {
            long sid = parseSongId(idv);
            if (sid > 0 && byId != null && byId.containsKey(sid)) return byId.get(sid);
            if (sid > 0) {
                for (Song s : all) if (s.id == sid) return s;
            }
        }
        String file = str(item, "file", "");
        String title = str(item, "title", "");
        String artist = str(item, "artist", "");
        if (file.length() > 0) {
            String fb = baseName(file).toLowerCase(Locale.ROOT);
            for (Song s : all) if (s.path.equalsIgnoreCase(file)) return s;
            for (Song s : all) if (s.baseName().equalsIgnoreCase(fb)) return s;
            for (Song s : all) if (s.path.toLowerCase(Locale.ROOT).endsWith("/" + fb)) return s;
        }
        int idx = integer(item, "index", -1);
        if (idx >= 1 && idx <= curSongs.size()) {
            Song s = curSongs.get(idx - 1);
            if (title.length() == 0 || s.title.equalsIgnoreCase(title) || s.baseName().equalsIgnoreCase(baseName(file))) return s;
        }
        if (title.length() > 0) {
            String q = (artist + " " + title).trim();
            for (Song s : all) if (s.title.equalsIgnoreCase(title) && (artist.length() == 0 || s.artist.equalsIgnoreCase(artist))) return s;
            for (Song s : all) if (s.title.contains(title) || s.baseName().equalsIgnoreCase(title)) return s;
            List<Song> hits = searchSongs(all, q);
            if (!hits.isEmpty()) return hits.get(0);
        }
        if (file.length() > 0) {
            List<Song> hits = searchSongs(all, baseName(file));
            if (!hits.isEmpty()) return hits.get(0);
        }
        return null;
    }

    private static JSONObject playSong(Context ctx, JSONObject params) {
        Object playback = playback(ctx);
        if (playback == null) return error("播放器尚未初始化");
        SQLiteDatabase db = openDb(ctx);
        try {
            List<Song> all = allSongs(db);
            Song target = null;
            String idv = str(params, "id", "");
            if (idv.length() > 0) {
                long sid = parseSongId(idv);
                for (Song s : all) if (s.id == sid) { target = s; break; }
                if (target == null) return error("找不到曲目：" + idv);
            } else {
                String q = str(params, "query", str(params, "q", ""));
                if (q.length() == 0) return error("缺少 id 或 query");
                List<Song> hits = searchSongs(all, q);
                if (hits.isEmpty()) return error("没有找到匹配歌曲：" + q);
                target = hits.get(0);
            }
            Playlist cur = currentPlaylist(ctx, db);
            List<Song> curSongs = playlistSongs(db, cur);
            List<Song> queue = curSongs;
            int start = -1;
            for (int i = 0; i < curSongs.size(); i++) if (curSongs.get(i).id == target.id) { start = i; break; }
            if (start < 0) {
                queue = all;
                for (int i = 0; i < all.size(); i++) if (all.get(i).id == target.id) { start = i; break; }
            }
            if (queue.isEmpty() || start < 0) {
                queue = new ArrayList<>();
                queue.add(target);
                start = 0;
            }
            boolean loop = bool(params, "loop", prefs(ctx).getBoolean("loop", false));
            prefs(ctx).edit().putBoolean("loop", loop).apply();
            boolean ok = applyQueue(ctx, playback, queue, start, 0L, true, false, loop ? 2 : 0);
            if (!ok) return error("建立播放队列失败");
            JSONObject r = ok();
            attachPlaying(r, ctx, playback, target, "playing");
            return r;
        } finally {
            closeDb(db);
        }
    }

    private static JSONObject pause(Context ctx) {
        Object playback = playback(ctx);
        if (playback == null) return error("播放器尚未初始化");
        Object c = controller(playback);
        if (c != null) invokeMethod(c, "pause");
        JSONObject r = ok();
        attachPlaying(r, ctx, playback, null, "paused");
        return r;
    }

    private static JSONObject resume(Context ctx) {
        Object playback = playback(ctx);
        if (playback == null) return error("播放器尚未初始化");
        if (!resumePlayback(ctx, playback)) return error("当前没有可继续播放的队列");
        JSONObject r = ok();
        attachPlaying(r, ctx, playback, null, "playing");
        return r;
    }

    private static JSONObject toggle(Context ctx) {
        Object playback = playback(ctx);
        if (playback == null) return error("播放器尚未初始化");
        Object c = controller(playback);
        String state;
        if (c != null) {
            boolean playing = controllerPlaying(c);
            if (playing) {
                invokeMethod(c, "pause");
                state = "paused";
            } else {
                invokeMethod(c, "play");
                state = "playing";
            }
        } else if (hasQueue(playback)) {
            if (!resumePlayback(ctx, playback)) return error("继续播放失败");
            state = "playing";
        } else {
            try { playback.getClass().getMethod("connect").invoke(playback); } catch (Throwable ignored) { }
            state = "paused";
        }
        JSONObject r = ok();
        attachPlaying(r, ctx, playback, null, state);
        return r;
    }

    private static JSONObject stop(Context ctx) {
        Object playback = playback(ctx);
        if (playback == null) return error("播放器尚未初始化");
        Object c = controller(playback);
        if (c != null) invokeMethod(c, "stop");
        JSONObject r = ok();
        attachPlaying(r, ctx, playback, null, "stopped");
        return r;
    }

    private static JSONObject next(Context ctx, boolean forward) {
        Object playback = playback(ctx);
        if (playback == null) return error("播放器尚未初始化");
        Object c = controller(playback);
        if (c == null) return error("当前没有已连接的播放队列");
        if (forward) invokeMethod(c, "seekToNextMediaItem");
        else invokeMethod(c, "seekToPreviousMediaItem");
        JSONObject r = ok();
        attachPlaying(r, ctx, playback, null, stateNow(playback, "paused"));
        return r;
    }

    private static JSONObject seek(Context ctx, JSONObject params) {
        Object playback = playback(ctx);
        if (playback == null) return error("播放器尚未初始化");
        Object c = controller(playback);
        if (c == null) return error("当前没有已连接的播放队列");
        if (params != null && params.has("to_ms")) {
            long to = lng(params, "to_ms", 0L);
            if (to < 0) to = 0;
            invokeMethod(c, "seekTo", Long.valueOf(to));
        } else {
            long delta = lng(params, "delta_ms", 0L);
            long cur = controllerPosition(c);
            long to = cur + delta;
            if (to < 0) to = 0;
            invokeMethod(c, "seekTo", Long.valueOf(to));
        }
        JSONObject r = ok();
        attachPlaying(r, ctx, playback, null, stateNow(playback, "paused"));
        return r;
    }

    private static JSONObject volume(Context ctx, JSONObject params) {
        Object playback = playback(ctx);
        int cur = prefs(ctx).getInt("volume", 100);
        int target;
        if (params != null && params.has("value")) {
            target = integer(params, "value", cur);
        } else if (params != null && params.has("delta")) {
            target = cur + integer(params, "delta", 0);
        } else {
            return error("缺少 value 或 delta");
        }
        if (target < 0) target = 0;
        if (target > 100) target = 100;
        prefs(ctx).edit().putInt("volume", target).apply();
        Object c = controller(playback);
        if (c != null) {
            invokeMethod(c, "setVolume", Float.valueOf(target / 100f));
        } else if (playback != null) {
            try { playback.getClass().getMethod("connect").invoke(playback); } catch (Throwable ignored) { }
            scheduleVolumeAfterConnect(ctx, playback, target);
        }
        JSONObject r = ok();
        try { r.put("volume", target); } catch (Throwable ignored) { }
        return r;
    }

    private static JSONObject loop(Context ctx, JSONObject params) {
        boolean enabled = bool(params, "enabled", false);
        prefs(ctx).edit().putBoolean("loop", enabled).apply();
        Object playback = playback(ctx);
        Object c = controller(playback);
        if (c != null) {
            // Media3 Player.REPEAT_MODE_OFF = 0, REPEAT_MODE_ALL = 2
            invokeMethod(c, "setRepeatMode", Integer.valueOf(enabled ? 2 : 0));
        }
        return ok();
    }

    private static JSONObject whoami(Context ctx) {
        Object playback = playback(ctx);
        if (playback == null) {
            JSONObject r = ok();
            try { r.put("playing", JSONObject.NULL); } catch (Throwable ignored) { }
            return r;
        }
        Song song = currentSong(ctx, playback);
        if (song == null) {
            JSONObject r = ok();
            try { r.put("playing", JSONObject.NULL); } catch (Throwable ignored) { }
            return r;
        }
        JSONObject r = ok();
        attachPlaying(r, ctx, playback, null, stateNow(playback, "paused"));
        return r;
    }

    // ------------------------------------------------------------------ util for ids

    private static long parseSongId(String s) {
        if (s == null) return -1L;
        String t = s.trim();
        if (t.toLowerCase(Locale.ROOT).startsWith("id:")) t = t.substring(3);
        if (t.startsWith("s") || t.startsWith("S")) {
            if (t.length() > 1 && Character.isDigit(t.charAt(1))) t = t.substring(1);
        }
        return parseLong(t, -1L);
    }

    private static long parseLong(String s, long def) {
        try { return Long.parseLong(s.trim()); } catch (Throwable ignored) { return def; }
    }

    private static String baseName(String path) {
        if (path == null) return "";
        String p = path.replace('\\', '/');
        int i = p.lastIndexOf('/');
        return i >= 0 ? p.substring(i + 1) : p;
    }

    // ------------------------------------------------------------------ ffmpeg probe / formats / convert

    private static final class InputRef {
        File file;
        boolean temp;
        String display;
    }

    private static InputRef resolveInput(Context ctx, String input, List<Song> current, List<Song> all) throws Exception {
        if (input == null || input.trim().length() == 0) throw new Exception("缺少 input");
        final String raw = input.trim();
        InputRef ref = new InputRef();
        ref.display = baseName(raw);
        if (raw.startsWith("content://")) {
            Uri uri = Uri.parse(raw);
            String ext = ".bin";
            String up = uri.getPath();
            if (up != null) {
                int dot = up.lastIndexOf('.');
                if (dot >= 0 && dot < up.length() - 1) ext = up.substring(dot);
            }
            File tmp = new File(ctx.getCacheDir(), "term_in_" + System.nanoTime() + ext);
            InputStream in = ctx.getContentResolver().openInputStream(uri);
            if (in == null) throw new Exception("无法读取内容：" + raw);
            try (OutputStream out = new FileOutputStream(tmp)) {
                byte[] buf = new byte[16384];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            } finally {
                try { in.close(); } catch (Throwable ignored) { }
            }
            ref.file = tmp;
            ref.temp = true;
            return ref;
        }
        if (raw.startsWith("file://")) {
            String p = Uri.parse(raw).getPath();
            if (p != null && new File(p).isFile()) {
                ref.file = new File(p);
                ref.display = ref.file.getName();
                return ref;
            }
        }
        File direct = new File(raw);
        if (direct.isFile()) {
            ref.file = direct;
            ref.display = direct.getName();
            return ref;
        }
        long sid = parseSongId(raw);
        if (sid > 0) {
            for (Song s : all) if (s.id == sid) return songFile(s);
            for (Song s : current) if (s.id == sid) return songFile(s);
        }
        String q = raw.toLowerCase(Locale.ROOT);
        String qbase = baseName(raw).toLowerCase(Locale.ROOT);
        // 1. exact path / basename / title in current playlist, then all songs
        List<List<Song>> groups = new ArrayList<>();
        if (current != null) groups.add(current);
        if (all != null) groups.add(all);
        for (List<Song> list : groups) {
            for (Song s : list) {
                if (s.path.equalsIgnoreCase(raw) || s.baseName().equalsIgnoreCase(qbase) || s.title.equalsIgnoreCase(raw)) {
                    return songFile(s);
                }
            }
        }
        // 2. contains in current then all
        for (List<Song> list : groups) {
            for (Song s : list) {
                String title = s.title.toLowerCase(Locale.ROOT);
                String base = s.baseName().toLowerCase(Locale.ROOT);
                if (title.contains(q) || base.contains(qbase) || s.path.toLowerCase(Locale.ROOT).contains(q)) {
                    return songFile(s);
                }
            }
        }
        throw new Exception("找不到音频文件：" + raw);
    }

    private static InputRef songFile(Song s) throws Exception {
        if (s == null) throw new Exception("找不到歌曲");
        if (s.path == null || s.path.length() == 0) throw new Exception("歌曲没有本地路径：" + s.title);
        File f = new File(s.path);
        if (!f.isFile()) throw new Exception("文件不存在：" + s.path);
        InputRef ref = new InputRef();
        ref.file = f;
        ref.display = f.getName();
        return ref;
    }

    private static void deleteTemp(InputRef ref) {
        if (ref != null && ref.temp && ref.file != null) {
            try { ref.file.delete(); } catch (Throwable ignored) { }
        }
    }

    private static void initFfmpeg() {
        try { FFmpegKitConfig.setLogLevel(Level.AV_LOG_ERROR); } catch (Throwable ignored) { }
    }

    private static JSONObject ffmpegFormats() {
        JSONObject r = ok();
        try {
            JSONArray arr = new JSONArray();
            String[] fmts = {"mp3", "aac", "m4a", "ogg", "opus", "wav", "flac", "aiff", "amr", "wma"};
            for (String f : fmts) arr.put(f);
            r.put("formats", arr);
        } catch (Throwable ignored) { }
        return r;
    }

    private static String firstTag(JSONObject tags, String... keys) {
        if (tags == null) return null;
        for (String k : keys) {
            if (tags.has(k)) {
                String v = tags.optString(k, "");
                if (v != null && v.length() > 0 && !"null".equals(v)) return v;
            }
            String up = k.toUpperCase(Locale.ROOT);
            if (tags.has(up)) {
                String v = tags.optString(up, "");
                if (v != null && v.length() > 0 && !"null".equals(v)) return v;
            }
        }
        // case-insensitive scan
        java.util.Iterator<String> it = tags.keys();
        while (it.hasNext()) {
            String key = it.next();
            for (String k : keys) {
                if (key.equalsIgnoreCase(k)) {
                    String v = tags.optString(key, "");
                    if (v != null && v.length() > 0 && !"null".equals(v)) return v;
                }
            }
        }
        return null;
    }

    private static JSONObject probeInfo(Context ctx, File file, String display, Song fallback) throws Exception {
        initFfmpeg();
        MediaInformation mi = null;
        try {
            MediaInformationSession ms = FFprobeKit.getMediaInformation(file.getAbsolutePath());
            if (ms != null) mi = ms.getMediaInformation();
        } catch (Throwable ignored) {
        }
        JSONObject info = new JSONObject();
        if (mi != null) {
            String fmt = safe(mi.getFormat());
            if (fmt.contains(",")) fmt = fmt.substring(0, fmt.indexOf(','));
            if ("mov".equalsIgnoreCase(fmt) || "mp4".equalsIgnoreCase(fmt)) {
                String lower = file.getName().toLowerCase(Locale.ROOT);
                if (lower.endsWith(".m4a") || lower.endsWith(".aac")) fmt = "m4a";
            }
            info.put("file", display != null && display.length() > 0 ? display : file.getName());
            info.put("format", fmt);
            try { info.put("duration_ms", Math.round(Double.parseDouble(safe(mi.getDuration())) * 1000.0)); } catch (Throwable ignored) { }
            try {
                long br = Math.round(Double.parseDouble(safe(mi.getBitrate())));
                if (br > 0) info.put("bitrate", (br >= 1000 ? String.valueOf(Math.round(br / 1000.0)) : "0") + " kb/s");
            } catch (Throwable ignored) { }
            try { info.put("size_bytes", Long.parseLong(safe(mi.getSize()))); } catch (Throwable ignored) { }
            List<StreamInformation> streams = mi.getStreams();
            if (streams != null) {
                for (StreamInformation st : streams) {
                    if (st != null && "audio".equalsIgnoreCase(safe(st.getType()))) {
                        if (st.getCodec() != null) info.put("codec", st.getCodec());
                        try { if (st.getSampleRate() != null) info.put("sample_rate", Long.parseLong(st.getSampleRate().trim())); } catch (Throwable ignored) { }
                        try {
                            Long ch = st.getNumberProperty("channels");
                            if (ch != null) info.put("channels", ch.intValue());
                        } catch (Throwable ignored) { }
                        break;
                    }
                }
            }
            JSONObject tags = mi.getTags();
            String t = firstTag(tags, "title");
            String a = firstTag(tags, "artist");
            String al = firstTag(tags, "album");
            if (t != null) info.put("title", t);
            if (a != null) info.put("artist", a);
            if (al != null) info.put("album", al);
        } else {
            // fallback: raw ffprobe JSON output
            FFprobeSession s = FFprobeKit.executeWithArguments(new String[]{"-v", "error", "-print_format", "json", "-show_format", "-show_streams", file.getAbsolutePath()});
            if (s == null || !ReturnCode.isSuccess(s.getReturnCode())) throw new Exception("探测失败：" + (s == null ? "无结果" : tail(s.getOutput())));
            JSONObject root = new JSONObject(s.getOutput());
            JSONObject format = root.optJSONObject("format");
            info.put("file", display != null && display.length() > 0 ? display : file.getName());
            if (format != null) {
                String fmt = format.optString("format_name", "");
                if (fmt.contains(",")) fmt = fmt.substring(0, fmt.indexOf(','));
                info.put("format", fmt);
                try { info.put("duration_ms", Math.round(Double.parseDouble(format.optString("duration", "0")) * 1000.0)); } catch (Throwable ignored) { }
                try { info.put("size_bytes", Long.parseLong(format.optString("size", "0"))); } catch (Throwable ignored) { }
                try {
                    long br = Math.round(Double.parseDouble(format.optString("bit_rate", "0")));
                    if (br > 0) info.put("bitrate", Math.round(br / 1000.0) + " kb/s");
                } catch (Throwable ignored) { }
                JSONObject tags = format.optJSONObject("tags");
                String t = firstTag(tags, "title");
                String a = firstTag(tags, "artist");
                String al = firstTag(tags, "album");
                if (t != null) info.put("title", t);
                if (a != null) info.put("artist", a);
                if (al != null) info.put("album", al);
            }
            JSONArray streams = root.optJSONArray("streams");
            if (streams != null) {
                for (int i = 0; i < streams.length(); i++) {
                    JSONObject st = streams.optJSONObject(i);
                    if (st == null || !"audio".equalsIgnoreCase(st.optString("codec_type", ""))) continue;
                    if (st.has("codec_name")) info.put("codec", st.optString("codec_name"));
                    try { if (st.has("sample_rate")) info.put("sample_rate", Long.parseLong(st.optString("sample_rate"))); } catch (Throwable ignored) { }
                    if (st.has("channels")) info.put("channels", st.optInt("channels"));
                    break;
                }
            }
        }
        if (fallback != null) {
            if (!info.has("title") && fallback.title.length() > 0) info.put("title", fallback.title);
            if (!info.has("artist") && fallback.artist.length() > 0) info.put("artist", fallback.artist);
            if (!info.has("album") && fallback.album.length() > 0) info.put("album", fallback.album);
            if (!info.has("duration_ms") && fallback.durationMs > 0) info.put("duration_ms", fallback.durationMs);
        }
        if (!info.has("file")) info.put("file", file.getName());
        return info;
    }

    private static String tail(String s) {
        if (s == null) return "";
        String t = s.trim();
        int nl = t.lastIndexOf('\n');
        if (nl >= 0) t = t.substring(nl + 1);
        return t.length() > 300 ? t.substring(t.length() - 300) : t;
    }

    private static JSONObject ffmpegProbe(Context ctx, JSONObject params) {
        SQLiteDatabase db = openDb(ctx);
        InputRef ref = null;
        try {
            String input = str(params, "input", "");
            List<Song> cur = playlistSongs(db, currentPlaylist(ctx, db));
            List<Song> all = allSongs(db);
            ref = resolveInput(ctx, input, cur, all);
            Song fallback = null;
            // use matching library metadata to enrich tags
            for (Song s : all) if (s.path.equals(ref.file.getAbsolutePath()) || s.baseName().equalsIgnoreCase(ref.file.getName())) { fallback = s; break; }
            JSONObject info = probeInfo(ctx, ref.file, ref.display, fallback);
            JSONObject r = ok();
            r.put("info", info);
            return r;
        } catch (Throwable t) {
            return error(t.getMessage() == null ? "探测失败" : t.getMessage());
        } finally {
            deleteTemp(ref);
            closeDb(db);
        }
    }

    private static final class FfJob {
        String id;
        volatile String state = "running";
        volatile int progress = 0;
        volatile String output = "";
        volatile String error;
        volatile long startedMs = System.currentTimeMillis();
        volatile long elapsedMs = 0L;
        File tempInput;
        File outFile;
        long totalMs;
    }

    private static final AtomicLong FF_PREFIX = new AtomicLong(0);

    private static File outputDir(Context ctx) {
        try {
            File dl = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            if (dl != null && (dl.isDirectory() || dl.mkdirs()) && dl.canWrite()) return dl;
        } catch (Throwable ignored) {
        }
        try {
            File ext = ctx.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
            if (ext != null && (ext.isDirectory() || ext.mkdirs())) return ext;
        } catch (Throwable ignored) {
        }
        File f = new File(ctx.getFilesDir(), "ffmpeg");
        if (!f.exists()) f.mkdirs();
        return f;
    }

    private static String sanitizeFormat(String fmt) {
        if (fmt == null) return "";
        String f = fmt.trim().toLowerCase(Locale.ROOT);
        if (f.startsWith(".")) f = f.substring(1);
        if (f.equals("mp4")) f = "m4a";
        if (!f.matches("[a-z0-9]{1,8}")) return "";
        return f;
    }

    private static String defaultCodec(String fmt) {
        if (fmt == null) return "";
        switch (fmt) {
            case "mp3": return "libmp3lame";
            case "aac": return "aac";
            case "m4a": return "aac";
            case "ogg": return "libvorbis";
            case "opus": return "libopus";
            case "flac": return "flac";
            case "wav": return "pcm_s16le";
            case "aiff": return "pcm_s16be";
            case "amr": return "libopencore_amrnb";
            case "wma": return "wmav2";
            default: return "";
        }
    }

    private static String fmtSeconds(double sec) {
        if (sec < 0) sec = 0;
        return String.format(Locale.US, "%.3f", sec);
    }

    private static File resolveOutputFile(Context ctx, String rawOutput, String fmt, boolean overwrite) throws Exception {
        File base = outputDir(ctx);
        String basePath = base.getCanonicalPath();
        String name = rawOutput == null ? "" : rawOutput.trim();
        if (name.length() == 0) {
            name = "cyril_" + System.currentTimeMillis() + (fmt.length() > 0 ? "." + fmt : "");
        }
        name = name.replace('\\', '/');
        if (name.contains("..")) throw new Exception("输出路径不能包含 ..");
        File out;
        if (name.startsWith("/")) {
            out = new File(name).getCanonicalFile();
            String p = out.getPath();
            if (!p.equals(basePath) && !p.startsWith(basePath + File.separator)) {
                throw new Exception("输出路径只能位于下载目录：" + basePath);
            }
        } else {
            out = new File(base, name).getCanonicalFile();
            String p = out.getPath();
            if (!p.startsWith(basePath + File.separator)) throw new Exception("输出路径越界");
        }
        if (fmt.length() > 0) {
            String nm = out.getName();
            int dot = nm.lastIndexOf('.');
            if (dot < 0) out = new File(out.getParentFile(), nm + "." + fmt);
        }
        File parent = out.getParentFile();
        if (parent != null && !parent.exists()) parent.mkdirs();
        if (!overwrite) out = uniqueFile(out);
        return out;
    }

    private static File uniqueFile(File f) {
        if (!f.exists()) return f;
        String name = f.getName();
        String stem = name;
        String ext = "";
        int dot = name.lastIndexOf('.');
        if (dot > 0) {
            stem = name.substring(0, dot);
            ext = name.substring(dot);
        }
        for (int i = 1; i < 10000; i++) {
            File n = new File(f.getParentFile(), stem + "_" + i + ext);
            if (!n.exists()) return n;
        }
        return new File(f.getParentFile(), stem + "_" + System.currentTimeMillis() + ext);
    }

    private static JSONObject ffmpegConvert(Context ctx, JSONObject params) {
        SQLiteDatabase db = openDb(ctx);
        InputRef ref = null;
        try {
            initFfmpeg();
            String input = str(params, "input", "");
            String rawOutput = str(params, "output", "");
            String fmt = sanitizeFormat(str(params, "format", ""));
            if (fmt.length() == 0) {
                int dot = rawOutput.lastIndexOf('.');
                if (dot >= 0 && dot < rawOutput.length() - 1) fmt = sanitizeFormat(rawOutput.substring(dot + 1));
            }
            if (fmt.length() == 0) return error("缺少 format 或输出扩展名");

            List<Song> cur = playlistSongs(db, currentPlaylist(ctx, db));
            List<Song> all = allSongs(db);
            ref = resolveInput(ctx, input, cur, all);

            String codec = str(params, "codec", "");
            long ssMs = lng(params, "ss_ms", -1L);
            long tMs = lng(params, "t_ms", -1L);
            int ar = integer(params, "ar", 0);
            int ac = integer(params, "ac", 0);
            String bitrate = str(params, "bitrate", "");
            boolean overwrite = bool(params, "overwrite", false);
            boolean extractAudio = bool(params, "extract_audio", false);

            File out = resolveOutputFile(ctx, rawOutput, fmt, overwrite);
            if (out.exists() && overwrite) {
                try { out.delete(); } catch (Throwable ignored) { }
            }

            // 探测总时长用于计算进度（尽量不拖延广播响应）
            long totalMs = 0L;
            if (tMs > 0) totalMs = tMs;
            try {
                JSONObject info = probeInfo(ctx, ref.file, null, null);
                if (info.has("duration_ms")) {
                    long d = info.optLong("duration_ms", 0L);
                    if (d > 0) {
                        if (ssMs > 0) d = Math.max(0L, d - ssMs);
                        if (tMs > 0) d = Math.min(d, tMs);
                        totalMs = d;
                    }
                }
            } catch (Throwable ignored) {
            }

            List<String> args = new ArrayList<>();
            args.add("-y");
            args.add("-hide_banner");
            args.add("-v");
            args.add("error");
            if (ssMs > 0) {
                args.add("-ss");
                args.add(fmtSeconds(ssMs / 1000.0));
            }
            args.add("-i");
            args.add(ref.file.getAbsolutePath());
            if (tMs > 0) {
                args.add("-t");
                args.add(fmtSeconds(tMs / 1000.0));
            }
            if (extractAudio) args.add("-vn");
            String useCodec = codec.length() > 0 ? codec : defaultCodec(fmt);
            if (useCodec.length() > 0) {
                args.add("-c:a");
                args.add(useCodec);
            }
            if (ar > 0) {
                args.add("-ar");
                args.add(String.valueOf(ar));
            }
            if (ac > 0) {
                args.add("-ac");
                args.add(String.valueOf(ac));
            }
            if (bitrate.length() > 0) {
                String br = bitrate;
                if (br.matches("\\d+")) br = br + "k";
                args.add("-b:a");
                args.add(br);
            }
            JSONArray extra = params.optJSONArray("extra_args");
            if (extra != null) {
                for (int i = 0; i < extra.length(); i++) {
                    String a = extra.optString(i, "");
                    if (a == null || a.length() == 0 || a.indexOf('\0') >= 0) continue;
                    args.add(a);
                }
            }
            args.add(out.getAbsolutePath());

            final FfJob job = new FfJob();
            job.id = "ff-" + System.currentTimeMillis() + "-" + JOB_SEQ.getAndIncrement();
            job.tempInput = ref.temp ? ref.file : null;
            job.outFile = out;
            job.totalMs = totalMs;
            cleanupJobs();
            JOBS.put(job.id, job);
            ref = null; // ownership transferred to job

            final long[] lastProgress = {0};
            FFmpegKit.executeWithArgumentsAsync(args.toArray(new String[0]),
                    new com.arthenica.ffmpegkit.FFmpegSessionCompleteCallback() {
                        @Override
                        public void apply(FFmpegSession session) {
                            job.elapsedMs = Math.max(0L, System.currentTimeMillis() - job.startedMs);
                            try {
                                boolean success = session != null && ReturnCode.isSuccess(session.getReturnCode());
                                if (success) {
                                    if (job.outFile != null && job.outFile.exists() && job.outFile.length() > 0) {
                                        job.output = job.outFile.getAbsolutePath();
                                        job.progress = 100;
                                        job.state = "done";
                                    } else {
                                        job.error = "转码完成但没有生成输出文件";
                                        job.state = "error";
                                        if (job.outFile != null) try { job.outFile.delete(); } catch (Throwable ignored) { }
                                    }
                                } else {
                                    String msg = session == null ? "FFmpeg 会话为空" : tail(session.getOutput());
                                    if (msg == null || msg.length() == 0) msg = session == null ? "转码失败" : ("转码失败：" + String.valueOf(session.getFailStackTrace()));
                                    job.error = msg;
                                    job.state = "error";
                                    if (job.outFile != null) try { job.outFile.delete(); } catch (Throwable ignored) { }
                                }
                            } catch (Throwable t) {
                                job.error = String.valueOf(t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage());
                                job.state = "error";
                            } finally {
                                if (job.tempInput != null) try { job.tempInput.delete(); } catch (Throwable ignored) { }
                            }
                        }
                    }, (com.arthenica.ffmpegkit.LogCallback) null, new com.arthenica.ffmpegkit.StatisticsCallback() {
                        @Override
                        public void apply(Statistics statistics) {
                            try {
                                if (statistics == null || "done".equals(job.state) || "error".equals(job.state)) return;
                                if (job.totalMs > 0) {
                                    long posMs = Math.round(statistics.getTime() * 1000.0);
                                    int p = (int) Math.max(0L, Math.min(99L, posMs * 100L / job.totalMs));
                                    if (p >= job.progress) {
                                        job.progress = p;
                                        lastProgress[0] = p;
                                    }
                                }
                            } catch (Throwable ignored) {
                            }
                        }
                    });
            JSONObject r = ok();
            r.put("job", job.id);
            r.put("status", "running");
            return r;
        } catch (Throwable t) {
            deleteTemp(ref);
            return error(t.getMessage() == null ? "转码启动失败" : t.getMessage());
        } finally {
            closeDb(db);
        }
    }

    private static void cleanupJobs() {
        try {
            long now = System.currentTimeMillis();
            synchronized (JOBS) {
                List<String> drop = new ArrayList<>();
                for (Map.Entry<String, FfJob> e : JOBS.entrySet()) {
                    FfJob j = e.getValue();
                    if (j != null && !"running".equals(j.state) && now - j.startedMs > 30 * 60 * 1000L) drop.add(e.getKey());
                }
                for (String k : drop) JOBS.remove(k);
                while (JOBS.size() > 100) {
                    String first = null;
                    for (Map.Entry<String, FfJob> e : JOBS.entrySet()) {
                        if (e.getValue() != null && !"running".equals(e.getValue().state)) { first = e.getKey(); break; }
                    }
                    if (first == null) first = JOBS.keySet().iterator().next();
                    JOBS.remove(first);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static JSONObject ffmpegJob(JSONObject params) {
        String id = str(params, "job", "");
        if (id.length() == 0) return error("缺少 job");
        FfJob job = JOBS.get(id);
        if (job == null) return error("没有这个任务：" + id);
        JSONObject r = new JSONObject();
        try {
            if ("done".equals(job.state)) {
                r.put("ok", true);
                r.put("done", true);
                r.put("progress", 100);
                r.put("output", job.output);
                r.put("elapsed_ms", job.elapsedMs);
                return r;
            }
            if ("error".equals(job.state)) {
                r.put("ok", false);
                r.put("status", "error");
                r.put("error", job.error == null ? "转码失败" : job.error);
                return r;
            }
            r.put("ok", true);
            r.put("status", "running");
            r.put("progress", Math.max(0, Math.min(99, job.progress)));
            return r;
        } catch (Throwable t) {
            return error(t.getMessage());
        }
    }
}