# CyrilMusic 4.0.84（versionCode 161）— 修复已生成/旧 AI 歌词不显示 + 当前歌曲缺失歌词自动优先解析

用户反馈 4.0.83：先不删离线歌词功能，「好像还差最后一点：播放页歌词还是没有加载出来」（播放 02.西西里 / 周杰伦 显示「暂无歌词」）。

## 根因

1. **旧私有 LRC 被「无歌词(-)」索引行挡住**：
   - `CyrLyricsAiStore.recoverFromTracks()` / `recoverForSong()` 看到索引行 `lrcName == "-"` 就直接跳过，不再检查私有目录里以前生成的真实 `.lrc`；
   - 之前 4.0.79/4.0.80 某些引擎误判/解码失败把歌标成「无歌词」，即使私有目录仍留有更早生成的歌词文件，播放页 `findLrcFile()` 也会因为索引是 `-` 或 byTitle 被覆盖成 `-` 而返回 null，于是一直显示「暂无歌词」；
   - 旧版本用全盘枚举（标题=文件名如「02.西西里」、歌手/时长空）和 MediaStore（标题=元数据「西西里」、歌手=周杰伦、有时长）生成的文件名（dedupeHash）不一致，恢复时只按当前元数据算一个键，也会漏掉旧文件。

2. **未解析/被 NONE 跳过的歌曲不会自动补解析**：
   - 播放页 `aiLyrics()` 查不到歌词时只返回 null，不会触发任何解析；若该歌排在后台队列末尾或以前被标成 NONE，用户只能看到「暂无歌词」。

## 4.0.84 修复

### 1. 放宽旧 LRC 恢复（不再被 NONE 索引行挡住）
- `CyrLyricsAiStore`：
  - `recoverForSong()` / `recoverFromTracks()`：遇到 `NONE` 行继续查找私有目录候选文件，找到后覆盖索引行并立即在播放页可见；
  - 新增候选生成：同时尝试原始标题、去掉曲目序号（`02.西西里` → `西西里`）、文件名去扩展名，搭配歌手/空歌手、有时长/无时长，以及 `sha1(标题)` 旧命名；
  - `findLrcFile()`：路径或标题查到 `NONE`/缺失时，再遍历索引里所有 titleKey 匹配（精确+包含）且对应 `.lrc` 文件仍存在的真实行，避免 `byTitle` 被 NONE 覆盖后找不到旧歌词。

### 2. 播放页缺歌词时自动优先解析当前歌曲
- `CyrLyricsAiEngine.requestSong()`：后台空闲且模型已下载时，只对当前歌曲启动单曲解析（复用内存缓存引擎 / 未缓存则并行加载模型），走现有 4.0.83 的并发上限与准确度规则；
- 单曲解析完成调用 `notifyAiLyricsReady` 触发播放页刷新，歌词生成后无需切歌即可显示；只更新内存状态，**不覆盖全量扫描 done_stamp/摘要**；
- 后台全量解析进行中时不重复开线程，只把该路径记为优先项，尚未建队列时排到最前；
- 同一时间 30 秒内最多触发一次，避免反复重组/切歌造成重复扫描。

### 3. 播放页歌词面板直接兜底（对齐歌词特效数据源）
- 用户反馈「AI 生成歌词后特效正常，但正在播放界面不显示歌词」：歌词特效走 `CyrLyricFxLyrics → CyrLyricsAiStore.loadLines(AppCtxProvider.app(), path, title)` 能拿到 AI 歌词；播放页文字走 `LyricsRepository.lines → CyrLrcBridge.aiLyrics`，可能因索引/缓存/前序分支返回空。
- 新增 `CyrLrcBridge.aiLyricsForPanel(current, songId)`：当 `LyricsPanel` 的歌词列表为空且 `CyrLyricFxBus` 当前歌曲 id 匹配时，直接用特效总线里的 `path/title` 读取 AI 私有歌词（并做同样的清洗/转 `LyricsRepository.Line`），确保「特效能显示的 AI 歌词，歌词面板文字也能显示」；已有普通歌词（非空）时不干预。
- `NowPlayingScreenKt.LyricsPanel` smali 入口注入该调用，替换空列表参与渲染，不改变原有 LRC/内嵌歌词优先级。

## 构建与校验

- versionCode 161 / versionName 3.63-ai-4.0.84，签名证书 SHA-256 `86cd71ff…e7823`。
- 未推送 GitHub。
