# CyrilMusic 3.63-ai-4.0.6

## 剖析页适配
- CYL/CYR 不再交给 `MediaExtractor`（它只认标准媒体容器，会报 `Failed to instantiate extractor`）。
- `CyrAnalysis.read` 直接读容器头：
  - CYL：采样率、位深、声道、轨数、block、profile、总样本、时长、大小、码率；容器写 `CYL`，编码写 `CYL 无损多轨 · N 轨`。
  - CYR：版本、RVQ 级数、HiFi/Neural、采样率、声道、PCM 样本、时长、payload 码率；容器写 `CYR`。
- 剖析页的“容器解析失败”文案不再出现；仍保留路径、内嵌 DSP 提示和链路表。

## CYR 播放进度
- 新增 `CyrProgress` 悬浮条：首次播放 CYR/CYL 需要生成缓存时，在播放页底部显示进度条和文字。
- CYL：轮询 native 解码临时 WAV 大小，按总样本换算百分比。
- CYR HiFi：按内嵌媒体解包字节数显示百分比。
- CYR Neural：神经解码阶段显示不确定进度条，提示“文件越大耗时越久”，解码完成后自动隐藏。
- 预扫描预热缓存不弹进度条，只有用户在播放页真正触发解码时才显示。

## 保留
- 4.0.5 的启动权限、CYR/CYL 标签保存绕过 MediaStore、恢复上次播放自动续播。
