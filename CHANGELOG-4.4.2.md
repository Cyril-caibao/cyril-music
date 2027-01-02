# CyrilMusic 4.4.2（versionCode 203）

**问题：4.4.1 把底栏色散关掉后，用户反馈「底栏色散没了！」；主播放界面底部 Clear 玻璃的硬边分层仍需在保留色散的前提下修掉（其他页面正常，只有主播放界面出现）。**

原因定位：
- 主播放页的背景层是半透明叠色（录制进 RenderEffect 的内容 alpha 约 0.87），其他页面背景是不透明纯色。
- 4.0.97 起底栏 Clear 玻璃常驻 7 段光谱色散（`DISPERSION_FACTOR = 0.70`），色散带（`heightPx = 18dp`）内走 `cgAberrate`，带外走普通采样。
- `cgAberrate` 按 Glasmio 原版逐字返回 `half4(result.r * alpha, result.g * alpha, result.b, alpha * alpha)`——这是给**不透明输入**（alpha=1）写的预乘混排。主播放页 alpha<1 时，`cgStraight` 又把颜色除以 alpha，等于 r/g 被放大 1/alpha、蓝色被放大 1/alpha²，整条 18dp 带比内部亮约 15%~30%，在色散带边界（sd = -18dp，屏幕上距胶囊边约 40px）形成一圈与胶囊轮廓平行的矩形硬边。其他页面 alpha=1，所以看不出分层。
- 4.4.1 直接关掉静态色散（`DISPERSION_FACTOR = 0.0`）虽然消了分层，但也把底栏色散去掉了，不符合预期。

修复（只改色散函数的 alpha 还原，并恢复色散系数；折射/Completion/高光/几何/触摸逻辑都没动）：
- `CyrComposeClearGlass` 中 `cgAberrate` 返回值由 `half4(result.r * alpha, result.g * alpha, result.b, alpha * alpha)` 改为正确预乘的 `half4(result * alpha, alpha)`：
  - 输入 alpha=1（其他页面）时与原版 Glasmio 输出完全一致；7 段光谱采样、位移量、权重全部保持原样。
  - 输入 alpha<1（主播放页）时 `cgStraight(filtered)` 还原出的颜色与带外普通采样一致，色散带边界不再跳变，分层硬边消失；色散本身的红/绿/蓝错位条纹保留。
- `DISPERSION_FACTOR` 由 `0.0f` 恢复为 `0.70f`，主播放界面与搜索框底栏恢复 7 段色散。
- 手指按压透镜的色散与白光/焦散逻辑不变。

版本：`3.63-ai-4.4.2` / `versionCode 203`，签名不变，可覆盖安装。
