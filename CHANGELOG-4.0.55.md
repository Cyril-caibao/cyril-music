# CyrilMusic 3.63-ai-4.0.55 (versionCode 132)

- 能量频谱开启后的 Toast 延迟到下一帧绘制后弹出，并附带诊断信息：版本号、drawForPeaks 调用次数、显式 Clip 传入次数、成功绘制次数、阶段（关闭/无Clip/取Canvas异常/已绘制等）、缓存数量、Compose Tick 状态以及最近一次异常。
- 用于确认设备实际安装版本以及绘制链路在哪一步退出；正常后下一版移除诊断 Toast。
