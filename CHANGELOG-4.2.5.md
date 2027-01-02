# CyrilMusic 4.2.5（versionCode 192）

## 修复：退出后台再打开仍会清掉歌曲与播放进度（4.2.4 补丁实际未生效的根因）

4.2.4 的三层修复（同步 SharedPreferences 快照、恢复前用快照修复队列、周期持久化校验）在真机上
**全部被一个反射异常静默跳过**：

- `PlaybackManager.state` 字段运行时类型是 Kotlin 协程的 `kotlinx.coroutines.flow.ReadonlyStateFlow`，
  它是**包级私有（package-private）类**。
- `CyrPlaybackGuard.readUi()` 之前用 `flow.getClass().getMethod("getValue").invoke(flow)` 读取状态。
  因为实现类非 public，JVM/ART 反射调用会抛 `IllegalAccessException`，被上层 `catch (Throwable)` 吞掉。
- 结果：`readUi()` 永远返回 `null` → `persistTick()` 的 `hasValidState()` 永远 false（**周期写库被关掉**），
  `saveSnapshot()` 也永远 false（**同步快照从未写入**），`repairFromSnapshot()` 永远读不到快照（**修复队列从未执行**）。
  4.2.4 相比 4.2.3 反而少写了周期性进度，只剩 `onPause` / `onTaskRemoved` 的异步写库，进程被划掉时容易丢。

### 4.2.5 具体修改

1. **修复 readUi 反射**：不再反射非公开实现类，改为调用公开方法 `PlaybackManager.getState()`，
   再通过公开接口 `kotlinx.coroutines.flow.StateFlow` 的 `getValue()` 读取 `PlaybackUi`。
2. **快照写保护**：`saveSnapshot()` 增加 `MediaController.isConnected()` 与 `getCurrentMediaItem() != null` 校验；
   位置优先取控制器实时 `getCurrentPosition()`（比 UI state 更新），仅大于 UI 位置时采用。
3. **游标新旧判定**：`repairFromSnapshot()` 重建/修复时读取该队列的 `updatedAt`；
   若数据库游标比快照新（例如拖动/暂停后 `saveCursor` 已写入数据库），以数据库为准，不再被旧快照覆盖。
4. **队列名沿用**：快照记录活动队列的 `name/sourceType`（缓存查询，不增加周期开销），
   队列缺失重建时沿用原队列名（默认「全部歌曲」/manual），避免每次恢复都新建一条“恢复的播放队列”堆积到 20 条上限，
   同时可触发 `CyrQueueCleanup` 的“全部歌曲”去重触发器。

## 延续 4.2.4 的有效修复（4.2.5 中仍在）

- `PlaybackManager.connect()` 遇到已断开的旧 `MediaController` 会清空并重新连接；`isQueueLoaded()` 要求 `isConnected()`。
- `MediaScanner` 删除缺失歌曲前调用 `CyrPlaybackGuard.filterDeletable()`：队列/快照引用的歌曲不删、文件仍在磁盘的不删、整库消失时整批放弃。
- `PlaybackManager.restoreLastIfAny` / `AppContainer.restoreLastPlayback` 入口调用 `repairFromSnapshot()`。
- `PlaybackManager.publish` 入口 `persistTick`：每 2 秒写库 + 同步快照；`toggle` 暂停、`seekTo/seekRelative` 立即写库；
  `PlaybackService.onTaskRemoved` 入口 `persistProgressNow()`；`MainActivity.onPause` 同步写快照。
- 4.2.3 的时间线为空不写 0 游标、4.2.1 的过载计数/剖析修复与 Autogain 余量保持不变。
