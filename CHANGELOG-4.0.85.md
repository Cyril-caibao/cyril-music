# CyrilMusic 4.0.85（versionCode 162）

## 1. 修复播放页 AI 歌词随进度消失（根因）
- 4.0.84 在 `LyricsPanel(List, long, String, Modifier)` 入口注入的 `CyrLrcBridge.aiLyricsForPanel(current, songId)` 把第二个 `long` 参数当成了歌曲 id；实际上它是 **当前播放进度 positionMs**。
- 结果：进度为 0 时 `bid != 0 && 0 != 0` 条件不成立 → 放行读取特效总线的 AI 歌词，所以歌曲开头能显示；进度一旦 >0 就判定「songId 不匹配」返回空列表 → 歌词在进度条变动瞬间消失。
- 4.0.85 修复：
  - `aiLyricsForPanel` 不再用播放进度做歌曲身份过滤；空列表时始终按特效总线当前歌曲的 path/title 读取 AI 私有歌词（与特效同一数据源），保留 `(List, long)` 签名兼容 smali。
  - `LyricsRepository.lines()` 返回前若结果为空，直接调用 `CyrLrcBridge.aiLyrics(repo, song)` 把 AI 歌词补进 `produceState` 的正常歌词列表（与普通歌词同一 `LyricsRepository.Line` 类型、同一渲染/高亮/滚动逻辑），不再依赖面板层兜底。
  - `CyrLyricsAiStore.signatureFor()` 增加 `CyrActivityRef.context()` 兜底。

## 2. 标签界面增加「编辑AI词」入口
- 标签编辑弹窗底部按钮行在「导出 LRC」旁新增「编辑AI词」（`CyrAiLyricsEditClick` + `CyrAiLyricsEditLabel`）。
- 点击打开多行 LRC 编辑器：预填该歌曲私有 AI 歌词原文；提示每行格式 `[mm:ss.xx]歌词`；非空内容保存前用 `CyrLyricFxLyrics.parseLrc` 校验至少一行有效时间轴；留空保存则清除该歌曲的 AI 歌词。
- 新增 `CyrLyricsAiStore.saveEdited()`：写回原私有 LRC（沿用已有路径/去重键/恢复候选文件名）、同步 path/dedupe/title 索引，并把相关行标记为当前引擎版本 `small-4.0.81`，后续自动升级扫描不会覆盖人工修改；手工「重新解析全部歌曲」仍会重新生成。
- 保存成功后在主线程调用 `CyrLrcBridge.notifyAiLyricsReady()`（清仓库缓存 + SnapshotState 刷新信号）与 `CyrLyricFxBus.invalidateAppLyrics()`，播放页歌词与歌词特效立即生效。

## 3. 修复偶发 OOM 闪退 + 后台暂停 AI
- 新增 `ActivityLifecycleCallbacks`（首次启动扫描/请求单曲时注册，800ms 去抖避免应用内切 Activity 误判）：
  - App 所有 Activity onStop 退到后台：设置 `pausedByBackground`，协作取消当前扫描（`cancelRequested=true`、不自动重启），立即 `closeCachedEngine()` 释放 3 个 ONNX 会话并 `System.gc()`；扫描线程退出时在 `finally` 关闭当前引擎，保留已生成歌词。
  - 回到前台 onStart：自动恢复被暂停的扫描——单曲模式恢复同一首优先解析；全量/升级扫描按原 forceMode 继续，已完成歌曲由索引跳过不重复识别；若后台取消尚在收尾，则复用已加载引擎在 `scanThread` 取消分支重启。
  - 后台期间 `requestSong` 直接拒绝启动新的 AI 解析。
- OOM 防护：
  - 窗口线程里的 `OutOfMemoryError` 会被 `Future` 包装为 `ExecutionException`，原逻辑只把当前歌标失败后继续下一首；现在 `isOom()` 递归识别异常链中的 OOM，统一走 `handleFatalOom()` 立即停止整轮扫描、保留旧歌词并释放缓存引擎。
  - `scanThread` 外层捕获 OOM 时同样标记 `oomStopped` 并关闭缓存引擎。
  - `chooseConcurrency` 保留多线程结构（12GB+：2 首并行准备 × 每首 3 线程；8GB/6GB：1 首 × 2 线程；模型仍 3 线程并行加载），但把真正同时进入 ONNX small 推理的 30 秒窗口上限统一收紧为 **1**，避免多个窗口 KV/注意力缓冲叠加把 native 内存顶爆。
- 设置页说明同步更新 4.0.85 特性。

## 4. 版本与构建
- `4.0.85` / `versionCode 162`，`apktool.yml`、`build.sh`、`CyrSpatial` generator 同步；签名证书 SHA-256 `86cd71ff…e7823` 不变。
- 新增源码：`new-features/java/com/cyril/app/CyrAiLyricsEditClick.java`；新增 smali：`apktool-project/smali_classes8/com/cyril/app/CyrAiLyricsEditLabel.smali`。