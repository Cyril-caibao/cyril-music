package com.cyril.app;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

import org.json.JSONObject;

/**
 * CyrilCodeZ 终端广播入口：com.cyril.music.CONTROL
 * 有序广播，在 onReceive 内同步 setResultData(JSON)。
 */
public class MusicControlReceiver extends BroadcastReceiver {
    private static final String TAG = "CyrMusicControl";

    @Override
    public void onReceive(Context context, Intent intent) {
        JSONObject reply;
        try {
            String command = intent == null ? null : intent.getStringExtra("command");
            JSONObject params = new JSONObject();
            try {
                String raw = intent == null ? null : intent.getStringExtra("params");
                if (raw != null && raw.trim().length() > 0) params = new JSONObject(raw);
            } catch (Throwable ignored) {
            }
            reply = MusicBridge.dispatch(context, command, params);
        } catch (Throwable t) {
            Log.w(TAG, "dispatch failed", t);
            reply = new JSONObject();
            try {
                reply.put("ok", false);
                reply.put("error", String.valueOf(t.getMessage() == null ? t.getClass().getSimpleName() : t.getMessage()));
            } catch (Throwable ignored) {
            }
        }
        try {
            setResultCode(Activity.RESULT_OK);
            setResultData(reply == null ? "{\"ok\":false,\"error\":\"empty reply\"}" : reply.toString());
        } catch (Throwable ignored) {
        }
    }
}