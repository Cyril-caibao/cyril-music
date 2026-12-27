# CyrilMusic 4.0.93（versionCode 170）

## 底栏 Clear 玻璃：自检 + 自动兜底 + 屏幕诊断条

4.0.92 自建 RenderNode 路径在实机仍未显示玻璃，且没有异常。4.0.93 先解决“再次出现底栏什么都没有”的风险，并让下一次截图直接暴露断点：

- `CyrComposeGlassDraw` 增加运行统计：`calls`（DrawModifierNode.draw 调用次数）、`r`（录制成功）、
  `s`（setRenderEffect 返回 true）、`d`（drawRenderNode 成功）、`ap`（已生效）、`err`（最后错误）。
  `RenderNode.setRenderEffect()` 返回 false 现在视为失败。
- `CyrComposeClearGlass` 增加 `isDrawPathAlive()`：只有 supported && !failed && geometryReady &&
  appliedOnce 才认为 RenderNode 路径已生效；同时记录 `initError`（RuntimeShader 初始化失败原因）。
- `CyrNavClearView`：
  - 只有 `isDrawPathAlive()` 时才把底栏交给 Compose RenderEffect 层；否则继续走 4.0.88/4.0.89 的
    PixelCopy 60ms 玻璃（`drawRefracted`），若 AGSL 也不可用则 `drawFallback` 白膜+亮边，保证底栏有玻璃。
  - tick 常驻（60ms），像素采集、重绘并触发窗口重绘；RenderNode 路径一生效就停止 PixelCopy。
  - onDraw 顶部绘制两行诊断 HUD（黑底白字）：
    `GL sup=… fail=… geo=WxH on=… init=… calls=… r=… s=… d=… ap=… err=…`
    `vw=… vh=… mode=… pref=… bar=l,t,w,h`
- 原版 Glasmio 源码完整附带在 `glasmio-upstream/`（含 glasmio-glass 的 DrawBackdropModifier、
  NavigationGlassFilter、GlassSdf、NativeGlassRefraction、NativeGlassEdges、NativeGlassCompletion、
  NativeGlassMipPyramid 等与 gradle 依赖声明），供逐行对照。

## 为什么不能直接编译原版 Kotlin

Glasmio 原版 `DrawBackdropModifier` 依赖 Compose 1.7+ 的 `androidx.compose.ui.graphics.layer.GraphicsLayer.record`
与 `drawBackdrop`，本 APK 内置的旧 Compose 没有该类；本工程是 apktool 重建的既有多 dex APK，
无法整体替换 Compose 运行时，因此把原版光学公式（AGSL）与渲染管线按相同语义移植到当前 Compose 可用的
`DrawModifierNode` + Android `RenderNode` 上，原版源码与依赖已随包附带。
