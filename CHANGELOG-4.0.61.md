# CyrilMusic 4.0.61 — CUE 分轨播放/导入 · SEEKTABLE 直接寻址 · CUESHEET/APPLICATION 写入

## 1. CUE 分轨播放 / 导入（闭环）
- **曲库自动展开 CUE 虚拟分轨**：扫描到含内嵌 CUESHEET（≥2 轨）的 `.cyl` 时，自动追加每首分轨的虚拟歌曲条目（标题「原名 · 曲目 N」、对应时长），不生成重复音频文件；`CyrDedupe` 对 `cylcue://` 虚拟条目单独保留，不与原整曲互相去重。
- **分轨播放**：`CyrPlay` / `CyrAudioProvider` 支持 `cylcue://` 区间 URI（cs/ce 采样区间），按区间缓存为 WAV 后交给播放器；原有整曲 CYL 缓存/流式播放路径未改。
- **CYL 工具面板**（主界面新增入口「CYL 工具：CUE 分轨播放 / 导入 · CUESHEET / APPLICATION 写入」）：
  - 列出本地 `.cyl`（或 SAF 选择外部文件复制到应用目录）→ 读取 CYL 头/CUESHEET/SEEKTABLE/APPLICATION；
  - 逐轨提供「播放」（MediaPlayer）与「导入工程」；支持「导入全部分轨」；
  - 导入工程：逐轨解码为 16bit 立体声 WAV，自动与工程采样率对齐，调用 `Project.addTrack` + `addClip` 生成独立音轨/片段（可撤销、可继续多声道/全景声/全景声渲染）。
- 原 CUE 仅能在剖析页看摘要，本版补齐实际播放与多轨导入链路。

## 2. SEEKTABLE 直接寻址（原生 + JNI + Java）
- 原生 `cyl_read_mix_seek`：读取 CYL 元数据 `type=12 SEEKTABLE`（FLAC 语义：sample u64 / offset u64 / frames u16），选最后一个 `sample ≤ 目标` 定位点直接 `fseek(frame_off + offset)` 后顺序解码并丢弃目标前样本；定位点与帧表不一致或没有 SEEKTABLE 时自动回退 `cyl_read_mix`。
- 新 JNI `CylCodec.nativeDecodeSeekToWav(handle, outPath, gains, offsetSamples, lengthSamples)`：输出 16bit 立体声 WAV（多声道自动折成立体声），CUE 分轨播放与导入均走该直接寻址路径，不再每次从文件头解码整曲。
- 主机 C 测试：对齐点/非对齐点 seek 解码与整曲混音逐样本一致（`compare bad=0`）。

## 3. CUESHEET / APPLICATION 写入界面入口
- CYL 工具面板新增：
  - **CUESHEET**：查看摘要/分轨列表；「新建 CUESHEET…」/「编辑 CUESHEET…」可编辑 Catalog、Lead-in、CD 模式与每行一个分轨起点（秒或 `MM:SS.mmm`），写入 FLAC CUESHEET 同构块（396 字节头 + 每轨索引）；支持「移除 CUESHEET 块」。
  - **APPLICATION**：查看 app id / 负载长度 / 预览；「写入 APPLICATION…」/「编辑 / 写入 APPLICATION…」编辑 4 字节 ASCII app id 与 UTF-8 负载，写入 FLAC APPLICATION 同构块（type 14）；支持「移除 APPLICATION 块」。
- 所有写入走既有 `CyrCylMeta.replaceBlock/removeBlock` → `CyrTag.rewriteCyl`：保留音频帧与其余元数据块，优先利用 PADDING 保持文件大小，只改元数据区。

## 兼容性
- 未修改原有 FLAC 播放/导入/标签路径；未修改原有 CYL 整曲流式解码、EQ、全景声、多声道降噪与能量频谱路径。
- 仅新增：原生 seek 直读函数 + JNI、CYL 区间缓存/内容提供器分支、CUE 虚拟分轨条目、CYL 工具对话框、主界面入口按钮。

版本：versionCode 138 / versionName 3.63-ai-4.0.61
