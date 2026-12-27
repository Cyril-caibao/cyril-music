# CyrilMusic 4.0.95 (2026-12-27)

## 修复：底栏 Clear 玻璃“消失”（HUD 全绿但无玻璃）
- 根因：`RenderEffect.createRuntimeShaderEffect(shader, "content")` 在创建时就把 RuntimeShader 当时的 uniform 值快照进 Skia runtime shader builder。4.0.92–4.0.94 在 `CyrComposeClearGlass.Api33.init()` 里以 `uOrigin=(0,0) / uSize=(0,0)` 创建了 Effect，之后 `CyrNavClearView.updateGeometry()` 再 `shader.setFloatUniform(...)` 只改了 RuntimeShader 对象，Effect 内快照仍是 0 → 着色器里 `q = coord - 0` 永远超出 `uSize=(0,0)+pad` → 走 `return content.eval(coord)` 直通，所以每帧录制/回放都成功（calls/r/d 全绿）但视觉与原图一致。
- 对照 Glasmio 原版：`NavigationGlassFilter.input()` 每次都是先 `configure(shader)` 设 uniform，再 `RenderEffect.createRuntimeShaderEffect(shader, "content")` 新建 Effect。
- 改动（按原版做法）：
  - `CyrComposeClearGlass.Api33` 新增 `rebuild(enabled)`：设置 `uEnabled` 并重新 `createRuntimeShaderEffect` 生成新的 `nativeEffect` / `composeEffect`；`init()`、`setEnabled()`、`update()` 每次 uniform 变化后都调用 rebuild；`update()` 返回 false 时 `fail("updateRebuild")`。
  - `CyrComposeGlassDraw.GlassNode`：当 Effect 对象或尺寸变化时，新建 `RenderNode("CyrGlassContent")` 并在挂上新的 RenderEffect 后再录制/回放，不再对已入显示列表的节点重复 `setRenderEffect`；Effect 与尺寸不变时每帧重用同一节点重新录制实时内容再 `drawRenderNode`。
- 版本号：versionCode 172 / versionName 3.63-ai-4.0.95；诊断 HUD 暂时保留，待实机确认玻璃出现后移除。
