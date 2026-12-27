# CyrilMusic 4.0.86（versionCode 163）

## 修复：AI 加载/回退歌词时 CoroutinesInternalError 闪退
- 4.0.85 在 `LyricsRepository.lines()` 外层注入 AI 回退，`withContext` 挂起时会把协程恢复令牌当成歌词列表同步返回，导致 IO 完成后二次恢复 continuation 崩溃。
- 4.0.86 取消外层注入，改为注入到 `LyricsRepository$lines$2` 协程体（IO 线程）内部：普通歌词、sidecar LRC、全盘搜索、内嵌歌词全部为空或抛异常时，再回退读取私有 AI 歌词。

## 新增：AI 歌词识别总开关
- 「离线歌词识别模型」设置页顶部新增「启用 AI 歌词识别（关闭后停止后台解析并释放模型内存）」，默认开启。
- 关闭后：取消单曲/全量解析、解除后台暂停恢复标记、释放缓存的 ONNX 引擎内存，并刷新播放页歌词与歌词特效状态；`CyrLyricsAiStore.loadLines`、`CyrLrcBridge.aiLyrics/aiLyricsForPanel`、`CyrLyricsAiEngine.ensureStarted/rescan/requestSong` 全部受开关门控，App 启动、设置页打开、模型下载完成都不会再自动加载模型或扫描。
- 重新开启：若模型仍就绪（文件保留）自动继续后台解析，已完成歌曲按索引跳过；解析中重新开启会接管正在收尾的任务。
- 关闭/开启时状态文案区分「AI 歌词识别已关闭（已生成的歌词保留）」与普通停止。

## 说明
- 4.0.85 的播放页 AI 歌词不随进度消失、标签页「编辑AI词」入口、切后台暂停 AI 与 OOM 防护均保留。
- 4.0.85 在设置页的 AI 解析说明补充 4.0.86 变更。
