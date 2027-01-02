# CyrilMusic 4.4.0（versionCode 201）

1. **从 CYR 界面回到主界面仍会暂停歌曲——全链路加固**
   - 找到两个残留根因：
     a) 返回保护 `CyrPlaybackGuard.checkAndResume` 只要在第一次检查（160ms）看到 `isPlaying=true` 就立即 `stopGuard` 收队；但真正的暂停可能来自返回后几百毫秒到两三秒才执行的 Compose 重组 / 扫描结束 / `refreshLibrary` 的“恢复上次队列”协程，此时保护已撤，没人再拉起播放。
     b) `PlaybackManager.restoreLastIfAny()` 与 `AppContainer.restoreLastPlayback()` 在恢复流程中会调用 `activate(autoPlay=false)`，把当前队列重新装载成暂停态。只要返回后有一次恢复协程被触发（队列判断瞬间不满足、扫描结束、CYR 导出后刷新曲库等），歌就会被切回暂停。
   - 修复：
     - 保护检查延长到 **6.5 秒**（120/300/550/900/1400/2200/3200/4500/6500ms 共 9 次），期间即使看到正在播放也**不再提前收队**，持续观察；任何一次发现被暂停（且不是用户主动暂停/定时停止/播放结束）就立即 `play()`。
     - 新增 `CyrPlaybackGuard.shouldSkipRestore()`：从 CYR/多轨返回后 15 秒宽限期内，或播放器仍在播放/`playWhenReady=true`/队列已装载时，直接跳过“恢复上次队列”。已在 `PlaybackManager.restoreLastIfAny()` 与 `AppContainer.restoreLastPlayback()` 两个入口注入，任何延迟执行的恢复协程都不会再把歌暂停。
     - 冷启动恢复看门狗（`armRestoreWatch` / `restoreWatchTick` / `kickRestoreFromSnapshot`）也加入同样的返回宽限期判断：原本它会在回前台时按旧快照调用 `PlaybackManager.activate(..., autoPlay=false)` 重新装载队列，同样会把正在播放的歌变成暂停；现在返回后既不会启动看门狗，已启动的也会立刻停表。
     - 15 秒宽限期改为仅在确实处于播放状态时设置，未播放状态快速进出编辑器不会影响冷启动恢复。
     - 用户主动点暂停、通知栏暂停、定时停止、错误自动恢复仍会立即取消保护，不会抢播。

2. **新增 4 类写实歌词特效（共 32 类）**
   - **蒲公英**：逆光金绿草甸、草间光斑、底部草叶剪影，配 13 根冠毛的蒲公英种子与远处小绒絮随微风向右上飘。
   - **晨雾**：8 层冷灰蓝雾气团缓慢横向漂移，上方薄雾丝和清晨天光，整体透明度克制，保证歌词可读。
   - **飞鸟**：柔和天空 + 低空暖阳 + 云带，三群 7/6/5 只海鸥剪影排成人字/V 字横掠，翅膀分大鸟实体剪影与小鸟弧线两套画法。
   - **银河**：斜贯画面的银白/蓝紫银河光带、暗尘埃带、玫瑰/蓝紫星云，加 128 颗固定布局的闪烁星点；原「星河」触发词从星光改归银河。
   - 触发词已加入设置里的词表；明确意象优先级同步覆盖新特效。

3. **播放流畅度优化**
   - 日落特效启用时，`CyrLyricFxView` 不再以 16ms 空转重绘并触发底栏玻璃 RenderNode 反复重录：叠层不再绘制任何内容，刷新降到 50ms 仅同步歌词触发状态；真实画面由底层 `CyrSunsetBackdropView` 独立输出。
   - 日落动态背景刷新从 16ms（约 60fps）降为 33ms（约 30fps），网格从 32×48 降到 28×40，顶点/三角函数和三角形数量减少约 26%，慢速海面/云层观感基本不变，把 GPU/CPU 时间让给界面与音频线程。
   - `CyrGlassEmbed.requestRedraw` 增加宿主不可见判断（`isShown()`），退到后台或被 CYR 界面覆盖时不再空刷新。

版本：versionName `3.63-ai-4.4.0`，versionCode `201`，签名证书 SHA-256 不变，可覆盖安装。
