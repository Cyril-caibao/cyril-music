# CyrilMusic 4.0.65 — 音频可视化彻底重做（PCM 直读，无需录音权限）

## 真正原因：4.0.62~4.0.64 改错了布局分支
- 播放页 `NowPlayingScreen` 的竖屏主体实际在 `NowPlayingScreenKt$NowPlayingScreen$3$2` 这个 Compose lambda 里；
- 4.0.62~4.0.64 把 `AndroidView` 插进了 `NowPlayingScreenKt` 主函数里的另一个布局分支，竖屏播放页从未执行到那段代码，所以无论授权与否都看不到任何东西，高度也没有变化。
- 4.0.65 在真正生效的 `$3$2` 分支（`access$ProgressRow` 之后、`TransportRow` 之前）插入可视化 `AndroidView`，高度由 View 自身 `onMeasure` 控制（开启 64dp / 关闭 0dp）。

## 不再使用系统 Visualizer，也不需要录音权限
- 删除 `android.media.audiofx.Visualizer` 与所有 `RECORD_AUDIO` 权限申请逻辑；
- 参考开源项目 **Koda**（`VisualizerAudioProcessor` + `VisualizerMath`）、**Nevumi**（`VisualizerAudioProcessor` + `VisualizerPcm`）、**LISTEN.moe**（`VisualizerAudioProcessor`）的通行做法：
  - 新增 `CyrPcmTap`（Media3 `BaseAudioProcessor` 子类），挂在 `PlaybackService$FxRenderersFactory` 的音频处理器链第二个位置，把 ExoPlayer 自己解码、正准备送 AudioTrack 的 PCM 复制一份单声道采样写入 `CyrPcmBus` 环形缓冲，原样透传音频；
  - `CyrVisualizerView` 在 UI 线程从 `CyrPcmBus` 取最近 1024 帧 PCM，Hann 窗 + 基 2 FFT，映射到 48 个对数频段（约 45Hz–16kHz，峰值取每段最响 bin，dB 归一化），每 33ms 刷新一次；
  - 读取的是本应用自己解码的播放数据，不调用系统采集接口、不录音、不落盘、不触发隐私指示灯，**不需要任何权限**。
- 暂停/暂无 PCM 时显示轻柔待机动效（始终可见），播放中随真实频谱跳动。
- 保留两种渐变（绿→红 / 浅蓝→深蓝）与设置中的关闭项；设置弹窗说明改为“无需录音权限”。偏好变更时 View 监听并 `requestLayout()`，开启/关闭高度即时切换。

## 兼容性
- 未改动剖析、CYL 编解码、CUE、SEEKTABLE、FLAC、多声道、全景声与降噪。
- `PlaybackService$FxRenderersFactory` 仍保留 FxAudioProcessor 原位置与原参数，仅追加 PCM 采集器。

版本：versionCode 142 / versionName 3.63-ai-4.0.65
