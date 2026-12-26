# CyrilMusic 4.0.66 — 底部渐变频谱重做 · 与歌曲严格同步 · 标签弹窗闪退修复 · 工具栏等分

## 1. 播放页实时频谱重做（外观 + 位置 + 同步）
- **外观**：彻底移除 4.0.65 的灰色胶囊底与细弱淡色柱；改为 **64 根全宽高饱和渐变柱**，全不透明绘制（修复 `Paint` 残留 `alpha=0x1F` 导致颜色只有 12% 亮度的问题）。
  - 绿到红渐变：`#00FF66 → #7CFF00 → #FFE600 → #FF8A00 → #FF1A00`
  - 浅蓝到深蓝渐变：`#7DF4FF → #00C6FF → #0070FF → #0033FF → #0A18C8`
- **位置**：可视化从播放页内容区移到 `PlayerApp` 最外层 Box 的底部，位于 `NowPlayingScreen` 之后、`NavigationBar` 之前合成，`fillMaxWidth + align(BottomCenter)`，高度 128dp；完全透明背景，从屏幕最底部向上生长，**显示在底部半透明导航栏的背后**并向上延伸。关闭模式仍为 0dp 不占位。
- **与歌曲严格同步（重点）**：
  - **删除 4.0.65 的待机假动画**（`idleLevel` 正弦波动）——暂停、停止、切歌间隙不再有任何“自己会动”的柱条；无实时 PCM 时目标值归零并在约 0.3~0.5 秒内衰减到平线。
  - 实时判定收紧为 `LIVE_WINDOW_MS=180ms`，防止播放停止后继续显示旧数据。
  - PCM 环形缓冲扩大到 65536 帧，新增 `fillLatestDelayed(...,70ms)`：读取 70ms 前的 PCM 做 FFT，补偿 AudioTrack 输出缓冲延迟，让频谱与实际听到的声音更贴近。
  - 傅里叶窗口提升到 2048 点（Hann 窗），64 个对数频段（约 40Hz~16kHz），暂停/静音即为零。
- 数据来源保持 4.0.65 的本地解码 PCM 直读方案（`CyrPcmTap` 挂在 ExoPlayer 音频处理链，**不需要 RECORD_AUDIO 权限**、不用系统 `Visualizer`、不录音、不落盘）。

## 2. 修复点击「标签」按钮即闪退（VerifyError）
- 根因：4.0.62 在 `TagEditorDialogKt$TagEditorDialog$3$1` 中插入「导出封面」按钮时，覆盖了方法后面仍要使用的 `v2`（源码信息字符串），导致执行到 `ComposerKt.sourceInformation(Composer, String)` 时把 `Context` 当 `String` 传入，类校验直接抛 `VerifyError`。
- 修复：改用该方法内从未使用的寄存器 `v124 / v133 / v138 / v145` 构造 `CyrCoverExportClick` 与 `CyrCoverExportLabel`，不再破坏 `v1 / v2 / v6` 等活跃寄存器。标签弹窗及「导出封面」功能恢复正常。

## 3. 播放页功能按钮行平分整行
- 「歌词 / 加歌单 / 标签 / 队列 / 播放模式 / 更多」六个按钮严格等宽（各占 1/6）：
  - 左侧 4 个按钮组权重保持 `4.0`（每个 1.0）；
  - 右侧 2 个按钮组权重由 `3.0` 改为 `2.0`（每个 1.0），组间 6dp Spacer 宽度改为 0dp。

## 兼容性
- 未改动 CYL 编解码、CUE 分轨、SEEKTABLE、FLAC 路径、多声道与全景声。
- 版本：versionCode 143 / versionName 3.63-ai-4.0.66。
