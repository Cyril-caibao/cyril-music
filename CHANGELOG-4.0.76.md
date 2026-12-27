# CyrilMusic 4.0.76（versionCode 153）

在 4.0.75 基础上继续修复/增强：

## 1. 主界面「标签」按钮闪退修复（IllegalAccessError）
- 根因：4.0.74 新增的 `CyrLrcExportLabel` 类被声明为包级私有（`.class final`），标签编辑弹窗在 `com.multitrack.app.player.ui` 包中访问其静态 `INSTANCE` 字段时跨包触发 `IllegalAccessError`。
- 修复：改为 `.class public final`，标签弹窗可正常打开，并保留「导出 LRC」按钮。

## 2. AI 解析歌词在播放页不显示
- 根因：播放页歌词仓库 `LyricsRepository.lines()` 只查同目录 `.lrc` → 全盘 `.lrc` → 内嵌歌词，没有读取离线模型生成的私有目录 AI 歌词。
- 修复：在 `LyricsRepository$lines$2` 末尾追加 `CyrLrcBridge.aiLyrics()` 回退，把 `files/cyr_ai_lyrics/` 的歌词装成原生 `LyricsRepository$Line` 列表；播放页歌词页、歌词特效共用同一份结果。
- 新增 Compose 刷新信号：后台解析完成「当前正在播放歌曲」时，`NowPlayingScreen` 的 `produceState` key 变化并自动重新加载歌词，无需切歌。

## 3. 离线 AI 歌词提取多线程提速 + 每首歌独立进度条
- 后台解析由单线程改为多线程队列：默认 2–4 个 worker（按 CPU 核心数自动选择），共享同一份已加载的 ONNX 模型会话（模型权重只占一份内存，避免多引擎重复加载导致 OOM），并行解码音频 + 转写不同歌曲。
- `CyrLyricsAiEngine` 新增 `Job`（每首歌一条）：状态 `等待中 / 解码音频 / 识别歌词 xx% / 写入歌词 / 完成 / 纯音乐无歌词 / 失败`，进度 0–100；每完成一个 30 秒窗口更新一次。
- 设置页「离线歌词识别模型」弹窗新增「逐曲进度」列表：每首歌显示独立标题、状态和进度条，最多同时显示 50 行，正在处理的歌曲超出时自动翻页窗口，并显示“第 X–Y 首 / 共 N 首”。
- `CyrLyricsAiStore.readIndex()` 加同步，避免后台多线程写索引时播放页/设置页读到半截索引。

## 4. 月光 / 光芒特效（承继 4.0.75 重做）
- 「月光」：球面月盘 + 月海软边暗斑 + 冷暖月晕 + 月光束 + 薄云 + 月尘/银色微光。
- 「光芒」：18 道彩色棱镜体积光束 + 中央暖白亮柱 + 色散光晕 + 镜头光环/彩色散景 + 彩色光尘。
- 绘制结束重置 Paint 的 xfermode / alpha，避免污染后续歌词绘制。
