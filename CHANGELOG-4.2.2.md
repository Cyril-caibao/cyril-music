# CyrilMusic 4.2.2（versionCode 189）

1. **修复打开应用后不再恢复上一次歌曲与播放进度**
   - 根因：4.2.0 为修“从 CYR / 多轨返回主界面暂停歌曲”，在首次启动恢复路径加入了 `CyrPlaybackGuard.isQueueLoaded()` 提前返回；该函数只检查 `MediaController` 的媒体项数量，冷启动/服务残留时控制器可能先带有旧队列，而 `PlaybackManager.songs` 还是空的，于是恢复流程被误判为“已有队列”直接跳过，既不重新装载歌曲也不恢复 `queueCursor` / `cursorPositionMs`。
   - 修复：
     - `CyrPlaybackGuard.isQueueLoaded()` 改为必须同时满足“`PlaybackManager.songs` 非空”且“控制器媒体项数 > 0”，不会再因控制器残留状态误判；
     - 移除 `PlaybackManager.restoreLastIfAny()` 入口的提前返回，保证进程首次启动一定从数据库读取最近队列并按保存的 `cursorIndex` / `cursorPositionMs` 恢复（界面保持暂停，点播放从上次位置继续）；
     - 保留 4.2.0 的返回播放页保护：`CyrPerm.onResume` 不再强制重扫、`AppContainer.ensureIndexed(false)` 在已扫描完成后直接返回、`AppContainer$ensureIndexed$1` 仅在歌曲列表和队列都真正加载时跳过重复恢复，以及 `CyrPlaybackGuard` 的返回后自动续播兜底。

版本：versionName `3.63-ai-4.2.2`，versionCode `189`，签名证书 SHA-256 不变。
