# CyrilMusic 4.4.1（versionCode 202）

**问题：主播放界面底部导航 Clear 玻璃内出现一圈明显的矩形分层（距胶囊边缘约 18dp 处有硬边色差，顶部/底部/左右都有，其他页面不明显）。**

原因（对照 Glasmio 原版源码核查）：
- 本项目的底部 Clear 玻璃着色器在 4.0.97 里额外加入了**常驻 7 段光谱色散**（`DISPERSION_FACTOR = 0.70`）。Glasmio 原版 `nativeNavigationGlassFilter` 的 Clear 导航材质**默认没有静态色散**，色散只出现在手指按压的透镜折射（`chromaticAberration = true` 的 press lens）里。
- 这圈 18dp 正是 Clear 玻璃边界折射带（`heightPx = 18dp`）的宽度：带内 `chroma != 0` 会走 `cgAberrate` 的 7 段采样与预乘 alpha 混排，带外折射量为 0 走原始采样；主播放页的背景层是半透明叠色，`cgAberrate` 在 alpha < 1 时蓝色分量未乘 alpha、alpha 又被平方，导致这条 18dp 带整体比内部更亮，形成矩形硬边接缝。其他页面背景不透明所以看不出来。

修复（只做对齐 Glasmio 的最小改动，未改折射/Completion/高光/几何/触摸逻辑）：
- `CyrComposeClearGlass.DISPERSION_FACTOR` 由 `0.70f` 改为 `0.0f`，恢复 Glasmio Clear 默认：静态玻璃只做 18dp / 32.5dp 折射 + Clear 面色矩阵 + Completion 高光，不再走 7 段色散。
- 手指按压时的色散保留：触摸时 `chroma += push * 0.62`，与 Glasmio 按压透镜才开启 `chromaticAberration` 的行为一致。
- 搜索框 Clear 区域同步恢复无静态色散；`CyrNavClearView` 兜底路径本来就没有静态色散，不受影响。

版本：`3.63-ai-4.4.1` / `versionCode 202`，签名不变，可覆盖安装。
