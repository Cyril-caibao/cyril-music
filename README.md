# CyrilMusic

安卓音乐播放器与多轨音频编辑器（包名 `com.multitrack.app`），在本地播放器的基础上提供多轨编辑、CYL 专用编解码、动态均衡器、多声道/全景声 3D 声场、能量频谱等能力。

- 当前版本：**4.0.57**（versionName `3.63-ai-4.0.57`，versionCode `134`）
- 下载：[Releases](https://github.com/Cyril-caibao/cyril-music/releases)
- 构建方式：见 [README-完整源码说明.md](README-完整源码说明.md)，根目录 `./build.sh` 一键重建（需要 JDK 17 + Android SDK build-tools 34.0.0）

## 4.0.57 更新

- **能量频谱清晰度**：位图分辨率按片段实际像素宽高自适应（1024–8192 列 × 160–240 行），默认视图约 1 列 = 1 像素；FFT 预计算位反转与旋转因子、双路并行，缓存设 44MB 上限，低清图过渡后自动替换高清图。
- **对齐与刻度**：频率网格与 25Hz–20kHz 对数映射严格对应；频率刻度带深色底、贴在可见区域右缘并随横向滚动跟随，自动避让拥挤刻度。
- **修复**：4.0.56 修复 `WaveDrawKt` smali 钩子分支写反导致开启仍显示原波形、关闭后无波形的问题。

更早的版本记录见仓库根目录 `CHANGELOG-*.md`。

## 目录

- `apktool-project/`：可重建的 apktool 工程（smali、资源、assets、native 库）
- `new-features/`：4.0 新增功能的 Java 源码、编译期桩与预编译 `classes16.dex`
- `build.sh`：编译 `new-features` → d8 → apktool b → 注入 classes16 → zipalign/apksigner
- `patches/`、`original/`、`addon-source/`：补丁与参考源码
- `CHANGELOG-*.md`：版本变更记录

## 说明

本工程基于既有 CyrilMusic APK 的逆向/重建工程继续开发，仅用于个人学习与研究；请遵守原软件相关权利与当地法律法规，不要将构建产物用于侵权或非法用途。
