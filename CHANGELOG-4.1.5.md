# CyrilMusic 3.63-ai 4.1.5（versionCode 182）

## 修复启动闪退（ComposeRuntimeError）
- 4.1.4 中播放页封面通过 Java `CyrVinylKt.Cover` 手动 `startReplaceableGroup/endReplaceableGroup` 再反射调用 Compose `AndroidView`，分组与异常路径可能不匹配，导致启动即抛出 `ComposeRuntimeError`。
- 4.1.5 改为 `smali_classes5/com/cyril/app/CyrVinylCompose.smali` 直接调用 Compose：
  - 唱片机开启：直接调用 `AndroidView_androidKt.AndroidView(factory, Modifier.size(sizeDp), updater, composer, changed, changed2)` 嵌入 `CyrVinylView`；
  - 唱片机关闭：直接调用原版 `CommonKt.CoverArt-djqs-MU`；
  - 不再由 Java 层操作 Compose 分组，也不再使用反射。
- `CyrVinylView` 构造、偏好读取、封面路径检查与 `onDraw` 全部加 Throwable 兜底；`CyrVinylFactory.invoke` 创建视图失败时退回普通 `View`，避免异常穿透到 applyChanges。
- 删除 4.1.4 的 `CyrVinylKt.java`。

## 保留 4.1.4 功能
- 多轨编辑按钮去除外层方框；
- 播放页黑胶唱片机（设置 → 界面 → 播放页唱片机可调）；
- 退出多轨编辑移除能量频谱/电平/DSP 按钮；
- Clear 玻璃底栏内部显示音频可视化频谱。
