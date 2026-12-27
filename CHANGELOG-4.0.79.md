# CyrilMusic 4.0.79（versionCode 156）更新说明

## 1. 修复「一打开歌词就闪退」
- 撤回 4.0.78 在 `NowPlayingScreenKt$NowPlayingScreen$lyrics$2` 的 Compose produceState 兜底注入，恢复原始最短生产路径；AI 歌词统一由 `LyricsRepository$lines$2` 的 `hasLines` 回退提供。
- 保留并收紧 `LyricsRepository$lines$2`：`sidecar → 全盘扫描 → 内嵌歌词` 每一步都按“null 或空列表”判定，全部无效才读取 AI 私有歌词。
- `CyrLrcBridge.aiLyrics` 进入 UI 前做防御性清洗：按时间排序、过滤负时间/空文本、合并重复时间戳、单行限长、最多 500 行；任意异常都吞掉并回退为空，不再让异常歌词列表进入 Compose 歌词面板。

## 2. 模型只保留唯一最好档位：Whisper small
- 移除 tiny / base 两档，只保留 **Whisper small 多语言模型（约 392MB，12 层）**。
- 中英文歌曲共用同一份 `files/cyr_whisper_model/small/` 权重，不再重复下载两份；后台仍按歌名自动选择中文/英文解码语言（中文名歌曲用 zh、非中文名歌曲用 en）。
- 升级自动迁移旧 `zh/small` 或 `en/small` 到共享目录；删除旧 `zh/`、`en/`、`tiny/`、`base/` 目录释放空间。
- 升级时清理旧 tiny/base 生成的歌词（旧 stamp 不含 `zh/small`、`en/small` 的语言各自清理），然后用 small 重新解析全部歌曲，解决旧 LRC 反复「作词:李宗杰 作曲:李宗杰」前奏幻觉和识别内容偏离原版的问题。
- 设置弹窗简化为单一模型卡片：只显示「唯一歌词模型：Whisper small 多语言（约 392MB，12 层，最准）」、下载按钮、进度、逐曲进度列表和「重新解析全部歌曲」。
- 修复 `modelStamp` 在未下载模型时仍返回非空串导致状态判断不准的问题；引擎标记升级为 `|engine4.0.79`。

## 3. 保留的既有能力
- 2 首同时解码、每首 3 线程并行转写 30 秒分段，逐曲进度条。
- 播放页「在播放页显示 AI 解析歌词」开关（无普通歌词时回退显示）。
- 4.0.78 的 no_speech 前奏检测、中文简体歌词 prompt、制作名单幻觉过滤。
- 生成的私有歌词只保存在 App 私有目录，不写入音乐文件；标签页可导出 LRC。

## 4. 构建与验证
- 版本：4.0.79 / versionCode 156。
- 构建命令：`ANDROID_HOME=/home/user/android-sdk JAVA_HOME=/home/user/jdk/jdk-17.0.21+9 bash build.sh`。
- 产物：`dist/CyrilMusic-v3.63-ai-4.0.79.apk`（149MB，签名校验通过）。
- 已核对 APK 内 `classes8.dex` 的 `NowPlayingScreen$lyrics$2.invokeSuspend` 指令与 4.0.77 原版一致（94 code units）；`classes16.dex` 与 `build/classes16.dex` sha256 一致。