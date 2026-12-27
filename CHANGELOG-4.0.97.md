# CyrilMusic 4.0.97 (versionCode 174)

## Clear 玻璃底栏
- 边缘色散强度由 0.95 下调到 0.70（仍为 Glasmio 原版 7 波段 `nativeGlassAberrate` 采样），保留折射但收敛彩虹边。
- 手指在底栏移动的白光发散改为 **AGSL 着色器真实光学计算**，删除全部 Canvas 绘制伪光晕/放射线：
  - 凸面透镜隆起位移，采样位置向手指方向弯折，色散随位移同步放大；
  - 镜面热点 + 双层高斯散射 + 随移动速度外扩的焦散环/外晕，沿移动前缘增强；
  - 抬手后能量自然衰减，离开底栏自动归零。
- 触摸事件仍由 Window.Callback 全局观察，不抢导航按钮点击。

## 歌曲库 / 队列页搜索框
- 新增 `CyrSearchGlassDraw.withSearchGlass(Modifier)`：Compose GlobalPositionAware 节点上报搜索框根坐标到 Clear 着色器，复用同一套 Clear 材质（折射 + 色散 + 高光完成项），不新增任何绘制层。
- 在 `QueueScreenKt` 与 `LibraryScreenKt` 的 OutlinedTextField Modifier 链挂接。

## CYR 界面换背景无法打开修复
- 选图回调写出 `cyr.bg` 后，`Wallpaper.load → blur` 对 `Bitmap.createScaledBitmap` 返回的不可变 Bitmap 调用 `setPixels` 抛 `IllegalStateException`，导致 `Failure delivering result (request=1008)`，且破坏性偏好已落盘，之后每次启动 MainActivity 均崩。
- 新增 `CyrBgFix.ensureMutable(Bitmap)`，在 `Wallpaper` 缩放后强制拷贝为可变 ARGB_8888；同时避免新的致命崩溃循环。

## 其他
- 移除 4.0.95 遗留的渲染诊断 HUD。
- Compose 实时玻璃路径生效时不再每 60ms 强制整窗重绘。
