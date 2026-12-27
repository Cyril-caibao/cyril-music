# CyrilMusic 4.0.83（versionCode 160）— 曲库索引缓存秒扫 + 收紧并发窗口防闪退

用户反馈 4.0.82：卡在「模型已就绪，正在扫描曲库并整理待解析歌曲…」太久（不是有索引吗？）；且有时仍会闪退，最后一次修复机会。

## 扫描慢的根因

1. `enumerateTracks()` 在 MediaStore 查询之后又调用 `CyrDisk.listNativeAudioFiles()` → `CyrDisk.find()`，后者在完整模式下遍历外置存储根目录（最多 30000 个文件、无时间上限），会扫到大量非歌词文件。
2. 随后又做了一遍自己的 `walk()`（最多 60000 个文件 / 18 秒）去全盘找音频；即使 AI 歌词索引本来已有记录，也要先等两次全盘遍历结束。
3. 每次扫描都重新遍历整盘，没有保存上次曲库枚举结果。

## 4.0.83 修复

### 1. 曲库枚举使用持久化缓存，重扫秒进解析队列
- `CyrLyricsAiEngine` 新增曲库缓存 `cyr_ai_lyrics/tracks_v1.tsv`（路径/歌名/歌手/时长）：每次枚举完成后写入；下次扫描先读缓存补齐，不再全盘遍历。
- 曲库列表来源优先：MediaStore 音频查询 → MediaStore/Downloads 的 CYL/CYR 快速查询 → 曲库缓存；只有三者都为空（首次、无权限等兜底场景）才做一次限时遍历，且上限收紧到 5 秒 / 20000 文件 / 深度 6。
- 新增 `CyrDisk.listNativeAudioFilesFast(ctx)`：只查 MediaStore Files / Downloads 的 `%.cyr` `%.cyl`，不再调用会全盘遍历的 `find()`，也不在后台弹权限申请。

### 2. 收紧同时推理窗口，避免 native 内存触顶闪退
- 4.0.81/4.0.82 在 8GB 设备同时 3 窗口、12GB+ 设备同时 4 窗口跑 Whisper small 编码器，真机上 ONNX 激活内存 + arena 叠加会顶到 Android per-app 内存上限（native 直接 abort，Java 无法 catch）。
- 4.0.83 `chooseConcurrency`：
  - 12GB+：2 窗口同时推理（2 首并行 × 每首 3 线程，全局闸门 ≤2）；
  - 8GB：全局闸门 ≤1 窗口，但窗口内 encoder/decoder intra-op 仍 3 线程，模型 3 会话仍 3 线程并行加载；
  - 6GB：≤1 窗口；4GB 及以下：1 首 × 1 线程。
- 保留 ORT CPU arena / 内存复用开启（关闭会慢 11 倍），保留 4.0.81 准确度规则，不改变 `ENGINE_VER / modelStamp`（已解析歌词不重扫）。

### 3. 日志
- 扫描阶段输出 `enumerateTracks N songs in Xms`，便于真机排查扫描耗时。

## 构建与校验

- versionCode 160 / versionName 3.63-ai-4.0.83，签名证书 SHA-256 `86cd71ff…e7823`。
- 未推送 GitHub。
