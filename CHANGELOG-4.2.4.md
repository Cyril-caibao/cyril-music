# CyrilMusic 4.2.4（versionCode 191）

针对“退出后台再打开，当前歌曲与播放进度被清掉”做全链路修复：

1. **同步快照持久化**：播放会话（队列 id、完整歌曲 id+路径、当前下标、进度、时间）用 SharedPreferences `commit()` 同步落盘；`MainActivity.onPause` 的 `CyrPlaybackGuard.onMainPause()`、`PlaybackService.onTaskRemoved()` 的 `persistProgressNow()` 以及每 2 秒的 `persistTick` 都会刷新快照，不再依赖划掉任务时可能来不及执行的异步协程写库。
2. **禁止启动期间把进度写 0**：4.2.3 的 `persistTick` 挂在 `publish` 入口，冷启动 `connect` 首次 `publish`（pending 尚未 apply、state 还是 activate 临时置的 ready=false/position=0）会把数据库 cursorPositionMs 覆盖成 0。4.2.4 的 `persistTick` 要求 `state.ready && songId!=0 && controller 已连接 && currentMediaItem!=null && (position>0 || isPlaying)` 才写。
3. **恢复前按快照修复队列**：`PlaybackManager.restoreLastIfAny` 与 `AppContainer.restoreLastPlayback` 入口先调 `CyrPlaybackGuard.repairFromSnapshot()`，用同步 SQLite 打开 `cyril_player.db`：按 path 把快照歌曲重新映射到当前 `songs.id`，重建缺失的 `queues`/`queue_items`，回填 cursorIndex/cursorPositionMs；若存在比快照更新的另一个活动队列则不动（避免用过期快照覆盖）。
4. **扫描删歌保护**：`MediaScanner` 的 `deleteByIds(missing)` 之前先经 `CyrPlaybackGuard.filterDeletable()`：队列/快照引用的歌曲不删、文件仍存在的歌曲不删、一次扫描要把整库删光时整批放弃；避免冷启动扫描把当前队列歌曲删掉导致 `queue_items INNER JOIN songs` 为空而恢复失败。
5. **断开的 MediaController 重连**：暂停态划掉任务时 `PlaybackService.onTaskRemoved` 会 `stopSelf()` → `onDestroy` 释放播放器；进程仍存活时旧 `controller` 已断开，而原 `connect()` 只判 `controller == null` 永远不再重连。4.2.4 在 `connect()` 入口检测 `isConnected()`，断开则清空重连；`CyrPlaybackGuard.isQueueLoaded()` 也要求 `isConnected()`。
6. 版本号 4.2.4 / 191。
