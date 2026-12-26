# CyrilMusic 4.0.68 — 可视化电平透明度调节 · 修复频谱比音乐快

## 1. 设置 → 音频可视化：新增「电平透明度」调节
- 在设置页「界面 → 音频可视化」弹窗中，除「关闭 / 绿到红渐变 / 浅蓝到深蓝渐变」外新增 **电平透明度 SeekBar**：
  - 范围 0%–100%，默认 100%（完全不透明，保持 4.0.67 的外观）；
  - 100% 完全不透明，数值越低越透明，0% 完全透明；
  - 拖动时实时作用于底部频谱（`Paint.setAlpha(alphaPercent * 255 / 100)`），无需重启或重进播放页；
  - 保存到 `cyril_playback_visualizer` 的 `alpha` 键，`CyrVisualizerPrefs.getAlpha/setAlpha` 读写并限制在 0–100。
- 弹窗内选择频谱配色不再自动关闭弹窗，方便继续调透明度；点「完成」关闭。
- 设置行副标题同步更新为「关闭 / 绿到红渐变 / 浅蓝到深蓝渐变 / 电平透明度可调」。

## 2. 修复「下方可视化仍然比实际音乐快」
- **原因**：`CyrPcmTap` 位于 ExoPlayer 音频处理链里、AudioTrack 之前。Media3 的 `DefaultAudioTrackBufferSizeProvider` 会按
  `clamp(4 × AudioTrack.getMinBufferSize, 250ms, 750ms)` 给 AudioTrack 开缓冲，ExoPlayer 会提前把这段缓冲写满；
  4.0.66/4.0.67 只延迟 70ms 取 PCM，远小于实际播放管线提前量，因此频谱明显领先于耳朵听到的声音。
- **修复**：`CyrVisualizerView` 不再写死 70ms，改为按当前输出采样率动态计算同步延迟：
  1. 复算 Media3 的 AudioTrack 缓冲时长（4 × `getMinBufferSize`，限制在 250–750ms）；
  2. 加上 `AudioManager.PROPERTY_OUTPUT_LATENCY` 设备输出延迟；
  3. 再加 25ms 写入余量，最终限制在 260–780ms；
  4. 采样率变化时自动重算，用该延迟调用 `CyrPcmBus.fillLatestDelayed` 取窗做 FFT。
- 暂停/停止/切歌时的归零与衰减逻辑保持不变；仍不需要 RECORD_AUDIO，不录音、不落盘。

## 兼容性
- 基于 4.0.67（含全页面频谱、从下到上竖向渐变、关闭 ExoPlayer 自动音频焦点/becoming-noisy 暂停）。
- 未改动 CYL 编解码、CUE 分轨、SEEKTABLE、FLAC 路径、多声道与全景声。
- 版本：versionCode 145 / versionName 3.63-ai-4.0.68。