# CyrilMusic 4.0.88（versionCode 165）

## 1. 保留旧版界面，设置页可一键切回
- 设置页新增开关「CYR 编码页使用 Glasmio 新玻璃界面」（默认开启；关闭 = 恢复 4.0.86 旧版 CYR 玻璃界面，重启 App 生效）。
- 设置页新增按钮「一键恢复旧版界面（旧版 CYR + 旧版深色底栏）」：一键同时关闭 Glasmio 新界面与 Clear 底栏，并把液态玻璃材质开关恢复为开启；底栏立即恢复为旧版深色渐变，CYR 页重启 App 后恢复 4.0.86 旧版玻璃界面。
- 恢复 4.0.86 的 `Glass.smali` / `CyrLiquidGlass.java` 旧实现路径，通过 `cyr_ui` 新增偏好 `glasmio_ui` 分流：开启走 Glasmio，关闭走 4.0.86 旧版液态玻璃 / 静态玻璃逻辑，不再移除旧界面。

## 2. Clear 玻璃按 Glasmio 原版重做
- Clear 不再采样预模糊的 `Backdrop.bmp`：新增 `CyrBackdropSharp`，在 `MainActivity.applyBackground()` 生成模糊壁纸时同步派生清晰壁纸副本（最大边 960px，应用与背景一致的 vivid(1.7, 1.06) 色彩滤镜），Clear 采样清晰背景，呈现 Glasmio 原版 Clear「0.75dp minimal diffusion、几乎不磨砂、背景线条清晰」的观感。
- Clear 染色从 19% 深蓝黑改为约 5% 白（`0x0CFFFFFF`），去掉深色叠层；底栏 Clear 待机染色改为 `0x0AFFFFFF`。
- Clear 色散改为只在边缘轻微色散（去掉处处 0.45 基础色散项）；边缘高光减弱，不再出现深蓝色彩。
- 播放页 Clear 底栏重写为直接叠在真实播放页内容上的透明玻璃：极淡白色玻璃膜、左上→右下轻微光泽、贴边柔和内发光、顶部/底部细亮高光与 1dp 细轮廓；不再使用合成深蓝紫背景图，真实透出歌词、频谱与可视化。
- 设置页 Clear 底栏说明文案同步更新。

## 3. 保留此前能力
- 歌词特效 25 类（含 METEOR / BUTTERFLY / CLOUD / MUSIC / NEON）。
- 旧版「液态玻璃折射材质」开关仅作用于其它页面；新旧 CYR 界面由新增开关 / 按钮控制。
- 版本：4.0.88 / versionCode 165，应用名与签名保持不变，可直接覆盖安装。