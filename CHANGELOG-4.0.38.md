# CyrilMusic 3.63-ai-4.0.38

## 多声道创建扩展到 3–8 声道 + 自由逐声道编辑

### 3–8 声道创建 / 转换
- 「效果 → 立体声声像 → 创建多声道（3–8）…」打开后提供 `3 / 4 / 5 / 6 / 7 / 8` 声道选择。
- 支持标准布局：
  - 3 声道：L / R / C
  - 4 声道：L / R / Ls / Rs（4.0）
  - 5 声道：L / R / C / Ls / Rs（5.0）
  - 6 声道：L / R / C / LFE / Ls / Rs（5.1）
  - 7 声道：L / R / C / LFE / Ls / Rs / Cs（6.1）
  - 8 声道：L / R / C / LFE / Ls / Rs / Lb / Rb（7.1）
- 新增 `CyrFfmpeg.buildMultiChannelBuffer(dir, src, targetCh)`：后台生成 N 声道 16bit WAV 并登记 `SOURCES`，PcmBuffer 共享原 L/R 数组，逐声道峰值包络一次算完。
- 上混规则：源片段已有的同角色声道（如 6 声道里的 L/R/C/LFE/Ls/Rs）原样保留，缺少的角色由 L/R 生成（C=(L+R)/2，LFE=120Hz 一阶低通，Ls/Rs/Lb/Rb/Cs 按左右比例生成），因此 3~8 声道之间可以互相转换并保留已有声道内容。
- 已有 3–8 声道片段在面板中可随时选择其他声道数转换；转换接入撤销/重做（「回退」恢复原片段与声道）。
- 生成源文件 `files/cyr_mch/cyr_<N>ch_<nano>.wav`；导出 WAV / FLAC / M4A / .cyl 保留目标声道数。

### 逐声道自由编辑
- 3–8 声道编辑面板每个声道提供：
  - 增益滑块：-24 ~ +24 dB（步进 0.5 dB，实时显示）
  - 静音（作用于电平表、监听与多声道导出）
  - 独奏（新增：任一通道独奏时，其余通道在电平表与多声道导出中静音）
  - 监听（用立体声试听该声道，支持实时刷新增益/静音）
- `CyrFfmpeg.ChannelEdit` 增加 `solo[]`，`channelGainsLinear` 统一合并 静音 / 独奏 / 增益；`channelSolos`、`setChannelSolo` 供面板与撤销快照使用。
- 声道名称按布局动态显示：`CyrFfmpeg.channelName(index,total)` 不再写死 7.1 顺序，`CyrChannelMeter` 多声道电平表同步使用布局名称，并随声道数动态增加浮层高度（3→8 声道不拥挤）。
- 多声道电平表仍走 `projectLevels` 直接模型访问，沿用 4.0.36 的低延迟策略。

### 拉取的开源多轨项目参考源码
- 已拉取并保存以下项目源码（仅用于功能与数据模型参考，未复制 GPL 代码进 CyrilMusic）：
  - Qtractor `d53f04ceaad404417f59ef32c0142784f463695b`（GPLv2）
  - LMMS `fd73d5d585d4513d1f94ce37a3137e330d2e30e2`（GPLv2）
  - Ardour `36cb46edae29ec377c131a96da83d6ecd3d0049f`（GPLv2）
  - Tenacity `5433dc03945efce95ee2928ebdce147ddb53d01c`（GPLv2）
- 参考点：Tenacity `WaveTrack::NChannels()/GetChannel()/GetChannelVolume()` 的多声道轨道模型；Ardour `IO::ensure_ports(ChanCount)` / `Route` 的多声道端口与声像模型；Qtractor 音频总线 `channels()` 与插件声道数配置；LMMS `MixerChannel` 的 增益 / 静音 / 独奏混音条控制。
- 详细路径与说明见主目录 `open-source-multitrack-references/README.md` 与 `开源多轨项目参考说明.md`。

### 构建
- Java 8 / Android 34 编译通过；apktool 重建、16 dex 注入、zipalign、apksigner 签名通过。
- 版本 3.63-ai-4.0.38 / versionCode 115。
