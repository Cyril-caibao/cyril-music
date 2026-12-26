# CyrilMusic 3.63-ai-4.0.34

## CYL 多声道支持（1~8 声道）
- 确认旧版 CYL 容器/帧编码/JNI/DAW 导入导出均硬限制 1/2 声道；本版在原生 CYL 编解码内核新增多声道帧模式 mode 6（>2 声道时每个声道一个独立子帧），容器头部声道字段支持 1~8（CYL_MAX_CH=8）。
- `cyl_frame_encode/decode` 支持 3/4/5.1/7.1 等多声道逐位无损编解码，校验 MD5 / CRC 与旧 1/2 声道文件完全兼容（旧文件无需转换）。
- JNI 层 `cyl_jni.c` 放宽 WAV 读取到 1~8 声道，`file_src_read` 支持多声道交错读取、单声道/立体声向多声道容器补零映射；`nativeEncode` 自动取所有 stem 的最大声道数，混音矩阵扩展到 N 行；`nativeDecodeToWav` / `nativeDecodeRangeToWav` 写出多声道 WAV。
- 多轨编辑器导出 `.cyl/.cyl6`：新增 `CyrCyl` 桥接，工程存在 >2 声道时逐轨写出 N 声道 WAV 并调用原生 CYL 编码、校验（多线程校验失败自动单线程重编）；1/2 声道继续走旧立体声导出。
- 多轨编辑器导入多声道 `.cyl`：识别头部声道数 3~8，逐轨解码为 N 声道 WAV，非工程采样率/位深时用 FFmpeg 转为 16bit 工程采样率（`-ac N` 保留声道数），登记为多声道 `PcmBuffer` Source 并保留轨名与时间线起止。
- Stem 编辑器打开多声道 `.cyl` 时可正确显示声道数（N 声道），试听/导出分轨沿用原生 N 声道 WAV；`CyrDspTag.writeInto` 重封装自动保留原声道数。
- 版本 3.63-ai-4.0.34 / versionCode 111，重编 arm64-v8a 与 armeabi-v7a `libcylcodec.so`。
