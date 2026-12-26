# CyrilMusic 3.63-ai-4.0.4

## 本版修复 / 新增
- 首次启动：显示顶部扫描进度，并做一次全盘兜底扫描。
- 后续启动：不再显示“正在扫描”提示；CYL/CYR 只扫应用目录、Cyril's_Files、Download、Music、Documents、DCIM，不再全盘遍历。
- 入库提示：只在首次扫描且真正新增文件时提示，避免每次启动弹“新增 0 首”。
- CYR/CYL 直接播放：改用 `CyrAudioProvider`（`content://com.cyril.audio/play`）在播放器读取线程按需解码，不再阻塞建队列/主线程；扫描时后台预热缓存。
- 剖析页：当前歌曲路径下方显示内嵌 3D 空间声场 / 动态 EQ 参数（CYL 读取 `CYRILDSP`；CYR 明确提示无内嵌 DSP）。
- CYL 标签写入：meta 变长后同步平移 `frame_off`、`seek_off`，重算头部 CRC 与全文件流 CRC；footer 前 16 字节的 PCM MD5 因音频未变而保留。保存标签不再做全量解码校验，避免大文件卡顿；编辑器里的“校验”按钮仍是完整 `nativeVerify`。
- CYL 标签：读取/写入 Vorbis Comment 中的 TITLE、ARTIST、ALBUM、ALBUMARTIST、GENRE、DATE、TRACKNUMBER、DISCNUMBER、LYRICS、UNSYNCEDLYRICS、METADATA_BLOCK_PICTURE。
- CYR 标签：使用同名 `.cyrtags` 旁挂文件保存标签，不改动 CYR 音频容器；封面、歌词、标题等可被识别和编辑。
- 标签编辑器：CYL/CYR 的已有歌词会回填；保存时由 `CyrTagWriter` 接管原 `TagWriter`，封面上限 1200px 转 JPEG 后写入。
- 封面显示：`ArtRepository` 优先从 CYL/CYR 内嵌封面提取，失败再走原逻辑。

## 兼容性说明
- CYL 标签写入只重写 64 字节头之后的 meta TLV，音频区原样搬运，不解码、不重编码。
- CYR 的标签写在 `原文件名.cyr.cyrtags`，移动 CYR 时请一并移动该文件。
- 4.0.4 沿用 `com.cyril.app.CyrAudioProvider`，需要在 Manifest 注册；本工程已注册。
