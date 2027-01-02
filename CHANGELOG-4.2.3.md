# CyrilMusic 4.2.3（versionCode 190）

1. **修复“打开应用恢复上一次歌曲和播放进度”仍失效**
   - 去掉 `PlayerApp` 启动恢复使用的一次性 `shouldRestoreLast()` 标记：恢复协程一旦因组合销毁/权限流程被取消或首次读取 DB 失败，该标记已置 true 会导致本进程后续永远不再恢复。现在仅在 `PlaybackManager.songs` 与控制器队列都真正装载时才跳过恢复，冷启动每次都会重新从数据库恢复；从多轨/CYR 返回时队列在内存，仍不会重复 `activate(autoPlay=false)` 暂停歌曲。
   - 保留并强化 `AppContainer` 扫描完成后的恢复兜底，只有歌曲列表与控制器队列都非空才跳过。

2. **修复恢复时把已保存进度清零**
   - `PlaybackManager` 的 `onEvents` 在时间线变化（`EVENT_TIMELINE_CHANGED`，恢复时 `setMediaItems` 必然触发）原本无条件执行 `persistCursor(0, resetPosition=true)`，会把数据库中的 `cursorPositionMs` 写成 0；再次打开（或重复恢复）就从 0:00 开始。现在只有当前歌曲索引真正变化（切歌）时才把进度重置为 0，恢复、重排、同索引的时间线刷新保留原进度。

3. **播放进度多路径持久化**
   - `PlaybackManager.publish`（约每 500ms）挂接节流 2 秒的进度写入；界面暂停按钮、`seekTo`、`seekRelative` 立即写库（通知栏暂停由 2 秒节流与退后台保存覆盖）；`PlaybackService.onTaskRemoved`（划掉最近任务）也主动保存；保留 `MainActivity.onPause` 的保存。避免划掉任务或系统杀进程后只恢复到 0:00。

版本：versionName `3.63-ai-4.2.3`，versionCode `190`，签名证书 SHA-256 不变。
