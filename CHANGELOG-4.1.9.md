# CyrilMusic 4.1.9（versionCode 186）

1. **从 CYR / 多轨界面返回播放页不再暂停歌曲**
   - 根因：进入多轨/CYR 界面时 `PlayerApp` 离开 Compose 组合；返回播放页重新组合后 `restored` 的 `remember` 状态被重置为 false，`LaunchedEffect` 会再次调用 `PlaybackManager.restoreLastIfAny()`，它内部 `activate(..., play=false)` 重新装载当前队列并把正在播放的歌暂停。
   - 修复：新增进程级一次性守卫 `CyrPlaybackPerf.shouldRestoreLast()`，只在进程首次进入播放页时执行上次队列恢复；从 CYR、多轨编辑页返回或 Activity 重建都不再重置播放状态。

2. **黑胶唱片机整体放大**
   - 播放页封面画布上限：常规布局 300dp → 340dp（`nowPlayingCoverSize`），另一布局分支 220dp → 260dp。
   - 唱片、中央封面、星光、右侧唱臂/底座随画布同比例整体放大，保持原有相对布局不裁切。

3. **设置新增「多轨音乐编辑恢复旧版界面」独立按钮开关**
   - 新增 `CyrEditorOldUi`（`cyr_ui/editor_old_ui`，默认关闭），与全局 Glasmio 开关解耦。
   - 开启：多轨音乐编辑界面恢复旧版深色界面；关闭：使用 Glasmio 玻璃多轨界面；立即生效，无需重启。
   - 入口：设置 → 界面「多轨音乐编辑恢复旧版界面」按钮开关；原生「外观设置」页同步新增同名开关。
   - 「一键恢复旧版界面」也会同时恢复多轨旧版界面；仍可在设置中单独切回玻璃界面。

版本：versionName `3.63-ai-4.1.9`，versionCode `186`，签名证书 SHA-256 不变。
