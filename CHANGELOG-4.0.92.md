# CyrilMusic 4.0.92（versionCode 169）

## 底栏 Clear 玻璃：改为自建 RenderNode 实时渲染（绕过旧版 Compose RenderNodeLayer）

4.0.90/4.0.91 用 `graphicsLayer { renderEffect = ... }` 挂到页面内容 Column，实机完全不出玻璃。
4.0.92 不再依赖旧版 Compose 的 `RenderNodeLayer`：

- 新增 `CyrComposeGlassDraw`（`ModifierNodeElement` + `Modifier.Node` + `DrawModifierNode`，
  与 Compose 自带 `drawWithContent` 同一种节点形态）挂到页面内容 Column 上。
- 每次绘制时：`RenderNode.beginRecording(w, h)` 录制 Column 内容 → 通过
  `DrawContext.setCanvas(AndroidCanvas_androidKt.Canvas(rec))` 把子内容录进自己的 RenderNode →
  `endRecording()` → `setRenderEffect(CyrComposeClearGlass.nativeEffect())` →
  `nativeCanvas.drawRenderNode(node)` 回放。NavigationBar 图标在兄弟节点之后绘制，保持在玻璃之上。
- 等价于 Glasmio 原版 `DrawBackdropModifier` 的“录制页面内容 → RenderEffect → 回放”三层结构；
  每帧随 Compose 重绘重新录制，Shader uniform 实时生效（非 PixelCopy 截图轮询）。
- `CyrComposeClearGlass` 暴露 `nativeEffect()`（framework `RenderEffect`）与 `geoW()/geoH()`；
  `asComposeRenderEffect` 返回 null 不再视为失败（新路径不需要 Compose 包装）。
- RenderNode 录制/回放异常时调用 `CyrComposeClearGlass.fail()`，`CyrNavClearView` 的 recheck 会
  自动切回 PixelCopy 兜底路径。
- 旧 `CyrComposeGlassLayer` 保留但不再挂载；PixelCopy 兜底与旧版底栏开关保持不变。

## 语言说明

Glasmio 原版是 Android Kotlin + AGSL 着色器；本工程同为 Android/JVM + AGSL，最终都是同一套
Android `RenderNode`/`RuntimeShader` API 与同一份逐行移植的 AGSL 公式（`CyrNativeClearGlsl`）。
当前 apktool 构建链没有 Kotlin 编译器，新增代码用 Java 编写并编译成完全相同的 JVM 字节码，
不引入也不缺失任何“原版语言”；差异只在承载 RenderEffect 的节点实现方式。
