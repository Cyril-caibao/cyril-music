# CyrilMusic 4.0.96 (2026-12-27)

## 新增：底栏 Clear 玻璃边缘强色散
- 按 Glasmio 原版 `render/optics/NativeGlassRefraction.kt` 的 `nativeGlassAberrate`（7 波段光谱采样）逐行移植到 `CyrComposeClearGlass` 的 AGSL 着色器（`cgAberrateStraight` / `cgAberrate`）。
- 在边缘折射带内（`abs(disp) > 0.001`）以 `chromaDelta = n * disp * 0.95` 做 7 波段色散采样，红/绿/蓝沿法线方向拉开，形成明显彩虹色边；内部 disp=0 仍单次采样保持清晰。

## 新增：底栏手指移动白光发散
- `CyrNavClearView` 通过 `Window.Callback` 动态代理全局监听 `dispatchTouchEvent`（不影响原有触摸分发、导航图标点击照常），手指落在底栏胶囊或其上方接近区即可触发。
- 触摸移动时能量/速度累加，绘制层（位于玻璃之上、导航图标之下，裁剪在胶囊内）使用加法混合绘制：外层柔光晕 + 中心亮核 + 16 条随移动方向增强拉长的放射光线；抬手后约 0.5 秒自然淡出。
- 动画仅在有发光时以帧回调驱动，静止时无开销。

## 修复：CYR 界面换背景后无法再次打开
- 根因：`MainActivity.onActivityResult` 选图后先把 `content://` URI 写入 `SharedPreferences("cyr").bg`，随后 `applyBackground()` 调 `Wallpaper.load` → `Wallpaper.blur`。`Bitmap.createScaledBitmap` 在目标尺寸与源尺寸相同时直接返回 BitmapFactory 解码出的不可变 Bitmap，`boxBlur` 对其 `setPixels` 抛 `IllegalStateException: Bitmap is immutable`，导致「Failure delivering result」；因为 bg 已保存，之后每次启动 MainActivity 的 `applyBackground()` 都在同一处崩溃（Unable to start activity ... MainActivity）。
- 修复：新增 `CyrBgFix.ensureMutable(Bitmap)`，并在 `Wallpaper.blur` 的 `createScaledBitmap` 后保证拿到可变 ARGB_8888 位图（不可变则 copy 一份），smali 已打补丁。

## 其它
- 移除 4.0.93/4.0.94 的顶部黑色诊断 HUD。
- 自建实时 RenderNode 路径生效时不再每 60ms 强制 `invalidate()` 整窗重绘；仅兜底 PixelCopy 模式继续 60ms 刷新。
- 版本号 versionCode 173 / versionName 3.63-ai-4.0.96。
