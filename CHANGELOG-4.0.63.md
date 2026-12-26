# CyrilMusic 4.0.63 — 音频可视化修复 · 弹窗选项修复 · 主动申请录音权限

## 1. 修复设置页「音频可视化」弹窗看不到选项
- 4.0.62 使用 `AlertDialog.Builder.setMessage + setSingleChoiceItems`，在部分系统/ROM 上只显示标题、说明与「取消」，三个单选选项消失。
- 4.0.63 改为自建视图：`LinearLayout` 内放说明文字 + `RadioGroup`（3 个 `RadioButton`：关闭 / 绿到红渐变 / 浅蓝到深蓝渐变），通过 `setView` 挂载，不再依赖系统单选列表布局。
- 选中任一项后立即写入偏好、关闭弹窗并 Toast；选择渐变模式且未授权时会主动调用 `requestPermissions(RECORD_AUDIO)`。

## 2. 修复播放页看不到音频可视化
- 4.0.62 在已授权但 `Visualizer` 初始化失败/无波形时，`onDraw` 直接 `return` 变成空白，且未授权提示在部分机型上不可见。
- 4.0.63 重写 `CyrVisualizerView`：
  - **始终可见**：已授权时绘制半透明胶囊底 + 48 根渐变圆角柱（待机状态有轻微呼吸动效，收到真实波形后跟随音频跳动）；未授权时居中显示「点击授权音频可视化（仅读取播放频谱，不录音）」。
  - **主动申请权限**：播放页可视化条挂载后若未授权，自动弹出系统录音权限申请；设置弹窗切换为渐变模式时也会申请。拒绝后仍可点击可视化条再次申请。
  - **多级回退**：优先绑定 `AudioFx.sessionId` 当前播放会话；失败时回退到系统全局输出会话 `Visualizer(0)`（Manifest 新增普通权限 `MODIFY_AUDIO_SETTINGS`，安装即授予）；仍失败则显示「频谱未连接，点击重试」并支持点击重建；已绑定但 2.5 秒无波形时显示「等待音频波形，点击重试」。
  - 高度 56dp；设置为「关闭」时测量为 0 高度、不占播放页布局并释放 `Visualizer`。
  - 柱高基线 2dp，避免 `bars=0` 时细线看不见；状态文字与频谱分层排布，不重叠。

## 3. 兼容性
- 未改动 CYL 编解码、CUE 分轨、SEEKTABLE、FLAC 路径、多声道、全景声与降噪。
- 仅修改 `CyrVisualizerView.java`、`CyrVisualizerSettingsClick.java` 与 Manifest（新增 `MODIFY_AUDIO_SETTINGS`）；应用内已有 `RECORD_AUDIO` 权限声明。

版本：versionCode 140 / versionName 3.63-ai-4.0.63