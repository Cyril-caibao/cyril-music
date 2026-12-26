# CyrilMusic 4.0.58 — CYL 全线 FLAC 兼容（只做添加）+ 自查修复

## CYL → FLAC 语义补齐
- 歌词：`CyrTag.lyricsFor` 在 Vorbis Comment 无歌词时回退读取 CYL 专属歌词块（type 9，`[u32 长度][UTF-8]`），与 FLAC 内嵌歌词一致；`CyrCylMeta.lyrics()` 暴露同一读取能力。
- 歌词清理：`CyrTag.writeCyl` 清空歌词时同步移除旧的 type 9 歌词块，避免 FLAC 标签清空后旧歌词复活。
- 封面：CYL 内嵌 PICTURE 块接受全部合法 FLAC 图片类型 0–20（原先只认 0 和 3），封面/封底/内页均可提取为曲库封面。
- 曲库格式行：CYL 多声道文件显示 `CYL 48k/24 6ch·N轨`，与 FLAC 的 `FLAC ... 6ch` 对齐。
- 标签解析防御：Vorbis Comment 的 vendor 长度增加边界校验，损坏标签不会越界读取。

## CYL 原生容器加固（不改变正常文件行为）
- `cyl.h` 的 `CYL_HEADER_BYTES` 从过期的 48 修正为 64，与容器实际 64 字节头一致。
- `cyl_open` 解析前校验 meta/frame/seek 各段偏移与长度、`n_frames` 上界、`total_samples` 非零，避免损坏 CYL 触发超大 calloc 或越界读。
- `parse_stems`、`cyl_meta_count`、`cyl_meta` 的 TLV 边界检查改为防溢出的余量判断。

## 全景声 / 多声道电平
- 全景声：多声道 CYL 导入后的 3–8 声道片段按声道展开为床对象（FL/FR/C/LFE/…），渲染时第 3 声道起直接从源 WAV 分块读取，不再只取 L/R；最多 16 个对象。
- 多声道电平：第 1/2 声道改为从 `PcmBuffer` 实时 float 数组按 BLOCK 取峰值，效果/增益/分割后的电平不再读旧的 WAV 包络缓存；第 3 声道起继续读源包络。

版本：versionCode 135 / versionName 3.63-ai-4.0.58
