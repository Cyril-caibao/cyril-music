# CyrilMusic 3.63-ai-4.0.7（播放回归修复）

## 真正原因
- 构建脚本把 `new-features/stub` 里的 **空壳类** 一起编进了 `classes16.dex`：
  `Codec`、`CylCodec`、`NeuralCodec`、`NeuralContainer`、`AppCtxProvider`、`AudioSpec` 等，
  与 APK 原有 dex 里的真实实现重名。
- 这些空壳类的 `Codec.decode` 直接返回 null，`CylCodec.nativeOpen` 等 native 方法没有实现；
  一旦类加载器选中空壳版本，CYL/CYR 都会解码失败或拿不到缓存目录。
- 4.0.6 新增的剖析类第一次引用 `AudioSpec`，让 `AudioSpec` 空壳也被编进 `classes16.dex`，
  进一步放大了这个问题。

## 修复
- `build.sh` 先把 stub 编译到独立的 `build/stub-classes`，只作为 javac classpath；
  `classes16.dex` 里只保留 `com/cyril/app` 的真实业务类，不再混入任何 stub。
- `CyrPlay` 回退到 4.0.5 的稳定解码路径；移除 4.0.6 的 Activity 悬浮进度条及其 `attach` 调用。
- 首次播放 CYR/CYL 时改用 Toast 提示“正在解码，首次播放请稍候”；失败时 Toast 给出具体原因。
- `CyrAnalysis` 保留，剖析页仍直接读 CYL/CYR 头，不再走 MediaExtractor。

## 说明
- 本版暂不显示进度条，先保证 CYL/CYR 能正常播放；确认稳定后再用不接触解码线程的方式补进度显示。
