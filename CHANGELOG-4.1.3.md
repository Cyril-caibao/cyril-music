# CyrilMusic 3.63-ai-4.1.3（versionCode 180）

- CYR 界面“播放”跳编辑界面修复：4.1.2 改用 CLEAR_TOP|SINGLE_TOP 复用已有 MainActivity 后，Compose 根路由 `editing` 是 remember 的本地状态，不会随新 Intent 重置，导致在编辑页状态下从 CYR 点“播放”仍停在编辑界面（反之点“多轨”也可能停在播放页）。
  - `DawSwitch.launch` 写入目标路由 extra `com.cyril.app.extra.EDITING`（false=播放页，true=多轨编辑页）。
  - `CyrilRoot` 创建时把路由 `MutableState` 注册到 `DawSwitch.routeState`。
  - `MainActivity.onNewIntent` 读取 extra 并更新已注册的路由状态，复用同一个 MainActivity 即时切换播放页/编辑页，不重建 Activity、不中断正在播放的歌曲。- 多轨编辑界面（Compose `EditorScreen`）Glasmio 玻璃化：
  - 之前 4.1.2 的编辑器玻璃只改到 View 版 `StemEditorActivity`（CYL 轻量编辑页），用户截图中的桌面式多轨界面是 Compose `EditorScreen`，完全没被覆盖；4.1.3 直接改造该界面。
  - 新增 `CyrEditorGlass`：MainActivity 窗口背景铺深蓝紫青 Glasmio 环境底图（AmbientDrawable）；`Palette` 深色常量转为半透明玻璃色板；49 处 Compose `BackgroundKt.background` 调用替换为 `CyrEditorGlass.bg/bgDefault/bgBrushDefault`。
  - 新增 `CyrEditorGlassDraw`（`DrawModifierNode + GlobalPositionAwareModifierNode`）：命中玻璃色板的节点用 `CyrGlasmioGlass.GDrawable` 真实 Clear/Regular RuntimeShader 绘制，按 `LayoutCoordinates.positionInWindow` 对齐窗口局部环境底图，得到真实模糊、边缘折射与色散；根背景透明露出窗口环境图，Clear 按钮/胶囊走 MODE_NAV（不叠黑 scrim，色散更通透）。
  - `CyrGlasmioGlass.createCompose` 增加窗口偏移采样；0dp 直角面板保持直角，不再被 GDrawable 默认成 26dp 圆角。
  - 设置页“一键还原原版界面”同样作用于多轨编辑器：关闭后 Palette 返回原色、背景回调原 `BackgroundKt`、窗口恢复 #1B1B1B。
