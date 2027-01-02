# CyrilMusic 4.2.0（versionCode 187）

1. **从多轨编辑 / CYR 界面返回播放页不再暂停歌曲（全链路修复）**
   - 全量排查主界面、CYR Studio、路由（`DawSwitch` / `CyrilRoot`）、`PlaybackManager` / `PlaybackService`、`AppContainer` 与音频焦点代码后，确认主播放器唯一会被业务代码自动暂停的路径是“恢复上次队列”：`restoreLastPlayback()` → `PlaybackManager.activate(..., autoPlay=false)` → `setPlayWhenReady(false)`。进入多轨编辑时 `PlayerApp` 离开 Compose 组合，返回后重新组合会再次拉起扫描，扫描结束分支在 `restored` 尚未置位时就会触发该恢复路径；同时 `CyrPerm.onResume` 原本“回到前台超过 3 秒就强制全量重扫”，会取消旧扫描并把 `restored` 长期拖在 false。
   - 修复 1：`CyrPerm.onResume` 去掉 3 秒周期重扫，只在刚获得新存储权限时补扫。
   - 修复 2：`AppContainer.ensureIndexed(false)` 在 `restored=true` 时直接返回，不再因 `PlayerApp` 重新组合而全盘重扫。
   - 修复 3：`AppContainer` 扫描完成后的恢复分支与 `PlaybackManager.restoreLastIfAny()` 入口都加入队列检查：队列已有媒体项就直接跳过恢复，不再 `activate(autoPlay=false)`。
   - 修复 4：新增 `CyrPlaybackGuard`。进入多轨 / 切到 CYR 前记录主播放器是否正在播放；返回播放页后（`DawSwitch.applyRouteState(false)` / `openPlayer` / 多轨返回键 / `MainActivity.onResume`）在 0.16s～2.6s 内做多次保护检查：若队列仍在、播放器处于暂停且不是播完/空闲，就自动恢复 `play()`。界面按钮暂停、通知栏暂停、定时停止、错误自动恢复都会立即取消保护，不会抢播。

2. **后台播放卡顿优化（真正旁路后台 AI 与 AutoEQ 重计算）**
   - 根因：4.1.7 的 LavaSR skip 钩子在 STFT/Mel 之后，只能跳过最后的 ONNX；`TinyBandMask` 仍每 256 帧做 2 次 1024 点 FFT 和逐帧 sqrt；AutoEQ 自适应虽冻结，但 10 段双声道双二阶滤波与逐样本判断仍全速运行。
   - `LavaSrStream.runBlock`：应用在后台时在入口整块旁路（STFT / Mel / ONNX 全跳过），直接按原 outQ 时序输出原始 PCM，时间轴连续；回前台自动恢复 AI。
   - `TinyBandMask.process`：后台直接拷贝原始 PCM，停止 FFT；回前台清一次延迟缓存后恢复。
   - `FxAudioProcessor`：后台整体跳过 AutoEQ 的自适应分析、10 段滤波和 AutoEQ 前级补偿（手动 EQ、低音架、限幅、软限幅继续生效），回前台立即恢复；`runAutoEq` 用普通静态布尔读取，避免每样本内存屏障。

3. **AutoEQ 剖析“任何一首歌都过载”修复**
   - 根因一：`AutoEqMath.makeup` 原本只补回曲线峰值超过 1.5dB 部分的一半，AutoEQ 最高 4.5dB 提升时实际净增益约 +3dB，输出长期顶在 1.0 以上。
   - 根因二：`FxAudioProcessor` 原本只在 AutoEQ 开启时执行 `softClip`，其它音效组合可能直接把采样顶过 1.0。
   - 根因三：剖析页的 `clipL` / `clipR` 是永久锁存：只要某首歌过载一次，`AudioProbe` 计数在切歌/清零时回落也不会复位，之后每首歌都一直显示“过载”。
   - 修复：新增 `CyrDsp.autoEqMakeup`，按曲线最大提升全量前级补偿并留 0.5dB 余量；`FxAudioProcessor` 改为无条件软限幅（0.9 膝盖）；剖析页检测到左右声道过载计数回落时同步清零 `clipL`、`clipR`、`clipN`。保留 +0.1dBFS 浮点舍入容差。

4. **保留 4.1.9 的两项改动**
   - 黑胶唱片机整体放大（常规布局 340dp / 另一布局 260dp 画布，唱片、中央封面、星光、唱臂与底座同比例放大）。
   - 设置 → 界面「多轨音乐编辑恢复旧版界面」独立开关（`cyr_ui/editor_old_ui`，默认关闭）；原生「外观设置」同步提供同名开关，「一键恢复旧版界面」也会恢复多轨旧版界面。

版本：versionName `3.63-ai-4.2.0`，versionCode `187`，签名证书 SHA-256 不变。
