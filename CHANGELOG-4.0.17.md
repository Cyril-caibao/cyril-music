# CyrilMusic 3.63-ai-4.0.17 变更日志

## 资料库同名去重
- 设置页新增「同名文件自动去重」开关，默认开启；保存在 `cyr_library` SharedPreferences。
- 扫描结果在 `MediaScanner` 写入索引前过滤：同名文件只保留一条，旧重复记录会在同一次扫描中按缺失路径清理。
- 音质优先级：FLAC > WAV / DSD / APE / ALAC / AIFF > M4A / AAC > OGG / Opus > MP3；同格式优先文件更大的那条。
- 只隐藏重复条目，不删除磁盘文件；CYL/CYR 与普通音频也会一起参与去重。
- 下次扫描或重启资料库生效。

## 歌手中英文名合并
- 新增 `CyrArtist` 歌手匹配库：去掉空格、点号、连字符、括号并统一大小写后再匹配，同时处理常见繁体字。
- 已覆盖周杰伦/Jay Chou、林俊杰/JJ Lin、陈奕迅/Eason Chan、邓紫棋/G.E.M.、张惠妹/A-Mei、王菲/Faye Wong、五月天/Mayday、S.H.E、A-Lin、伍佰/Wu Bai 等华语常见中英文名和艺名。
- `LibraryGroupsKt.groupByArtist` 改为用规范名分组；同一歌手的中文名、英文名、繁体名不再拆成多个「歌手」条目。
- 未知歌手保持原名，不会因为归一化被错误合并。

## 轻量 CYL 编辑器 3D / 动态 EQ
- `CyrDspTag` 新增 `applyWav`：轻量 CYL 编辑器预览解码出的 stem WAV、导出 mix.wav 会应用当前保存的 3D / 动态均衡参数。
- `CyrDspTag.savePrefs`、`writeInto` 之后自动清空 `cyr_cache`，避免旧缓存导致「改了参数但听起来没变」。
- `CyrPlay` 的 CYL 解码在文件没有内嵌 DSP 参数时回退使用面板保存的全局参数，重新播放即可生效；写入当前 CYL 后仍以文件内参数优先。
- 专业多轨编辑器中的 CYL 3D/EQ 入口保持不变；轻量编辑器的「保存参数」提示改为立即生效说明。

## 构建
- versionCode `94`，versionName `3.63-ai-4.0.17`。
- 沿用 FFmpegKit full 6.0-2，arm64-v8a / armeabi-v7a，`extractNativeLibs=true`。
