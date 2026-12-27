# CyrilMusic 4.0.73（versionCode 150）

## 歌词交互
- 播放页歌词支持点击整段歌词（含原文与翻译行）跳转到该句 `atMs` 对应的播放进度。
  - 新增 `CyrLyricSeekClick`（`Function0<Unit>`），通过当前 Application → `CyrilApp.getContainer()` → `AppContainer.getPlayback()` 反射调用 `PlaybackManager.seekTo(long)`。
  - 在 `NowPlayingScreenKt$LyricsPanel$4$invoke$$inlined$itemsIndexed$default$3` 的整段歌词 Column 上添加 `Modifier.clickable` 与点击回调。

## 歌词颜色自适应增强
- `CyrLyricsStyle` 不再只依赖平均亮度：采样封面缩略图（合成 72% alpha + 8% 黑遮罩）得到背景平均 RGB → HSV。
- 非当前句：根据背景明暗自动选用反色方向（深底浅字 / 浅底深字），带极轻微背景互补色调，并强制满足 WCAG 对比度（dim 4.5 / weak 4.0）。
- 当前句：取背景互补色并提高饱和度（无彩色背景保留品牌绿），强制满足对比度 4.5，彩色封面也有鲜明强调色。
- 背景采样增加 key 去重，避免同一封面重复排队解码；缓存同 key 的调色板，保持所有原有 smali 可调用方法签名不变。

## 歌词特效
- 星光镜头散光整体缩小（光源 64–138dp → 28–58dp；拉丝 4.6R → 2.85R、光晕 2.35R → 1.85R、星芒 2.35R → 1.50R），初始光源与生成频率同步降低。
- 删除星光中的镜头光圈圆环（截图右上角圆圈来源）：散景光斑改为无描边柔和光晕并缩小，镜头鬼影也改为无描边柔光，不再出现清晰圆圈。
- 爱心闪光：移除手绘实心圆晕，新增 Additive 径向渐变柔和外光 (`heartGlowPink`) 与随心的朝向移动的径向高光 (`heartShine`)。
- 火焰闪光：移除手绘圆点/圆晕，新增 Additive 径向渐变热辉光 (`fireGlow`) 与焰心 (`fireCore`)，火星/火点均改用真实梯度光斑。

## 保留的 4.0.72 能力
- 歌词特效入场提前、逐句同步、淡入 0.14s / 淡出 0.20s、每特效 2.5s、下一句未命中时旧特效立即淡出、海浪与气泡拆分、真实星光散光；
- 「全盘扫描歌词」设置与按每首歌自身路径优先匹配同目录 `.lrc`。
