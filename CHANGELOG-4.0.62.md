# CyrilMusic 4.0.62 — 播放页封面导出 · 实时音频可视化 · 播放模式合并 · 设置整理

## 1. 标签弹窗支持导出歌曲封面
- 播放页「标签」→ 标签编辑弹窗的封面操作行新增 **「导出封面」** 按钮。
- 导出目标：`Pictures/CyrilMusic/Covers/`（Android 10+ 走 MediaStore，无需存储权限；Android 9 及以下写公共 Pictures，失败自动退回应用专属目录）。
- 封面读取顺序：曲库 `artworkPath` 缓存 → CYL/CYR `PICTURE`/`COVER` 块（`CyrTag.coverBytes`）→ `MediaMetadataRetriever` 内嵌封面（FLAC/MP3/M4A 等）；多选歌曲时逐首导出并 Toast 汇总数量。
- 按钮逻辑：`CyrCoverExportClick` → `CyrCoverExport.export(Context, List<SongEntity>)`。

## 2. 播放页下方实时音频可视化
- 播放页进度条与播放控制排之间新增 46dp 高的 **实时音频可视化条**（`CyrVisualizerView`，经 Compose `AndroidView` 挂载；未开启/未授权时自动 0 高度或显示点击授权提示）。
- 两种渐变配色：
  - **绿到红渐变**（默认）：`#31E879 → #9BE04B → #FFB02E → #FF3B30`；
  - **浅蓝到深蓝渐变**：`#9BE7FF → #43A5FF → #0B3CFF → #0723A8`。
- 真实频谱数据来自系统 `Visualizer`（绑定 `AudioFx.sessionId` 当前播放音频会话）；**不录音、不落盘**。Android 需要 `RECORD_AUDIO` 权限才能读取频谱：首次显示时点提示条授权，或在设置中切换模式时触发系统授权弹窗。
- 48 根圆角对称柱，快起慢落平滑；播放暂停时自然回落；离开播放页/切后台释放 `Visualizer`。
- 设置入口：设置 →「界面」→ **「音频可视化」**，点击弹出单选：`关闭 / 绿到红渐变 / 浅蓝到深蓝渐变`（`CyrVisualizerPrefs`，SharedPreferences `cyril_playback_visualizer`，默认绿到红）。选择「关闭」后播放页不占高度并停止采集。

## 3. 循环 / 随机合并为单一「播放模式」键
- 播放页工具栏移除独立「随机」按钮，原「循环」位置改为 **播放模式** 单键，四态循环：
  1. **顺序**（repeat=OFF，shuffle=false，图标 `ArrowForward`，低亮）
  2. **列表循环**（repeat=ALL，图标 `Repeat`）
  3. **单曲循环**（repeat=ONE，图标 `RepeatOne`）
  4. **随机**（shuffle=true，repeat=OFF，图标 `Shuffle`，高亮）
- 每次点击后 Toast 提示当前模式；`CyrPlayMode.cycle` 仅通过原 `PlaybackManager.cycleRepeat()/toggleShuffle()` 组合状态，不修改原播放逻辑。
- 图标开启「图标说明」时文案随状态显示「顺序 / 列表循环 / 单曲循环 / 随机」。

## 4. 「图标说明」移出播放页更多菜单
- 从播放页右上「更多」下拉菜单中移除「图标说明」项；设置 →「界面」中原有「图标说明」开关保留，并更新说明文案为「…队列 / 播放模式 / 更多」。

## 兼容性
- 未改动 CYL 编解码、CUE 分轨、SEEKTABLE、FLAC 路径、多声道、全景声与降噪。
- 仅新增 Java 类（`CyrPlayMode`、`CyrVisualizer*`、`CyrCoverExport*`、`CyrActivityRef`）、stub（`Function1`、`AppContainer`、`AudioFx`）、少量播放页/设置页/标签弹窗 smali 挂点与一个按钮文案 lambda。

版本：versionCode 139 / versionName 3.63-ai-4.0.62
