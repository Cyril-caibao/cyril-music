# CyrilMusic 4.1.1 (versionCode 178)

## 歌曲库 / 队列搜索框：改为 Glasmio Search 页原版 Navigation Regular 玻璃
- 经核对 Glasmio 原版源码，截图中的 Search 页搜索框来自 `GlasmioFloatingSearch → GlasmioSearchToolbar → GlassSurface(shape = Capsule(), style = GlassSurfaceStyle.Navigation)`，默认 `material = null`，解析为 **Regular 导航玻璃**（不是 Clear，也没有 7 段色散）。
- 4.1.0 的 Clear 方案（彩色色散 + Material 白色描边）与用户截图不符，本轮整体替换。
- 按源码逐参数照抄：
  - 材质：`material = null`（Regular）、`darkFraction = 1`、`saturation = 1.30`、`black = 0.125`、`white = 1.125`、`luminanceRollOff = 0.4`（`regularGlassDiffusionRollOff(.4, .5)`）；
  - 几何：`extent = 44dp` → `blurRadius = 5dp`、`innerHeight = 11dp`、`innerAmount = 22dp`、`outerHeight = 16dp`、`outerAmount = 16dp`、`captureScale = .5`、`mainBlurAlpha = 0`；胶囊形状 `Capsule()`（圆角 = 高度一半）；
  - 填充/完成：`regularGlassDiffusionFillWeights` dark = darken .9 / lighten 0 / normal .5、fillRadius 8dp、outerOpacity .6；`nativeCompletionAppearance` 使用 `cgBackgroundCompletion(..., 1.0, -0.3)`、`nativeCompletionHighlightMask`（顶部高光）、`nativeGlassRingCoverage` 内环、`cgStrokeKeyFill` 边缘 key/fill；
  - 深色面色矩阵完整包含 luminanceRollOff（此前公共函数省略，本轮搜索框专用函数补齐）。
- 搜索框文字/图标像 Glasmio 一样绘制在玻璃之上（不参与面色矩阵），Material 的白色描边通过把内容采样点夹在胶囊内 1.5dp 处彻底跳过。
- 两处搜索栏（歌曲库“在该列表中搜索…”、队列“在该队列中搜索…”）共用同一 `CyrSearchGlassDraw` 节点，修复 4.1.0 仍是白描边胶囊 + 彩色色散的问题。

## 保留
- 底栏 Clear 玻璃与触摸白光收紧（作用半径 78dp、已删除外圈大光圈/宽幅 halo）。
- CYR 换背景修复、4.0.98 AGSL 保留字修复。
