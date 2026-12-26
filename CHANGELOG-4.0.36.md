# CyrilMusic 3.63-ai-4.0.36

## 多轨编辑：多声道入口修正 + 卡顿优化

### 多声道编辑入口
- 「多声道」按钮改为**常驻显示**，位于多轨编辑器右上角控制行：`多声道｜回退｜前进｜CYL 3D·EQ`（左侧紧邻「回退」，72×40dp 胶囊）。
- 不再因为当前工程只有立体声（≤2 声道）就把按钮隐藏。点击后：
  - 工程里有 3~8 声道片段：进入逐声道编辑面板（-24~+24 dB 独立增益、静音、立体声试听任意声道、全部重置、切换片段），显示声道布局（5.1 / 7.1 等）。
  - 纯立体声 / 单声道工程：弹出说明面板，明确提示当前片段声道数，以及如何导入多声道 WAV / FLAC / CYL 后使用逐声道编辑，不再只弹一句 toast 或毫无反应。

### 多轨编辑延迟优化
- `EditorScreenKt` 每次 Compose 重组都会调用 `DspButton.attach / CyrUndo.attach / CyrMultiChannel.attach`，现改为已挂载时 O(1) 立即返回：
  - 不再每帧 `findViewWithTag` 遍历视图树（DspButton / CyrChannelMeter）。
  - 不再每帧对「回退 / 前进」做 `setEnabled / setAlpha` 重绘（CyrUndo）。
  - 不再每 650ms 在 UI 线程反射扫描工程声道数、反复 `setVisibility`（CyrMultiChannel）。
- `CyrChannelMeter` 电平浮层：
  - 去掉所有工程都常驻的 33ms（30Hz）UI 线程循环与反射扫描；
  - 立体声工程只做 800ms 一次的轻量声道检测并保持 `GONE`；
  - 仅 >2 声道工程才以 66ms（15Hz）刷新，暂停时降低重算频率；
  - 离开多轨编辑界面时立即停止 Handler 并移除浮层，不再后台常驻。
- `CyrFfmpeg.projectChannels / projectLevels / multiChannelClips / selectedClip / clipChannelsOf` 改为直接访问 Project / Track / Clip 模型，去掉 UI 热路径的反射调用。
- 分割/裁剪产生的多声道派生缓冲复用父缓冲峰值包络切片，避免电平表刷新时在 UI 线程读取磁盘。

### 验证
- Java 8 / Android 34 编译通过，构建签名通过；未改动撤销/重做与音频编解码逻辑。
- 版本 3.63-ai-4.0.36 / versionCode 113。
