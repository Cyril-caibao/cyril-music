# CyrilMusic 4.0.87 更新日志

## 歌词触发特效新增 5 类（共 25 类）
- **流星**：夜空星点背景，多颗发光流星带渐细尾迹与十字星芒斜划屏幕，触发词「流星 / 流星雨 / meteor / shooting star」等（原「流星/meteor/comet」从星光移到流星）。
- **蝴蝶**：彩色蝴蝶成双扇动翅膀自下而上翩飞，带翅脉、斑点与柔光，触发词「蝴蝶 / 蝶 / 彩蝶 / butterfly」等。
- **云朵**：多层白蓝柔云缓慢横移，云隙微光闪烁 + 淡蓝天空渐变，触发词「云 / 白云 / 云朵 / 云端 / cloud」等。
- **音符**：七色矢量音符（八分 / 双联 / 四分）伴随柔光上升，外加五线谱流光丝带，触发词「旋律 / 音符 / 琴声 / 歌声 / melody / piano / song」等。
- **霓虹**：霓虹光环 / 光条 / 三角边沿三色辉光（宽光晕 + 亮芯 + 白芯）闪烁漂浮，夜空紫蓝底 + 地平线霓虹光带，触发词「霓虹 / 霓虹灯 / 赛博 / 激光 / neon / cyber」等。
- 明确意象词（流星、蝴蝶、云朵、音符、霓虹）与彩虹、极光、萤火一样不会被句首「雨 / 光 / 风」等通用单字抢走。

## CYR 编码界面全面改用 Glasmio 玻璃组件
- 下载并研读 NEORUAA/Glasmio 完整源码，按 `NavigationGlassMaterial` / `NavigationMaterialRenderer` / `NativeGlassRefraction` / `HighlightStyle` / `NativeGlassEdges` / `NativeVibrantColorMatrix` 移植为 `CyrGlasmioGlass`（AGSL RuntimeShader + 分层渐变兜底）：
  - **Clear 材质**：frost 0.75dp、内缘折射 18pt / 位移 32.5pt、7 段光谱色散、Clear 面色矩阵（sat 1.06 / black 0.125 / white 1.08）、CASDF 高光 + ClearHighlight 颜色矩阵。
  - **Regular 材质**：frost 5dp、折射高度 min(短边/4, 20dp)、位移 min(短边/2, 60dp)、Regular 面色矩阵（sat 1.30 / black 0.125 / white 1.125）与 RegularHighlight 矩阵、内底阴影。
  - 统一连续圆角 SDF 法线梯度、双角度 key/fill 高光与 diffuse 扩散衰减。
- `Glass.pane / Glass.card / Glass.button / Glass.pressable` 全部委托 `CyrGlasmioUi`：卡片 / 列表行 / 弹窗底用 Regular 玻璃；按钮 / 导航页签 / 质量 Spinner / 悬浮音符用 Clear 胶囊玻璃；列表行、背景弹窗、质量下拉等旧 GlassDrawable 调用点自动生效，无需逐个替换。

## 播放页底部导航栏 Clear 玻璃（设置可切换）
- 新增 `CyrNavClearView` 全屏透明叠层（不拦截触摸），参考 Glasmio `GlassBottomBar` 的悬浮胶囊底栏与 Clear 导航材质：水平 10dp、底部 6dp 边距，18pt 边缘带真实折射 + 7 段色散 + 高光，内部为 15% 深蓝黑透明膜，可透出歌词、频谱和可视化。
- 移除原底栏黑色 12%→62% 渐变与 1dp 白色描边；`CyrNavClearView` 在设置关闭开关时完整恢复旧版渐变 + 描边。
- 设置页第一张卡片新增「播放页底部导航栏 Clear 玻璃」开关（`nav_clear_glass`，默认开启，切换即时生效，无需重启）。
- 旧「液态玻璃折射材质」开关保留给其它页面，CYR 编码界面固定使用 Glasmio 玻璃，不受其关闭影响。

## 版本
- versionName 3.63-ai-4.0.87，versionCode 164。
