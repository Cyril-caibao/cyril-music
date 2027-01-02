# CyrilMusic

安卓音乐播放器与多轨音频编辑器（包名 `com.multitrack.app`），在本地播放器的基础上提供多轨编辑、CYL 专用编解码、动态均衡器、多声道/全景声 3D 声场、能量频谱、Glasmio 风格 Clear 玻璃界面与歌词光影特效等能力。

- 当前版本：**4.4.3**（versionName `3.63-ai-4.4.3`，versionCode `204`）
- 下载：[Releases](https://github.com/Cyril-caibao/cyril-music/releases)
- 构建方式：见 [README-完整源码说明.md](README-完整源码说明.md)，根目录 `./build.sh` 一键重建（需要 JDK 17 + Android SDK build-tools 34.0.0）

## 4.4.3 更新

- **触摸底栏白光裁剪**：镜面热点、柔光晕与焦散环乘上胶囊形状覆盖度 `cgShapeCoverage`，白光不再漏出底栏范围。
- **底栏 Clear 玻璃色散与硬边修复（4.4.2）**：恢复常驻 7 段光谱色散 `DISPERSION_FACTOR=0.70`；修正 `cgAberrate` 在 alpha<1 背景上的预乘 alpha 返回值，消除主播放页 18dp 色散带的矩形分层硬边；alpha=1 页面输出与 Glasmio 原版一致。

## 主要更新（4.0.74–4.4.3 摘要）

- **Glasmio Clear 玻璃**：底栏、歌曲库/队列搜索框接入实时 AGSL 折射/色散/面色矩阵/Completion 高光，支持手指按压透镜折射与白光/焦散，保留旧版界面回退开关。
- **歌词与背景特效**：写实日落海景动态背景、真实海浪纹理水波、34 类歌词特效（含蒲公英、晨雾、飞鸟、银河、影子、日落、晚霞等），离线 Whisper ONNX 歌词识别与标签编辑。
- **播放与编辑**：修复从 CYR/多轨界面返回后歌曲被暂停；播放流畅度优化；多轨编辑器玻璃风格改造与多声道/全景声支持；黑胶唱片机与唱片机设置。
- **歌词**：点击歌词跳转进度、颜色自适应、同一句只命中第一个特效、按歌曲同目录优先匹配 `.lrc`。

更早的版本记录见仓库根目录 `CHANGELOG-*.md`；近期详细变更见 `CHANGELOG-4.4.0.md`～`CHANGELOG-4.4.3.md`。

## 截图

| 星光特效 | 火焰特效 |
| --- | --- |
| ![星光](docs/screenshots/4.0.73-star.png) | ![火焰](docs/screenshots/4.0.73-fire.png) |

## 目录

- `apktool-project/`：可重建的 apktool 工程（smali、资源、assets、native 库）
- `new-features/`：4.0 新增功能的 Java 源码、编译期桩与预编译 `classes16.dex`
- `build.sh`：编译 `new-features` → d8 → apktool b → 注入 classes16 → zipalign/apksigner
- `patches/`、`original/`、`addon-source/`：补丁与参考源码
- `CHANGELOG-*.md`：版本变更记录

## 说明

本工程基于既有 CyrilMusic APK 的逆向/重建工程继续开发，仅用于个人学习与研究；请遵守原软件相关权利与当地法律法规，不要将构建产物用于侵权或非法用途。
