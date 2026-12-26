# CyrilMusic 3.63-ai-4.0.29

## 修复专业编辑器导入 CYL 后“CYL 3D · EQ”识别不到当前文件
- `DawImport` 复制并识别到 `CYL1` 文件后，登记为“当前导入的 CYL”（`CylTarget`），记录显示名、原始 URI、可用直路径与 cache 镜像。
- `DspButton` 解析当前 CYL 时优先读取该导入目标，再回退到播放器当前歌曲与静态记录；`DspActivity` 打开即载入该文件内嵌 DSP 参数、时长与文件名。
- 写入当前 CYL 时，能直写原路径则直接写回并同步 cache；无直写权限时先写入可解码副本，再通过原始 content URI 回写到原 CYL 文件。
- versionCode: 106
- versionName: 3.63-ai-4.0.29
