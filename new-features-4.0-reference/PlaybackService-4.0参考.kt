package com.multitrack.app.player.playback

import android.content.Intent
import androidx.media3.common.Player
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.session.MediaSession
import androidx.media3.session.MediaSessionService

/**
 * 前台播放服务。播放器只有这一个实例：
 * 通知、锁屏、蓝牙线控、Android Auto 全部由 MediaSession 统一对外，不另写一套。
 */
class PlaybackService : MediaSessionService() {

    private var session: MediaSession? = null

    override fun onCreate() {
        super.onCreate()
        val player = ExoPlayer.Builder(this)
            // 3D 空间 / 动态 EQ 走软件 DSP：解码后的 PCM 先过 CyrilAudioProcessor
            .setRenderersFactory(CyrilRenderersFactory(this))
            .setSeekBackIncrementMs(10_000)
            .setSeekForwardIncrementMs(10_000)
            .build()
        // 音频会话号交给音效层：均衡器/低频/3D/混响都挂在同一个 session 上
        AudioFx.bindContext(this)
        AudioFx.attach(player.audioSessionId)
        player.addListener(object : Player.Listener {
            override fun onAudioSessionIdChanged(audioSessionId: Int) {
                AudioFx.attach(audioSessionId)
            }
        })
        session = MediaSession.Builder(this, player).build()
    }

    override fun onGetSession(controllerInfo: MediaSession.ControllerInfo): MediaSession? = session

    override fun onTaskRemoved(rootIntent: Intent?) {
        val player = session?.player
        if (player == null || !player.playWhenReady || player.mediaItemCount == 0) stopSelf()
    }

    override fun onDestroy() {
        session?.run {
            player.release()
            release()
        }
        session = null
        super.onDestroy()
    }

    private fun Player.releaseQuietly() = runCatching { release() }
}
