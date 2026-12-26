# CyrilMusic 3.63-ai-4.0.9

## 启动恢复上次歌曲和进度

### 根因
- 队列创建时 `QueueEntity.isActive` 固定为 `false`，但全工程没有任何地方调用 `QueueRepository.activate()` / `QueueDao.activate()`。
- 因此 `QueueDao.activeQueue()` 的 `WHERE isActive = 1` 永远查不到队列，`AppContainer.restoreLastPlayback` 每次都会直接跳过，启动恢复从未真正执行。
- 同时 `PlaybackManager.activate()` 在恢复时会把 `cursorPositionMs` 再写成 `0`，即使队列被找到，位置也会被覆盖。

### 修复
- `QueueDao.activeQueue()` 改为按 `updatedAt DESC` 取最近一次播放/保存游标的队列，不再依赖从未写入的 `isActive` 标志。
- `QueueDao.observeActive()` 同步改为最近更新队列，队列页的“当前队列”也跟着正确。
- `PlaybackManager.activate()` 保存游标时写入实际恢复位置，不再把恢复位置重置为 0。
- 保留 `AppContainer.restoreLastPlayback` 的 `activate(autoPlay=true)`：启动后自动恢复队列、当前歌曲、播放位置并继续播放。

### 兼容性
- 数据库结构未变，不需要清数据；4.0.8 及更早版本播放过的队列，`updatedAt` 已由暂停保存逻辑写入，升级后可直接被找到。
- 版本号：`versionCode 86` / `3.63-ai-4.0.9`。
