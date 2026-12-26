# CyrilMusic 3.63-ai-4.0.54 (versionCode 131)

## 修复 4.0.53 能量频谱开关的显示问题
- **开启后仍显示波形**：
  - 4.0.53 用 `Project.notifyChanged()` 试图触发重绘，但 `WaveClipView` 参数稳定时会被 Compose 跳过，`WaveDrawKt.drawWaveform` 的 Canvas 绘制 lambda 不会重新执行。
  - 4.0.54 在 `CyrSpectrogram` 内新增 Compose `MutableState<Integer>` 重绘信号 `TICK`；`drawForPeaks` 每次绘制都读取它，使每个片段 Canvas 订阅该 State；切换开关或后台位图完成时递增 `TICK`，所有片段立即重绘，不再依赖整棵编辑器重组。
  - 同时在 `WaveClipView$4` 调用 `WaveDrawKt.drawWaveform` 前通过 `CyrSpectrogram.setCurrentClip(clip)`（ThreadLocal）直接传入当前 Clip，不再在绘制线程里遍历 `Project.getTracks()` 反查 `peaks`，避免查不到片段而静默回退原波形。
- **切回波形后片段空白**：移除了切换时对 `Project.notifyChanged()` 的调用，避免编辑器重组重建 Canvas 后出现空帧；关闭时 `drawForPeaks` 返回 false，走原始 `WaveDrawKt` 波形绘制路径。
- **错误可见性**：开启频谱时绘制异常不再静默回退波形，而是在片段内用红字显示异常类型/消息，便于定位；`drawClip` 的 `Canvas.save/restore` 改为 `try/finally` 保证画布栈平衡。
- 保留：所有轨道波形原地切换为彩色能量频谱（时间 × 对数频率热图）、轨道位置不变、再点一次恢复、长按按钮打开旧版实时频谱弹窗。
