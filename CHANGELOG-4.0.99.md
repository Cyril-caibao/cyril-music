# CyrilMusic 4.0.99 (versionCode 176)

## 触摸白光：收紧散射范围、删除外圈大光圈
- 光学作用半径 118dp → 78dp；凸面位移 44dp → 30dp，流动推进 10dp → 7dp。
- 中心镜面热点更紧（exp(-tu²*15)）；双层散射改为单层紧致柔光 exp(-tu²*2.4)*0.26。
- 删除外层大焦散环/大光圈（原 exp(-tu*1.9) 散射 + 0.36 速度外扩 halo 全部移除）。
- 保留内层焦散环并收近：ringU 0.76 → 0.60，幅度 0.42。

## 歌曲库 / 队列搜索框 Clear 玻璃
- 修复仅改 uniform 重建 RenderEffect 后宿主未重绘的问题：`CyrNavClearView` 把根 View 注册给
  `CyrComposeClearGlass.setHostRoot`，搜索框坐标上报/清空后 `postInvalidateOnAnimation()`，
  保证新效果立即在下一帧呈现（之前依赖无关重绘，导致玻璃不出现）。
- `setEnabled` 增加状态去重，避免每帧 onDraw 触发无意义重建/重绘循环。
- 两处搜索框由 10dp 圆角改为 28dp 胶囊（与 Glasmio 原版搜索栏 Capsule 一致），
  着色器搜索区半径同步为 28dp。
- 搜索框坐标上报通过公开接口 `LayoutCoordinates` 反射 `getSize-YbymL2g` + `positionInRoot`。

## 其他
- 4.0.97/4.0.98 修复保留：`out` 保留字导致 AGSL 编译失败的修复、CYR 换背景可变 Bitmap 修复、
  共享 7 波段色散系数 0.70。
