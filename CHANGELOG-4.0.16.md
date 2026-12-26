# CyrilMusic 3.63-ai-4.0.16 变更日志

## 目标
把内部除 CYR / CYL 之外的音频解码统一交给 FFmpeg，并让专业多轨编辑器支持多声道导入、导出与逐声道电平。

## FFmpeg
- 引入 `ffmpeg-kit-full:6.0-2` 的 `classes.jar` 与 `arm64-v8a` / `armeabi-v7a` 原生库。
- 新增 `com.cyril.app.CyrFfmpeg`：
  - 非 CYR/CYL 音频统一用 FFmpeg 解码为 `44.1kHz / 16bit / WAV`，保留源声道数，不再依赖 MediaCodec / MediaExtractor。
  - 解析 WAV `fmt ` / `data` chunk，读取全部声道并生成逐声道峰值包络。
  - 保留原有左右声道到 `PcmBuffer.left/right`，其余声道以源 WAV + 包络形式缓存，避免 5.1/7.1 全量 float 长驻 Java 堆。
- 接入点：
  - `ImportAudio.import`：普通音频导入先走 FFmpeg，失败回退原解码。
  - `AudioImport.decode`：主播放器非 CYR/CYL 解码先走 FFmpeg，失败回退 MediaCodec。
  - `CyrAnalysis.read` + `AudioSpecReader.read`：剖析页优先用 FFprobe 读取容器、编解码器、采样率、位深、真实声道数、声道布局与时长。
- 打包了 FFmpegKit 的 37 个许可证资源到 `res/raw`；`AndroidManifest` 的 `extractNativeLibs` 改为 `true`，确保新增原生库在安装时被正确解压加载。

## 多声道
- 多声道音频导入不再被强行压成双声道：第 1/2 声道进入播放缓冲，第 3 声道以后保留独立数据用于电平与导出。
- `EditorState.exportTo` 接入 `CyrFfmpeg.exportProject`：
  - 工程内存在 >2 声道素材时接管导出。
  - 直接写 N 声道 WAV；FLAC / M4A 由 FFmpeg 二次编码。
  - 导出完成 / 失败通过 Toast 提示。
- 新增 `CyrChannelMeter` 多声道电平浮层：
  - 挂在专业多轨编辑器（`DspButton.attach`）。
  - 工程最大声道数 >2 时显示，按源声道顺序绘制 `L/R/C/LFE/Ls/Rs/Lb/Rb`。
  - 33ms 刷新，读取 `AudioEngine` 播放头与逐声道包络。

## 兼容与边界
- CYR / CYL 仍走原有专用解码，不进入 FFmpeg 路径。
- `AudioEngine` 的 `AudioTrack` 输出仍以立体声监听为主；多声道第 3 声道以后目前用于电平与多声道导出，不等于离散多声道监听。
- 当前无 Android 真机 / 模拟器，FFmpeg JNI 加载、5.1/7.1 导入导出、电平浮层布局需真机复核。
- versionCode `93`，versionName `3.63-ai-4.0.16`。
