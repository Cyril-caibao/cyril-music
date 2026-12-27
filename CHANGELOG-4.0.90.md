# CyrilMusic 4.0.90（versionCode 167）

## 底部导航栏 Clear 玻璃：按 Glasmio 原版源码重做 + 实时逐帧刷新

- 4.0.89 的 PixelCopy 每 0.7 秒抓条带轮询已从主路径移除；Android 13+ 改为在 Compose 根内容 Column 的 `graphicsLayer { renderEffect = ... }` 上挂 `RenderEffect.createRuntimeShaderEffect`，每帧直接读取当前页面图层内容，不再有截图延迟。
- `CyrNavClearView` 在主路径只做透明几何探针：同步底栏胶囊的 left/top/宽/高/圆角/密度到 RenderEffect 着色器，并触发重绘；不拦截触摸。
- 兜底路径（API < 33 或设备无法创建 RuntimeShader/RenderEffect）：仍用 PixelCopy（约 60ms，原 700ms），shader 改成与主路径同一套 Glasmio Clear 公式。
- 旧版开关保持不变：`nav_clear_glass=false` 仍绘制 4.0.86 旧版底部渐变；真实设置页「歌曲库及标签 → 界面」里的「一键恢复旧版界面」仍可切回旧版 Glass 界面（`glasmio_ui=false`）。

## 严格照 Glasmio 源码的 Clear 光学（CyrNativeClearGlsl.java）

- 轮廓/法线：`GlassSdf.kt` 的 `glassBoundaryField` 超椭圆 CASDF（`cgBoundaryField`）。
- 折射：`NativeGlassDisplacement` 原式，Clear profile 为 0.75dp / 18dp 高 / 32.5dp 位移 / 外缘 6.25dp / 10dp；`signedAmount = -innerAmount * density`（内折射）。
- **去掉上一版自创内容**：
  - 删除 5 点采样模糊（非 Glasmio 代码）；
  - 删除 7 段光谱色散（原版 Clear 默认路径没有）；
  - 删除 10% 白膜（原版 Clear 面色 alpha=1）；
  - 删除 SDR raw 路径中不应存在的 working↔native gamma 转换。
- **补齐原版 Completion 完整合成**：
  - `endpoint_navigationMaterialFaceRaw`：Clear 面色 `sat=1.06, black=.125, white=1.08, faceFill alpha=0, luminanceRollOff=0`；
  - `nativeGlassShapeCoverage` / `nativeGlassStrokeKeyFill`（.5333dp 高度、阈值 `cos(1.3089969389957472)=0.2588190451`、0.5 bias）；
  - `nativeGlassBackgroundCompletion` 的 `min(originalFace, original)`、faceOpacity=1、colorBias=-0.3、alpha 扩展与相对色扣减；
  - `nativeCompletionHighlightMask`（8dp+1 截止、ClearHighlight 矩阵、clamp -0.75..1.2、topHighlight alpha=1 / angle=0 / curvature=.75）；
  - 完整 Clear 合成 `cgCompleteClear`，并同时支持 Regular(dark) `cgCompleteRegularDark`。
- Compose 主路径在单遍 shader 里同时采样 `filtered`（折射后）与 `original`（原像素），按原版 Completion 计算后按 `SRC_OVER` 叠回原始内容；SDR raw 语义与原版一致。

## 已知架构适配说明

- Glasmio 原版有 `drawBackdrop` 独立 backdrop 图层与多层 RenderEffect 的 13-tap mip pyramid；CyrilMusic 使用的旧 Compose 版本没有该 API。4.0.90 用根内容 Column 图层单遍实现同一套 `nativeGlassDisplacement` + `nativeGlassCompletion` 公式，折射/面色/边缘 key-fill/高光均照源码；原版 Clear 0.75dp 的 mip 扩散未在多级 RenderEffect 中展开（不再用自创卷积核代替），单遍采用 ray LOD0 采样。
- 无真机/模拟器，AGSL 与 RenderEffect 仅完成 Java 编译、完整构建与静态核对，未做真机画面验收。

## 构建信息

- 包名：`com.multitrack.app`
- versionCode：`167`
- versionName：`3.63-ai-4.0.90`
- 签名证书 SHA-256：`86cd71ff1078f567925a61e7a3db62d3780adcccf569dcf34c4cde5e646e7823`
- 本次未执行任何 GitHub 推送/Release 操作（等待明确批准）。