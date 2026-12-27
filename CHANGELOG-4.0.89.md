# CyrilMusic 4.0.89（versionCode 166）

## 真实设置页新增入口（歌曲库及标签 → 界面）
- 新增「玻璃界面与材质设置」行：点击进入完整设置页（Glasmio 新 CYR 玻璃开关 / Clear 底栏开关 / 旧版液态玻璃开关）。
- 新增「一键恢复旧版界面」行：一点立即关闭 Glasmio 新 CYR 玻璃与 Clear 底栏，并恢复旧版液态玻璃开关；底栏立即恢复，CYR 编码页重启 App 后回到 4.0.86 旧版界面。
- 4.0.86 旧版界面完整保留，并未删除；旧版与新版的切换开关都在设置中。

## Clear 玻璃按 Glasmio 原版源码重做边缘折射
- 参考完整 Glasmio 源码（NativeGlassRefraction / NavigationGlassGeometry / GlassSurface / GlassBackdrop）。
- CYR 编码页 Clear / Regular：采样清晰背景时补上 MainActivity 的 scrim 竖向压暗（40%→30%→65%），玻璃颜色与周围实际可见背景一致，不再出现发亮色块。
- 播放页底部 Clear 导航栏：不再只是白膜高光。新增 PixelCopy 定时采集底栏正上方真实页面内容带（不含底栏自身与图标），在 AGSL RuntimeShader 中按 Glasmio Clear 参数渲染：
  - 0.75dp 微扩散（内部约 10% 淡白膜，透出实时歌词/频谱/可视化）；
  - 18pt 内缘高度、32.5pt 位移的 nativeGlassDisplacement 内缘折射，边缘内容真实弯折放大；
  - 7 段光谱色散、Clear 面色矩阵（饱和度 1.06、黑位 0.125、白位 1.08）、CASDF 高光与 vibrantClear；
  - 每 0.7 秒刷新，滚动/切歌自动跟随；不拦截触摸，不遮挡底栏图标；老设备或采集失败自动回退到膜+高光兜底。
