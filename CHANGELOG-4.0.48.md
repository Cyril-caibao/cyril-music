# CyrilMusic 3.63-ai-4.0.48（versionCode 125）

## 1. 修复「写入工程失败：Field 'kotlin.Triple.first' is inaccessible」
- 原因：编译桩 `new-features/stub/kotlin/Triple.java` 把 `first/second/third` 写成 public 字段，javac 生成直接 `iget`；APK 内真实 Kotlin Triple 的字段是 private final，只有 public `getFirst()/getSecond()/getThird()`，Android 运行时访问抛出 `IllegalAccessError`。
- 修复：编译桩改为 private 字段 + public getter，与真实 Kotlin 标准库一致；所有 `.first/.third` 直接字段访问改为 `.getFirst()/.getThird()`。
- 同步修复另外两处同源隐患：`CyrEditorDsp`（DSP 写入）与 `CyrFusionFx`（融合效果写入）同样直接访问 Triple 字段，改为 getter，避免后续功能触发同类崩溃。

## 2. 湿声（混响）增强
- 原因：Schroeder 混响输入增益系数仅 0.13，混响湿声比直达声低约 25–50 dB，实际听感几乎无湿声。
- 修复：湿声输入系数提升到 1.0（约 7.7 倍），默认 50% 混响量下湿声与直达声相比约 -9.5 dB，可明显听到；100% 混响为浓混响（湿声约 -4.5 dB）。`混响量` 滑杆改名为 `混响量（湿声）` 并补充说明；0% 仍为纯干声。
- JVM 实测：0.5s 440Hz 脉冲串 + 1.5s 静音，混响 100% 时尾部 RMS 0.00152（原 0.000198），干段总 RMS 0.110（原 0.0755）；混响 0% 尾音仍为 0。文件声道源 vs 数组源逐样本 max diff 仍为 0。

## 3. 点击窗口外不关闭
- `CyrSpatial` 创建 Dialog 后调用 `setCanceledOnTouchOutside(false)`；点击变暗背景不再关闭全景声窗口，仅右上角 ✕ 关闭，避免误触导致声场编辑丢失。

## 4. 验证
- 完整 new-features Java（Android stub + FFmpegKit）编译通过；APK 签名与 `apksigner verify` 通过（4.0.48 / versionCode 125）。
- 文件声道等价测试（单线程、2 线程、0.5s/1.0s 分块）PCM max diff = 0；湿声量测试通过。
