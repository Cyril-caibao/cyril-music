# CyrilMusic 4.3.1（versionCode 198）

## 修复：重启应用后仍不恢复上一次歌曲的播放进度
- 根因排查：4.2.x 的恢复依赖 `publish()` 每 500ms 触发、且依赖数据库游标未被冷启动/服务停止写回 0；一旦 `publish` 未启动或数据库游标先被写 0，恢复链路整体失效。
- 新增冷启动恢复看门狗 `CyrPlaybackGuard.onMainResume() → armRestoreWatch()`（`MainActivity.onResume` 已注入）：
  - 每次回到前台（进程新起，或进程存活但播放控制器断开）都会读取同步快照并按 260ms 轮询 `PlaybackManager`；
  - 若当前歌曲不是快照歌曲（或控制器已断开），超时后主动按快照 `activate(qid, cursorIndex)` 重新装载队列；
  - 歌曲正确但位置停在 0 / 与快照差距超过 2.5 秒时，直接调用 MediaController.seekTo(快照进度)，成功后立即写回数据库游标与快照；
  - 用户一旦主动播放/暂停/切歌/拖动进度（`onUserTouch` 注入 `toggle/seekTo/seekRelative/next/prev`），立即取消看门狗，不会把用户操作抢回旧进度。
- `repairFromSnapshot()`：同一队列的游标一律以同步快照为准（不再因为 DB `updatedAt` 稍新就放弃快照）；重建缺失队列时正确写入 `isActive=1` 并把其他队列置为非活动。
- `saveSnapshot()`：同曲 0 位置在非用户主动操作（10 秒内无 seek/重播）时绝不覆盖已有有效进度；看门狗运行期间不会把错误歌曲/0 位置写进快照。

## 修复：重启后均衡器仍回到旧位置 / 不恢复上次调整
- `DspActivity.onResume()` 之前会从当前 CYL 文件 `loadForFile()` 读取旧的内嵌 DSP 参数并 `cfg = fc; bindUiFromCfg()`，把用户刚保存的均衡器位置又刷回旧值；现已删除该覆盖逻辑，回到面板时始终重新读取已保存的 `CyrDspTag` 偏好并刷新滑杆。
- 播放器 10 段音效均衡器（`AudioFx`）：`persist()` 改为 `commit()` 同步落盘；`restore()` 只要存在任意已保存项就逐项恢复，不再因缺少 `ai_treble` 键直接跳过。

## 日落歌词特效改为真实日落海景照片底图
- 新增 `assets/cyr_fx/sunset_plate.jpg`（1080×1920 真实日落海景实拍风格照片：太阳贴近海平线、层云被夕阳染成金橙/玫瑰色、海面有金色倒影光路）。
- `drawSunsetBackdrop()` 优先整幅绘制写实照片并叠加：缓慢呼吸缩放与微平移、太阳/地平线极低透明度呼吸光晕、海面倒影碎金缓慢闪烁、顶部/底部压暗保证歌词与控件可读；原扁平圆盘+水平光带程序绘制仅作素材缺失时的回退保留。
- 日落粒子降为极淡暖色浮尘，去掉白色星点与明显圆形散景，避免再次出现与真实照片不符的光带/大圆盘。
