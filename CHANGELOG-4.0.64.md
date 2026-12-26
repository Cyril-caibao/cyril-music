# CyrilMusic 4.0.64 — 修复播放页音频可视化不占位/不可见

## 根因与修复
- 4.0.63 的 `AndroidView` 只传了 `fillMaxWidth()`，高度完全依赖子 View 的 `onMeasure`；在 Compose `AndroidViewHolder` 的 wrap-content 测量链里实测没有占到高度，导致可视化条（包括未授权提示、待机频谱、状态文字）整体被折叠为 0，看起来“授权后仍然没有可视化”。
- 4.0.64 在播放页 `NowPlayingScreenKt` 中给 `AndroidView` 显式加 `height`：
  - 音频可视化模式 ≠ 关闭：**强制 64dp 高度**；
  - 关闭：强制 0dp 高度（不占播放页空间）。
  - 高度在组合时读取 `CyrVisualizerPrefs.getMode()`，从设置返回/播放状态刷新时自动更新。
- `CyrVisualizerView` 高度同步为 64dp，胶囊底色提高到 `0x24FFFFFF`，在任意专辑背景上都可见。

## 保留 4.0.63 的修复
- 设置弹窗改为自建 RadioGroup（关闭 / 绿到红渐变 / 浅蓝到深蓝渐变），三项必定可见。
- 进入播放页未授权时自动申请 `RECORD_AUDIO`；设置切到渐变模式也会申请；拒绝后点击可视化条可再次申请。
- 授权后始终绘制：半透明胶囊底 + 48 根渐变圆角柱；未收到真实波形时轻微待机动效，收到波形后随音频跳动；绑定失败显示「频谱未连接，点击重试」，已绑定无波形显示「等待音频波形，点击重试」。
- 优先绑定 `AudioFx.sessionId`，失败回退系统全局输出会话 `Visualizer(0)`（`MODIFY_AUDIO_SETTINGS` 普通权限）。

## 兼容性
- 未改动剖析页、CYL 编解码、CUE、SEEKTABLE、FLAC、多声道、全景声与降噪。

版本：versionCode 141 / versionName 3.63-ai-4.0.64