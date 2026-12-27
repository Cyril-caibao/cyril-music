# CyrilMusic

安卓音乐播放器与多轨音频编辑器（包名 `com.multitrack.app`），在本地播放器的基础上提供多轨编辑、CYL 专用编解码、动态均衡器、多声道/全景声 3D 声场、能量频谱等能力。

- 当前版本：**4.0.73**（versionName `3.63-ai-4.0.73`，versionCode `150`）
- 下载：[Releases](https://github.com/Cyril-caibao/cyril-music/releases)
- 构建方式：见 [README-完整源码说明.md](README-完整源码说明.md)，根目录 `./build.sh` 一键重建（需要 JDK 17 + Android SDK build-tools 34.0.0）

## 4.0.73 更新

- **点击歌词跳转进度**：播放页每段歌词（含翻译行）可点击，跳转到该句对应的歌曲时间点。
- **歌词颜色自适应增强**：采样封面背景平均 RGB / HSV 判断明暗，深底配浅字、浅底配深字；当前句取背景互补色并提高饱和度，无彩色背景保留品牌绿，同时保证 WCAG 对比度。
- **星光特效优化**：散光光源与拉丝/星芒倍率整体缩小；删除镜头光圈圆环与描边鬼影，右上角不再出现圆圈；散景改为柔和光晕。
- **爱心 / 火焰真实光晕**：去掉手绘实心圆晕，改用 Additive 径向渐变光晕、爱心径向高光、火焰热辉光与焰心。
- **歌词特效（4.0.69–4.0.72 延续）**：歌词触发词特效、同一句只命中第一个、每 2.5 秒重触发、淡入淡出、下一句未命中立即清空、真实星光散光、海浪与气泡拆分；设置可关闭。
- **全盘扫描歌词**：设置 → 界面可开启「全盘扫描歌词」并立即扫描；匹配优先级为同目录 `.lrc` → 全盘扫描 `.lrc` → 内嵌歌词。

### 截图

| 星光特效 | 火焰特效 |
| --- | --- |
| ![星光](docs/screenshots/4.0.73-star.png) | ![火焰](docs/screenshots/4.0.73-fire.png) |

更早的版本记录见仓库根目录 `CHANGELOG-*.md`；4.0.69–4.0.72 详细变更见对应 CHANGELOG。

## 目录

- `apktool-project/`：可重建的 apktool 工程（smali、资源、assets、native 库）
- `new-features/`：4.0 新增功能的 Java 源码、编译期桩与预编译 `classes16.dex`
- `build.sh`：编译 `new-features` → d8 → apktool b → 注入 classes16 → zipalign/apksigner
- `patches/`、`original/`、`addon-source/`：补丁与参考源码
- `CHANGELOG-*.md`：版本变更记录

## 说明

本工程基于既有 CyrilMusic APK 的逆向/重建工程继续开发，仅用于个人学习与研究；请遵守原软件相关权利与当地法律法规，不要将构建产物用于侵权或非法用途。
