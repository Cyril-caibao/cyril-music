# CyrilMusic 3.63-ai-4.0.18 变更日志

## 设置入口补齐
- 在「歌曲库及标签」设置页的「高级」下方新增「资料库整理」行，副标题为「同名去重 / 中英文歌手合并」。
- 点击进入 `CyrGlassSettingsActivity`，页内提供：
  - 液态玻璃折射材质开关
  - 同名文件自动去重开关
  - 合并中英文歌手名开关
- 设置页标题改为「设置」，避免只在「外观设置」里才能找到资料库选项。

## 歌手合并
- `CyrArtist` 新增“包含别名”匹配：能识别 `Jay Chou (周杰伦)`、`G.E.M. (邓紫棋)` 这类把中英文名写在同一个标签里的格式。
- 已测：`Jay Chou (周杰伦)`、`周杰伦`、`周杰倫`、`JayChou` 都归一到「周杰伦」。
- 新增「合并中英文歌手名」开关，默认开启；关闭后按原始标签分组。
- 应用启动时调用 `CyrArtist.init`，读取开关设置。

## 3D / 动态 EQ
- `DspActivity` 的「写入当前工程」按钮不再因为 `cylPath == null` 被禁用：
  - 识别到当前 CYL 时直接写回；
  - 识别不到时按钮变为「选择当前 CYL 写入」，点击打开文件选择器，选中后写入。
- 修复按钮灰掉、点了没有任何反应的问题。

## CYL 导入
- `DawImport.decodeCyl` 不再把 CYL 的 `stemStartFrame` 直接作为工程 clip 起点；导入后每个 stem 从 0 帧对齐，避免第二条及后续轨道前面出现一段空白/静音。
- stem 的实际音频帧仍然完整保留，长度和混音不变。

## 构建
- versionCode `95`，versionName `3.63-ai-4.0.18`。
- 沿用 FFmpegKit full 6.0-2、arm64-v8a / armeabi-v7a、`extractNativeLibs=true`。
