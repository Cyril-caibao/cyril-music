# CyrilMusic 4.0.98 (versionCode 175)

## 修复 4.0.97 Clear 玻璃整体退回旧兜底路径
- 根因：4.0.97 新增的 AGSL `main()` 里把局部变量命名为 `out`，`out` 是 SkSL/AGSL 保留关键字，`new RuntimeShader(SRC)` 编译失败 → `isSupported()` 返回 false → 整个实时 Clear RenderEffect 路径关闭，退回 4.0.93 的旧 PixelCopy 兜底玻璃，于是同时出现：
  - 底行透过内容偏上（旧兜底 shader 的偏移问题）；
  - 7 波段色散消失、手指触摸光学反馈消失（新着色器未运行，Canvas 假光又已删除）；
  - 歌曲库/队列两处搜索框的 Clear 玻璃区域也因主材质失效而完全不显示。
- 修复：变量改名 `res`；并用 Skia RuntimeEffect 离线编译校验通过全部 13 个 uniform
  （uOrigin/uSize/uRadius/uDensity/uEnabled/uSearchOrigin/uSearchSize/uSearchRadius/
  uSearchEnabled/uTouch/uGlow/uTouchDir/uTouchSpeed）。
- 同步保持色散系数 0.70、着色器内真实触摸光学（凸面折射位移 + 色散 + 镜面热点 + 柔光 + 焦散环）。

## 搜索框玻璃坐标上报加固
- `CyrSearchGlassDraw` 改用公开接口 `androidx.compose.ui.layout.LayoutCoordinates` 查找
  `getSize-YbymL2g`，避免在非 public 的具体实现类上反射触发 IllegalAccessException。

## CYR 换背景崩溃修复保持
- 4.0.97 的 `CyrBgFix.ensureMutable` 修复保留，用户已验证 CYR 面换背景可正常打开。
