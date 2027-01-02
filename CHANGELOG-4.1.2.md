# CyrilMusic 3.63-ai-4.1.2（versionCode 179）

- 搜索框：修复点击聚焦时外圈出现方形绿色焦点框。着色器内容采样内缩 3dp 跳过 Material 2dp 聚焦描边，并按胶囊 SDF coverage 掩膜，胶囊外不再合成采样到的绿色描边；玻璃面色、文字、图标与光标保持正常。
- 一键还原原版界面：同时还原歌曲库/队列两处搜索框（Glasmio 28dp 胶囊 → 原版 10dp 圆角 + 原生 OutlinedTextField），关闭搜索框玻璃着色器；还原按钮立即重建当前 Activity，使底栏、搜索栏、CYR 编码页同步恢复 4.0.86 旧版（播放由 PlaybackService 承载，不中断）。
- 底栏 Clear 玻璃：将播放页音频可视化与歌词触发特效（含色散折射）嵌入底栏 Clear RenderNode 录制内容，随 Clear Shader 做真实边缘折射与 7 段色散；NavigationBar 图标/文字仍保持玻璃之上清晰层。
- 多轨编辑界面：按 Glasmio 材质进行玻璃改造——轨道卡片/编码档位卡片/状态卡使用 Regular 玻璃，按钮、Spinner 与底部页签使用 Clear 玻璃（局部底图折射，不占用全局壁纸 Backdrop）；关闭 Glasmio 新界面时保持旧版样式。
- CV/CYR/CYL 返回播放页：修复跨页启动使用 NEW_TASK 导致新建第二个 MainActivity、重建 Compose/播放状态而中断歌曲的问题；Activity 上下文改用 CLEAR_TOP|SINGLE_TOP 复用已有播放页。
- 后台播放连贯性：ExoPlayer 启用本地唤醒锁（setWakeMode WAKE_MODE_LOCAL），避免息屏/后台 CPU 休眠导致音频欠载与断续；频谱不可见时 PCM 采集直接跳过混音复制并避免音频线程锁竞争，进一步减轻后台音频管线负载。
