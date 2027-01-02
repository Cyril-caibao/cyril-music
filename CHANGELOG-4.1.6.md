# CyrilMusic 3.63-ai 4.1.6（versionCode 183）

## 修复启动 NPE（Modifier null）
- 4.1.5 实机报错：`NullPointerException: Attempt to invoke interface method 'androidx.compose.ui.Modifier androidx.compose.ui.Modifier.then(...)'`。
- 根因：播放页调用 `CoverArt-djqs-MU(File, sizeDp, cornerDp, modifier, ...)` 时，`modifier` 参数为 `null`，并通过最后一个 int 参数（`$default` 掩码）的 `0x8` 位表示“使用默认 Modifier”；`0x4` 位表示“cornerDp 默认 4dp”。4.1.5 的 `CyrVinylCompose` 直接把 null 传给 `SizeKt.size`/`AndroidView`，Compose 内部 `Modifier.then(null)` 触发 NPE。
- 修复：`CyrVinylCompose.Cover` 在启用唱片机时先按 `$default` 掩码补全默认值：`0x8` 位或 modifier==null 时使用 `Modifier.Companion`；`0x4` 位时 cornerDp=4f；再执行 `Modifier.size(sizeDp)` 并调用 `AndroidView`。关闭唱片机时仍原样转发原版 `CoverArt`。

## 保留功能
- 4.1.4 全部功能：多轨编辑按钮去外方框、播放页黑胶唱片机（设置 → 界面 → 播放页唱片机）、退出多轨编辑清理能量频谱按钮、Clear 玻璃底栏内部显示频谱。
