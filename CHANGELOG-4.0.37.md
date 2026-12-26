# CyrilMusic 3.63-ai-4.0.37

## 多声道编辑回归「效果 → 立体声声像」+ 创建三声道

### 入口调整
- 删除上一轮在多轨编辑右上角新增的悬浮「多声道」按钮（`CyrMultiChannel.attach` 现在只缓存 Activity/EditorState 并挂电平表，不再创建任何浮层按钮）。
- 在专业多轨编辑器的「效果 → 立体声声像」子菜单下新增两项：
  - **多声道编辑…**：打开多声道编辑面板；当前片段为 3~8 声道时逐声道调节增益 / 静音 / 监听，立体声片段显示创建三声道面板。
  - **创建三声道…**：打开创建三声道面板，可直接把当前立体声 / 单声道片段转换为 3 声道。
- 面板支持「切换片段」在不同片段间循环选择，不再要求必须先选中片段；没有选中时默认取工程第一个音频片段。

### 创建三声道
- 新增 `CyrFfmpeg.buildThreeChannelBuffer`：在后台线程把当前片段写成 3 声道 16bit WAV，声道顺序 **L / R / C**（与 `channelName` 对齐），中置 `C = (L + R) / 2`；单声道自动复制到 L/R 并生成 C。
- 生成的 3 声道 WAV 登记进 `CyrFfmpeg.SOURCES`，PcmBuffer 复用原 L/R float 数组避免长片段重复占内存；复用原峰值包络，不重复读盘。
- 创建动作接入撤销 / 重做（`CyrUndo.beforeChange` + `AudioBufferStore` 引用计数管理）：转换后可用「回退」恢复为原立体声片段。
- 转换完成后自动打开三声道逐声道编辑面板，可独立调节 L / R / C 的 -24~+24 dB 增益、静音、监听；多轨导出 WAV / FLAC / M4A 与 .cyl 均保留 3 声道。
- 创建在后台线程执行，对话框显示进度并禁用按钮，避免长音频卡 UI。

### 菜单注入实现
- `BarsKt.auGroups` 的「立体声声像」分组从 1 项扩展为 3 项：立体声扩展器(W)…、多声道编辑…、创建三声道…。
- 新增 `BarsKt$auGroups$mch` / `BarsKt$auGroups$mch3` 两个 Kotlin Function0 lambda，分别调用 `CyrMultiChannel.openFromMenu` / `openCreateThree`。

### 验证
- Java 8 / Android 34 编译通过；apktool 重建与 15 dex + classes16 注入、zipalign、apksigner 签名通过。
- 版本 3.63-ai-4.0.37 / versionCode 114。
