# CyrilMusic 4.0.59 — CYL FLAC 元数据块继续对接

## 剖析页接入 FLAC 语义块（只增不改）
- SEEKTABLE：显示定位点数量与首末时间范围（来自 `CyrCylMeta.seekPoints` / `nativeMetaSeekPoints`）。
- CUESHEET：解析 `CylCodec` 的 CUE 块，显示 CD/非 CD、轨道数、lead-in、首轨/末轨时间（`CyrCueSheet.parse`）。
- APPLICATION：显示 4 字节 app id 与负载字节数。
- PICTURE：显示首个封面的图片类型（0–20）、MIME 与图片字节数。
- 增加容器实际平均码率参考值，便于和 FLAC 曲目对比。

## 多声道能量频谱
- `CyrSpectrogram` 对 >2 声道片段新增全声道混合路径：第 1/2 声道使用 `PcmBuffer` 实时内存数组，第 3 声道起按 FFT 窗口从源 WAV 分块读取后混入，不再忽略 3–8 声道内容。
- 立体声路径（FLAC/普通 CYL）保持原逻辑不变；多声道分支按窗口读文件，不额外分配整曲 float 数组。

版本：versionCode 136 / versionName 3.63-ai-4.0.59
