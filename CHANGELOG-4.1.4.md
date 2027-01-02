# CyrilMusic 4.1.4 (versionCode 181)

## 1. 多轨编辑界面：去掉按钮外层方框
- 4.1.3 将按钮背景替换为 Glasmio Clear 胶囊玻璃后，旧的 `BorderKt.border` 仍按原 RoundedCornerShape 画外框，形成「内层胶囊玻璃 + 外层方框」。
- 新增 `CyrEditorGlass.border(Modifier,float,long,Shape)`：开启玻璃界面时直接返回原 Modifier 不画外框；关闭玻璃/一键还原时转发原 `BorderKt.border-xT4_qwU`。
- 替换位置：顶部/底部工具栏与播放控制按钮 `BarsKt.TBtn`（16748）、时间码框 `TransportBarView`（19415）、音轨头 M/S/R 按钮 `TimelineViewsKt.MSRButton`（857），以及 EQ 界面 BandChip / SmallChip / TypeChip 芯片按钮。
- 弹窗、面板、菜单、轨道/时间线容器的边框保留，仍由玻璃背景承担层次。

## 2. 播放页新增「黑胶唱片机」结构
- 新增 `CyrVinylView` 自定义 View：黑色大黑胶唱片（径向明暗 + 34 圈同心沟槽 + 旋转 SweepGradient 高光 + 外缘高光/暗边）、中央圆形专辑封面（随唱片旋转，无封面时显示渐变圆底+音符）、上/下弧白色四角星光缓慢闪烁、右侧唱臂底座/配重/竖杆/弯折肘部/唱头唱针（播放时落在唱片上，暂停时抬起归位）；唱片带动画起停缓动。
- 新增 `CyrVinylKt.Cover(...)` 包装原 `CommonKt.CoverArt-djqs-MU`：开启时用 Compose `AndroidView` 按原封面尺寸/圆角嵌入 `CyrVinylView`，关闭时原样转发旧版方形封面。替换竖屏 `NowPlayingScreen$3$1$1` 与横屏 `$3$2` 两处封面调用。
- 新增 `CyrVinylState`：沿用 AppContainer→PlaybackManager→StateFlow<PlaybackUi> 反射读取 isPlaying（120ms 缓存），失败退回 CyrPcmBus 实时流探测；暂停/后台时停止旋转并降低刷新频率减少耗电。
- 新增 `CyrVinylPrefs`（SharedPreferences `cyril_vinyl_player`）与 `CyrVinylSettingsClick` 弹窗；设置 → 界面 → **播放页唱片机** 可调：样式（关闭/黑胶唱片机，默认开启）、播放时旋转唱片、显示唱臂与底座、显示唱片星光、旋转速度 25%~200%（默认 100%）。设置改动即时生效无需重启，关闭唱片机时原地退回普通圆角方形封面。

## 3. 修复：多轨编辑界面返回播放页后「能量频谱」按钮残留
- 原因：4.1.3 起播放页与多轨编辑器复用同一个 MainActivity；`DspButton.attach/CyrSpectrum.attach/CyrChannelMeter.attach` 把「能量频谱」「CYL 3D · EQ」按钮和电平表通过 `addContentView` 挂在 MainActivity 窗口上，但 EditorScreen 的 `DisposableEffect.onDispose` 之前只清理了 CyrUndo/CyrMultiChannel/CyrFusionFx/CyrSpatial，没有移除这三个叠加 View，导致返回播放页时它们留在窗口顶层。
- 修复：新增 `CyrSpectrum.detach()`（同时关闭频谱弹窗、移除按钮）与 `DspButton.detach()`（移除 CYL 按钮、电平表并联动清理频谱按钮）；在 `EditorScreenKt$EditorScreen$4$invoke$$inlined$onDispose$1` 的 `dispose()` 中调用。离开编辑器回到播放主界面后不再残留任何编辑页顶部按钮。

## 4. 底行栏为玻璃样式时，音频可视化直接显示在玻璃内部
- `CyrVisualizerView`：当底栏为 Clear 玻璃样式（`nav_clear_glass=true`，默认）时，频谱不再按全宽 128dp 显示在底栏背后，而是按与 `CyrNavClearView` 完全一致的底栏几何（BottomBarSize.inset、左右 10dp、上 2dp、下 6dp、胶囊圆角）裁切进玻璃胶囊内部：左右内缩留边、纵向铺满胶囊内高并保留上下 2.5dp 内边距，64 段渐变柱条从胶囊底部向上生长。
- 频谱仍画进底栏 Clear 玻璃的同一个 RenderNode 录制画布，由原版 AGSL 实时折射与 7 段色散处理，因此柱条真正位于玻璃内部并随玻璃光学弯曲；导航图标仍绘制在玻璃之上的原 Compose 层。
- 关闭 Clear 底行栏（旧版渐变）或一键还原旧版界面时，恢复原来的全宽底部频谱带。

## 5. 版本
- versionName: 3.63-ai-4.1.4，versionCode: 181。
