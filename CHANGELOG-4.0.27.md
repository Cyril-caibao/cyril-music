# CyrilMusic 3.63-ai-4.0.27

## 对接 CyrilCodeZ 终端音乐控制协议 1.9.13
- 新增导出的有序广播接收器 `com.cyril.app.MusicControlReceiver`，响应 `com.cyril.music.CONTROL` 动作，命令通过 `extra: command` / `params` 传入，结果写入 `setResultData` JSON。
- 歌单与曲库：支持 `list_playlists`、`cd`、`ps`、`rm`、`search`。首次使用且没有用户歌单时自动创建可编辑的“默认列表”，另提供只读“全部歌曲”视图；歌单直接读写 `cyril_player.db`。
- 播放控制：支持 `play`（items 顺序/随机、循环）、`play_song`（id 或关键词）、`pause`、`resume`、`toggle`、`stop`、`next`、`prev`、`seek`、`volume`、`loop`、`whoami`，通过反射接入现有 `PlaybackManager`/MediaController，冷启动时经 `connect()` 的 Pending 队列自动开始播放。
- FFmpeg：支持 `ffmpeg_probe`（ffprobe 元数据）、`ffmpeg_formats`、`ffmpeg_convert`（异步转码任务、进度统计、裁剪/采样率/声道/码率/编码器/额外参数、content:// 临时文件、输出路径穿越过滤、同名自动重命名）与 `ffmpeg_job`。
- versionCode: 104
- versionName: 3.63-ai-4.0.27
