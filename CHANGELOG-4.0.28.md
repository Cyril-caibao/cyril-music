# CyrilMusic 3.63-ai-4.0.28

## 修复 FFmpeg / FFprobe 在终端里不可用
- 补齐 ffmpeg-kit 缺失的 `com.arthenica.smartexception.java.Exceptions` 兼容类（`registerRootPackage` / `getStackTraceString`）。此前 `FFmpegKitConfig` 静态初始化会抛 `NoClassDefFoundError`，导致 `ffmpeg -i`、音频探测与转码全部失败。
- 保留 4.0.27 的完整终端音乐控制协议（歌单/曲库、播放控制、FFmpeg 探测与异步转码）。
- versionCode: 105
- versionName: 3.63-ai-4.0.28
