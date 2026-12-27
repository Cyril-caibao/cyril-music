# CyrilMusic 4.0.94（versionCode 171）

## 根据 4.0.93 实机 HUD 修复自建 RenderNode 第二次 setRenderEffect 失败

4.0.93 实机 HUD：
`GL sup=1 fail=1 geo=1600x2560 on=1 calls=576 r=2 s=1 d=1 ap=1 err=eff=0 geo=-1x-1`
`vw=1600 vh=2560 mode=0 pref=1 bar=24,2337,1553x209`

- 第一帧已成功：录制 2 次、`setRenderEffect` 成功 1 次、`drawRenderNode` 成功 1 次（`ap=1`），
  证明自建 RenderNode 路径本身可用；
- 后续帧第二次调用 `setRenderEffect` 失败，旧代码永久 `fail()` → `mode=0` → 实际看到的是
  PixelCopy 兜底玻璃（从底栏上方抓取一条带再翻转映射，所以上下反、位置偏上）。

4.0.94 修改：

- `CyrComposeGlassDraw`：RenderEffect **只挂一次**（`nodeEffect == effect` 时不再调用
  `setRenderEffect`）；RuntimeShader 的 uniform 原地更新，每帧重新录制 RenderNode 后直接
  `drawRenderNode` 即可实时变化。
- 单帧失败不再永久失败：新增 `lastDrawOk`，`isDrawPathAlive()` 要求最新一帧成功；
  失败帧自动回退 PixelCopy，下一帧继续重试自建路径，成功后自动停用 PixelCopy。
- 保留首个错误信息（`firstError`）与失败原因（`why=`），HUD 增加 `ok=`；不再被后续空状态覆盖。
- PixelCopy 兜底着色器 `sampleCap` 改为**不翻转**的直接映射（取消上下镜像；仍受限于只能采样
  底栏上方内容带，所以位置略偏上是兜底固有问题，自建 RenderNode 路径成功时不会出现）。
- 版本 4.0.94 / versionCode 171。
