# CyrilMusic 4.0.80（versionCode 157）更新说明

## 1. 修复解析期间 OOM 闪退（用户反馈“突然闪退，猜是 OOM”）
- 根因：4.0.79 使用 Whisper small（约 392MB，12 层），仍沿用 base 时代的 **2 首歌 × 每首 3 线程 = 6 个 30 秒窗口并发**；small 的 encoder/decoder KV cache 约每窗口 100–200MB，6 并发 native 峰值可达 1.5–2GB，叠加模型权重 390MB、整首 PCM（float[] 30MB/首）后触发 OOM/系统查杀。
- 4.0.80 低内存并发：
  - 固定 **1 首歌串行**；物理内存 ≥7GB 的设备最多 **1 首歌 × 2 个窗口线程**，其余设备 **1 首 × 1 线程**（`chooseConcurrency`）。
  - ONNX Runtime 单会话线程数由最多 6 收敛到 2。
  - 新增 `opt.setCPUArenaAllocator(false)` 与 `opt.setMemoryPatternOptimization(false)`，每次推理后尽量归还临时缓冲，避免内存池长期占用。
  - `transcribeSegment` 新增 `short[]` 16-bit PCM 重载，不再为整首歌分配 `float[]`（省约 30MB/首）。
  - 捕获 Java `OutOfMemoryError`：停止整轮解析、状态提示“内存不足，已停止本次解析（已生成的歌词保留）”，不再继续把进程拖死；已解析的歌词保留。

## 2. “重新解析全部歌曲”按钮点不动
- 根因：4.0.79 解析进行中 `running=true`，设置页把该按钮 `setEnabled(false)`，`rescan()` 也在 `running` 时直接 `return`，点击完全无反馈；而后台因 OOM 反复重启→重新自动解析，按钮几乎一直处于灰掉状态。
- 4.0.80：
  - 解析进行中按钮保持可点，文案变为“解析中，点击将停止当前解析并重跑”。
  - `CyrLyricsAiEngine.rescan()` 改为协作式取消：设置 `cancelRequested` + `restartScanRequested`，当前窗口结束后关闭旧 ONNX 引擎（避免新旧两个 small 引擎同时驻留），自动启动新一轮 `FORCE_ALL` 全量重解析。
  - 返回 String Toast 提示，点击立即有反馈。

## 3. 以前解析过的歌曲看不到歌词
- 根因一：4.0.79 升级逻辑在扫描开始前调用 `clearGeneratedForLanguage` 清空了私有歌词索引（LRC 文件仍在但索引丢了）；随后 OOM 打断重解析，导致索引为空、以前解析过的歌全部变“暂无歌词”。
- 根因二：原来的“重新解析全部歌曲”先 `resetAll` 删除全部 LRC/索引再重扫，中途崩溃同样会全部不可见。
- 4.0.80：
  - 取消 4.0.79 的清空索引逻辑；升级/重新解析都**保留旧歌词与索引直到逐曲覆盖完成**。
  - 新增 `CyrLyricsAiStore.recoverFromTracks()`：按曲库每首歌重新计算去重键，从私有目录残留的 `<dedupeHash>.lrc` / `<sha1(title)>.lrc` 恢复索引（4.0.79 被清掉的旧歌词立即恢复可见），并 `notifyAiLyricsReady` 通知播放页刷新。
  - 新增 `recoverForSong()`：播放页 `CyrLrcBridge.aiLyrics` 读取前按当前歌曲 path/title/artist/duration 按需恢复索引，无需先打开设置页/等后台扫描；对无歌手歌曲兼容 duration=0 生成的旧文件名。
  - 索引新增第 5 列版本标记 `ver`（`small-4.0.80`）：`saveGenerated` 写入当前版本；`isCurrentProcessed` 只跳过当前版本已完成的歌，升级中断后下次启动只补未完成的，不从头再来；旧 tiny/base 结果版本标记为空，会逐曲用 small 重跑覆盖。
  - 4.0.79 已成功生成的 small 结果在升级时由 `markAllCurrent` 标记为当前版本保留，不重复解析。
  - 「重新解析全部歌曲」不再 `resetAll` 删除文件，改为全量队列覆盖。

## 4. 保持
- 唯一模型档位：Whisper small 多语言（约 392MB，12 层），中英文共用同一份权重，按歌名自动分流 langId。
- 播放页 AI 歌词开关、标签页导出 LRC、2/1 线程自适应提示、逐曲进度列表均保留。

## 构建
- versionName `3.63-ai-4.0.80` / versionCode `157`
- build.sh 构建、apktool 重建、classes16 注入、zipalign、apksigner 签名。