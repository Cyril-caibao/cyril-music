# CyrilMusic 4.0.67 — 修复莫名暂停 · 频谱全页面显示 · 竖向渐变

## 1. 修复「音乐总是莫名暂停」
- 排查结论：App 自身调用 `pause()` 的入口只有用户主动暂停（按钮/通知/协议）、睡眠定时和连续播放错误保护；正常播放时突然暂停来自 ExoPlayer 自带的音频焦点与“耳机拔出/路由变化”（becoming noisy）自动暂停逻辑：
  - `PlaybackService` 创建 ExoPlayer 时 `setAudioAttributes(..., true)` 开启了 Media3 自动音频焦点。收到 `AUDIOFOCUS_LOSS`（永久失焦）会直接把 `playWhenReady` 置为 false，之后不会自动恢复；收到 `AUDIOFOCUS_LOSS_TRANSIENT` 则进入 `TRANSIENT_AUDIO_FOCUS_LOSS` 抑制态，若系统不补发 `AUDIOFOCUS_GAIN`（HarmonyOS 对动效音等短音的策略就是让先播音乐永久失焦且不恢复），就会表现为“没人动它自己停了”，且播放键状态可能不同步。
  - `setHandleAudioBecomingNoisy(true)` 还会在系统发出 `ACTION_AUDIO_BECOMING_NOISY`（蓝牙/有线路由抖动也可能误发）时自动暂停。
- 修复：在 `PlaybackService.smali` 中把 `setAudioAttributes(audioAttributes, false)` 与 `setHandleAudioBecomingNoisy(false)` 都改为关闭，不再让系统焦点回调/路由广播替用户暂停。
- 用户主动暂停（界面按钮、通知栏、外部协议、睡眠定时、错误保护）逻辑保持不变。

## 2. 底部频谱在播放界面所有页面显示
- 将实时频谱从「正在播放」tab 分支（`NowPlayingScreen` 之后）移到 `PlayerApp` 外层 `Box` 的公共区域：页面内容（`NowPlaying / Queue / Folders / CoverWall / Library` 五个 tab 共用）之后、`NavigationBar` 之前。
- 现在切到队列、文件夹、封面拼贴、资料库，底部频谱仍然实时显示，并继续保持在半透明导航栏背后（`fillMaxWidth + align(BottomCenter)`，透明背景，高 128dp，关闭模式 0dp）。
- 只移动挂载位置，一个实例贯穿 5 个 tab，不重复创建 View，不额外耗电；仍然只读当前播放 PCM（`CyrPcmTap/CyrPcmBus`），不需要 `RECORD_AUDIO`。

## 3. 频谱渐变改为从下到上
- `CyrVisualizerView.onDraw` 的 `LinearGradient` 由横向（左→右）改为竖向（`y: bottom → bottom-maxBarH`），底部为起始色、顶部为终止色：
  - 绿到红：底部荧光绿 → 青柠 → 亮黄 → 橙 → 顶部正红
  - 浅蓝到深蓝：底部电光浅青蓝 → 天蓝 → 亮蓝 → 深蓝 → 顶部藏蓝
- 64 根柱条仍是全不透明高饱和绘制，高度越高越能露出上层颜色。

## 兼容性
- 未改动 CYL 编解码、CUE 分轨、SEEKTABLE、FLAC 路径、多声道与全景声；仍不申请录音权限。
- 版本：versionCode 144 / versionName 3.63-ai-4.0.67。