# CyrilMusic 4.0.91（versionCode 168）变更日志

## 修复：4.0.90 底部导航栏 Clear 玻璃完全消失

4.0.90 把底栏 Clear 玻璃切到 Compose 根内容 Column 的 `graphicsLayer { renderEffect = ... }`
实时 RenderEffect（Glasmio 原版同款机制），但实测底栏玻璃完全不可见。排查后修复如下：

1. **AGSL 类型/兼容性（核心修复）**
   - `CyrComposeClearGlass` / `CyrGlasmioGlass` / `CyrNavClearView` 中所有 shader 字符串改为纯 ASCII
     （去掉 shader 内中文注释），避免设备 AGSL 编译器拒收。
   - 所有 `content.eval()` / `uSrc.eval()` 结果按 Glasmio 原版写法显式 `float4(...)` 转换
     （如 `float4 filtered = float4(content.eval(samplePos));`），`half4` 与 `float` 不再隐式混算，
     返回值统一 `half4(float4(...))`，`clamp` 显式使用 `float3` 上下界。
   - 完全按 Glasmio 原版函数语义重写 `CyrNativeClearGlsl.java`：只保留实际使用的函数、全 ASCII、
     数值与顺序不变（`GlassSdf.glassBoundaryField`、`nativeGlassDisplacement`、
     `nativeHighlightStrip/Angular/Bias`、`nativeGlassShapeCoverage/StrokeKeyFill`、
     `nativeCasdfHighlightCoverage`、`ClearHighlight/RegularHighlight`、
     `endpoint_navigationMaterialFaceRaw`、`nativeGlassBackgroundCompletion`、
     `nativeCompletionHighlightMask/Appearance`）。

2. **渲染状态与兜底**
   - `CyrComposeClearGlass` 着色器初始 `uEnabled=1`，并在 `CyrNavClearView.onAttachedToWindow`
     先同步开关，`onSizeChanged`/`onDraw` 在首帧绘制前写入底栏胶囊几何，避免首帧以禁用态缓存。
   - 去掉 `onDetachedFromWindow` 里关闭 `uEnabled` 的逻辑（避免新旧页面重叠时把新页面的玻璃关掉）。
   - 新增失败检测：shader uniform 写入/初始化任一步抛异常即标记 `failed`，`CyrNavClearView`
     会在 recheck 中自动切回 PixelCopy + 同一套原版 Clear 公式的兜底渲染，并继续 60ms 刷新。
   - 兜底 shader 同样改为显式 `float4`/`half4` 转换与纯 ASCII。

## 保留不变

- 实时逐帧刷新主路径：Column `graphicsLayer` + `RenderEffect.createRuntimeShaderEffect`（无截图轮询）。
- 真实设置页「歌曲库及标签」→「界面」分区的「玻璃界面与材质设置」与「一键恢复旧版界面」保留。
- Clear 配方：18dp/32.5dp 内折射、CASDF 超椭圆场、Clear 面色 sat=1.06/black=.125/white=1.08、
  CASDF key/fill、ClearHighlight 矩阵、`nativeGlassBackgroundCompletion`（key、-0.3 bias）。
- CYR 编码页 Clear / Regular dark 同样使用修正后的原版公式。

## 说明

- 本环境无 Android 真机/模拟器，AGSL 无法离线编译验证；本版通过完整 javac + d8 + apktool 构建与
  APK 内 classes16.dex 字符串校验，未做真机渲染验证。
- GitHub 提交仍按用户要求暂缓，远端保持 v4.0.73。