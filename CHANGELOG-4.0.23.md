# CyrilMusic 3.63-ai-4.0.23

## CYL 边解码边播放（秒播）
- 新增本地 `127.0.0.1` 流式 HTTP 服务 `CyrStreamServer`：未缓存的 CYL 不再等整首解码完成，ExoPlayer 直接按 Range 流式读取 WAV，解码器写多少就能播多少，首帧立即可播。
- 支持播放中 seek 到尚未解码的位置（自动等待解码追上）；整首解码完成后自动落盘缓存，后续播放直接走原缓存快速路径。
- `CyrPlay` 重构为流式双线程管线：native 解码写 `.raw`（写头/每块后立即 flush），DSP 线程 tail `.raw` 做原生流式处理写 `.dsp`；无 DSP 时 `.raw` 直接改名为缓存文件。
- Manifest 增加 `android:usesCleartextTraffic="true"` 供本机回环 HTTP 使用。

## 原生流式 3D / 动态均衡
- 新增 `cyl/cyl_dsp.c`：把 Java `CyrDsp.apply` 的 3D 空间声场 + 5 段动态均衡完整移植为原生 C 流式实现（逐状态跨块保持，输出与 Java 版逐采样一致）。
- 新增 JNI 桥 `CyrDspNative`（`nativeCreate / nativeProcess / nativeDestroy`）。
- 180 秒音频原生 DSP 用时约 0.31s（约 580× 实时），彻底移除 Java 侧 `Wav.read + CyrDsp.apply + Wav.write` 的 1.5s 级整段处理瓶颈。

## 实时解码进度反馈
- 新增 `CyrDecodeNotify`：后台解码期间每 250ms 更新系统通知进度条（低优先级、无声、不可滑除），同时每 800ms 节流 Toast 显示 “CYL 解码中 xx% · 边播边解码”，完成/失败均提示并撤销通知。

## 曲库刷新修复
- `CyrPerm.onResume` 回到前台时节流触发一次曲库重扫，返回应用即可在“全部歌曲”看到新增的 CYR / CYL。
- 多轨编辑器导出 `.cyr` / `.cyl` 成功回调里自动调用 `CyrPerm.refreshLibrary()`，导出后无需重启即可在列表看到新文件。

## 轻量多轨编辑器稳定性
- 液态玻璃绘制 `CyrLiquidGlassDrawable.draw` / `CyrLiquidGlass.apply` / 列表行刷新全部加入 Throwable 保护，玻璃背景异常时回退到普通半透明背景，不再阻断轻量多轨编辑器打开。

## 版本
- versionCode: 100
- versionName: 3.63-ai-4.0.23
