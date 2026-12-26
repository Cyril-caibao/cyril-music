# CyrilMusic 3.63-ai-4.0.5

## 本版修复
- 启动权限：`MainActivity.onCreate` 主动申请音乐读取权限（Android 13+ 为 `READ_MEDIA_AUDIO`，Android 12 及以下为 `READ_EXTERNAL_STORAGE`，Android 9 及以下补 `WRITE_EXTERNAL_STORAGE`）。
- 所有文件访问：Android 11+ 未授权时引导到「所有文件访问」设置页；从设置页返回且刚授权时自动重扫。授权回调里也会强制重扫，不再出现“有资料库但扫描不动”的状态。
- CYR/CYL 标签保存：不再调用 `MediaStore.createWriteRequest`。自定义 `content://com.cyril.audio/play` URI 不是 MediaStore 的 ID URI，原逻辑会抛出 “All requested items must be referenced by specific ID”；现在检测到列表中含 CYR/CYL 就直接走文件写入。
- 恢复上次播放：`PlaybackManager.restoreLastIfAny` 调 `activate` 时 `autoPlay` 由 `false` 改为 `true`。之前只恢复队列但保持暂停，所以看起来“没有恢复”；现在会按队列保存的 `cursorIndex` / `cursorPositionMs` 继续播放。
- CYL 标签写入仍保留 4.0.4 的头部偏移、头部 CRC、流 CRC 修复，footer 的 PCM MD5 不变。
- 标签写入失败时会引导开启「所有文件访问」，提示更明确。

## 说明
- CYR 标签仍写同名 `.cyrtags` 旁挂文件，不改 CYR 容器；移动 CYR 时需要一并移动。
