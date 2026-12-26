# CyrilMusic 3.63-ai-4.0.14

## 真实液态玻璃（不是静态渐变）

直接下载并移植了两个开源仓库：

- `LeonardSEO/liquid-glass-react`（npm `@vepando/liquid-glass-react` 1.3.0，MIT）
  - `src/maps.ts` 的 Snell 折射剖面、SDF 圆角矩形、位移图、镜面 rim、内部遮罩算法。
- `sdegenaar/liquid_glass_widgets`（MIT，HEAD `7d65fef...`）
  - `shaders/lightweight_glass.frag` 的背景采样、边缘折射、rim、Fresnel、色差、tint 思路。

Android 端没有 CSS `backdrop-filter`，因此使用等价管线：

1. `CyrGlassBackdrop` 先把所有玻璃按钮设为 `INVISIBLE`，再对 `decorView` 做真实窗口截图；截图不包含按钮自身。
2. `CyrGlassMaps` 把 `maps.ts` 移植成 Java：对每个按钮生成 34×5 `drawBitmapMesh` 位移网格、镜面高光 alpha 图、内部渐变遮罩。
3. `CyrLiquidGlassDrawable` 对截图做 6× 降采样模糊（等价 backdrop blur），再按位移网格做真实背景折射，叠加白/青 tint、镜面边缘、内阴影和 1.25px rim。
4. 滚动或列表移动后 280ms 重新抓取当前窗口背景，避免折射使用旧帧。
5. 参数回到 `regular` + light 默认：`autoBezel = max(1.5, min(minSide*0.03, radius, minSide/2))`、`thickness = bezel*3`、`refraction=2`、`ior=1.5`、`squircle`；blur 15、saturation 1.725、brightness 1.04、tint `rgba(249,249,249,.48)`、specular .4875、rim 1.2、glow `min(20,max(4,bezel*.6))`。同时把位移网格外圈钉在原始边界，避免 `drawBitmapMesh` 边缘出现尖角拖尾。

覆盖范围：

- CyrilCodec 主界面：播放 / 多轨 / CYR 三个页签、选音频、选 .cyr、扫描、选文件夹、播放、停止、保存 WAV。
- CYL 轻量多轨：三个页签、导入工程、打开 .cyl、添加轨、编码、播放、导出、校验等所有透明按钮。
- CYL 3D/EQ 卡片里的“保存参数”“写入当前 CYL”，按钮改为 42dp 高、上行间距 8dp。
- CYL 编码卡片四行按钮统一加 8dp 垂直间距，轨道卡片导入按钮加 4dp；不再是贴在一起的玻璃条。
- 页签保留青/蓝激活色：CyrilCodec 的 CYR 页签偏蓝，StemEditor 的多轨页签偏青。

## 设置切换

新增 `CyrGlassSettingsActivity`（外观设置），入口是 CyrilCodec 右上角的小齿轮“⚙”。开关写入 `cyr_ui` / `liquid_glass`：

- 开：使用上述真实折射材质。
- 关：回到 4.0.13 的 `cyr_glass_button` / `cyr_glass_tab` 静态玻璃。
- 切换后重启 App 生效（活动背景需要在启动时重新截图）。

## 其他

- 版本号 `versionCode 91` / `3.63-ai-4.0.14`。
- 轻量多轨 `VerifyError` 的 4.0.13 lambda38/40 修复仍在，等真机日志确认。


## 4.0.14-r2 修正

- 上一轮 light 默认 `tint rgba(249,249,249,.48)` 在深色卡片上发白。本轮改为 `liquid_glass_widgets` 的默认透明玻璃：`glassColor` 接近透明、`thickness=20dp`、`edgeZone=10dp`、`blur=5dp`、`saturation=1.5`、`brightness=1.0`、`specular=.75`；不再用大面积白 tint。
- 折射网格改用 Flutter `lightweight_glass.frag` 的 `edgeInfluence = smoothstep(10,0,dist)^2`、`offset = normal * edgeInfluence * thickness * 0.5`，边缘弯折比 React regular 的 3% bezel 更明显。
- 去掉白 tint 后，CYL 页的深色卡片没有内容可折射时，按钮会偏透明暗色；这是物理结果，不是抓图失败。页签/按钮边缘保留镜面 rim。
- 专业多轨编辑器 `TimelineViewsKt` 的 `TrackHeaderView` 与 `TrackLaneView` 边框从 `1dp` 改为 `0.5dp`，相邻轨道合计 1dp；其他界面未动。


## 4.0.14-r3 修正

- 玻璃折射改为 API 33+ 的 AGSL 逐像素 `RuntimeShader`：直接按 `lightweight_glass.frag` 的 SDF 圆角矩形、`edgeZone=10dp`、`thickness=20dp`、Fresnel rim、定向 specular、单层柔光实现；不再用 `drawBitmapMesh` 的粗网格，因此不再出现明显的同心分层。
- `RuntimeShader` 按尺寸/圆角/厚度/tint 缓存，多个按钮和歌曲行共用同一份编译结果；每次绘制只换背景 BitmapShader 输入，避免列表里几十个控件逐个编译造成加载延迟。
- 窗口背景只抓一次并缓存，不再每次滚动都截全屏；首帧安装去掉了固定 220ms 延迟，滚动停止后 120ms 只更新目标。
- 歌曲列表 `item_cyr` 每一行已标记并套用同款玻璃；右下角 `fabNote` 切换圆钮也改为圆形玻璃，图标改为浅蓝。
- API <33 的 fallback 网格也从固定 64×10 提高到按尺寸最高 240 列/96 行，并去掉 specular 的第二道 inner ring，只保留单层 hairline + 柔光。
- 专业多轨编辑器仍保持原界面，只保留此前 1dp→0.5dp 的轨道分隔线修正。


## 4.0.14-r4 修正

- MainActivity 不再使用自己缓存的窗口截图，而是回到项目原有的 `GlassDrawable` / `GlassShader` / `Backdrop` 体系：背景切换时 `Backdrop.gen` 更新，所有玻璃按钮和歌曲行自动重取新背景；滚动时 `GlassDrawable` 每次 draw 读取 `getLocationInWindow`，不再依赖松手后的 120ms 刷新，所以不会出现图层停留在旧位置。
- 主界面的歌曲行继续使用清单里的 `Glass.pane`；未再改成自定义截图 drawable，避免滚动时裁切滞后。
- 原有 `GlassShader` 的 specular/Fresnel/rim 已下调：正常态 `uSpec 0.4→0.3`、`uFrost 0.35→0.25`，shader 内 `fres 0.06→0.035`、`rim 0.16→0.08`、sheen `0.020→0.010`，高光不再是一整条白边。
- CYL 页的自定义 AGSL 同样下调 `fresnel/glow/spec`，保留逐像素折射。
- 背景选择/恢复默认后，原有的 `content.invalidate()` 会触发所有 `GlassDrawable` 用新的 `Backdrop` 重绘。
