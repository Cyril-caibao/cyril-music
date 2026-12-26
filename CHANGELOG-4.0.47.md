# CyrilMusic 3.63-ai-4.0.47（versionCode 124）

## 1. 渲染速度：多线程分块流水线
- CyrSpatialEngine 重构为「多 worker 并行分块计算 → 主线程按序衔接全局混响/LFE → 并行格式化 → 按序写 WAV」流水线。
- 每个分块带 0.2 秒预热前缀（warmFrames = max(采样率/5, 最大早期反射延迟+8)），早期反射缓冲、遮挡/近场/低通/双耳滤波器在预热段收敛，验证与单线程旧实现逐样本一致（max diff = 0）。
- 全局 Schroeder 混响状态由主线程按分块顺序推进，避免分块接缝。
- 新增渲染参数：并行线程数（0=自动，按 CPU 核心数留出主线程与输出线程）、分块时长（0.5–4.0 秒，默认 1.0 秒）、分块内存预算（默认 40 MB）。
- 场景「房间」页新增「并行渲染 · 多线程分块 / OOM 防护」区，可调线程/分块并显示实时状态。
- 渲染进度回调驱动按钮「渲染中 NN%」，完成后状态栏显示并行线程数 / 分块数 / 耗时。

## 2. OOM 闪退修复
- beginApply 不再在 UI 主线程一次性分配两条整段 float[]（outL/outR）：renderEx 传入 outLeft=null/outRight=null，仅保留很小的分段包络数组。
- 渲染全过程移入后台线程；捕获 Throwable（含 OutOfMemoryError），OOM 时提示「内存不足（OOM）…请缩短片段、减少对象，或改用双耳 / 5.1 / 7.1 布局」并清理半成品 WAV 与 sidecar，不再闪退。
- 分块在途缓存受 chunkMemoryMb 限制：window = min(workers+1, 预算/单块字节)，限制同时在途的分块结果数量。
- 渲染结束后先 System.gc()，再通过 CyrFfmpeg.readSpatialStereo 从 WAV 流式读取 L/R 到 PcmBuffer，PeakExtractor 也在后台线程计算。
- 多声道码流床对象按分块从 WAV 只读取当前声道的一小段（含 100ms ITD 余量），不把整条通道复制进堆内存。

## 3. TrueHD / E-AC-3 JOC 码流解码接入
- CyrFfmpeg 新增 StreamInfo / probeAudioStream：优先 FFprobeKit 探测 codec_name / profile / channels / channel_layout / sample_rate / bit_rate / duration，失败回退 `FFmpegKit -hide_banner -i` 日志解析。
- 对 .thd/.truehd/.mlp/.eac3/.ec3/.ac3 及 mkv/mka/m2ts/mts/ts/mp4/m4a/mov/webm 容器自动探测；原始码流在 `-i` 前强制 `-c:a truehd|mlp|eac3|ac3`，输出仍为 `-map 0:a:0 -vn -sn -dn -c:a pcm_s16le -ar 44100` 的 WAV。
- 识别 TrueHD + Atmos / E-AC-3 JOC/Atmos profile，解码时把码流信息挂到 PcmBuffer。
- 新增透明文件选择 Activity `CyrStreamPickerActivity`（已在 AndroidManifest 注册）；全景声「互通」页新增「选择文件并解码 TrueHD / E-AC-3 JOC」按钮，解码后自动把 5.1 / 7.1 / 7.1.4 多声道床按 FL/FR/C/LFE/SL/SR/… 生成 3D 对象并对齐方位，可直接渲染。
- 对象上限由 8 放宽到 16，支持完整 7.1.4 床；3D 视图对象投影数组同步扩到 16。
- 对象元数据增加 source_stream 字段，记录 TrueHD / E-AC-3 JOC 等来源说明。
- 说明：FFmpeg 输出的是标准多声道床；E-AC-3 JOC / TrueHD Atmos 的 EMDF/OAMD 对象子流完整重建需移植 OpenJOC 的 Rust 解码器，本版尚未移植，界面与文案已如实标明「检测 profile + 床声道对象化」，不声称恢复原始对象。

## 4. 验证
- 引擎单 JVM 编译通过；完整 new-features Java（含 Android stub / FFmpegKit）javac 编译通过。
- 文件声道源 vs 内存数组源：4 声道 2 秒、含反射/混响/距离衰减，单线程 1.0s 分块与 2 线程 0.5s/1.0s 分块对比 PCM 逐字节 max diff = 0。
- 4.0.46 时 47 项引擎 JVM 自测曾全过；本轮重构后以新旧引擎逐样本对比（最大差异 0）+ 文件声道等价测试作为回归依据。
- 注：当前环境无 Android 真机/模拟器，UI 与系统 SAF 文件选择、FFmpegKit 运行时解码未实机验证。
