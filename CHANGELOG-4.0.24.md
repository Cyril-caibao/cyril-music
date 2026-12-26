# CyrilMusic 3.63-ai-4.0.24

## 修复轻量多轨编辑器 `StemEditorActivity` VerifyError 无法打开
- 旧版 APK 中 `smali_classes15/com/cyril/app/StemEditorActivity*.smali`（主类 + 内部类 + 48 个合成 lambda，共 55 个文件）字节码未通过 ART 校验，点击“打开轻量 CYL 编辑器”时抛出 `java.lang.VerifyError: Verifier rejected class com.cyril.app.StemEditorActivity`。
- 移除上述 55 个旧 smali 产物，改用与旧字节码行号一致的 Java 源码 `addon-source/cyr-addon-java/app/StemEditorActivity.java` 重新编译进 `classes16.dex`，并保留 `onCreate` 末尾的 `DspInline.attach` 与 `CyrLiquidGlass.install`。
- 为编译期补充 `R` 资源常量、`Nav`、`HiFiPlayer`、`Resampler`、`WavIo`、`AudioImport.decodeStereoToWav`、`CylCodec.encode` 等 stub（仅作 classpath，不打进 dex，运行时仍加载 APK 原有真实类）。

## 版本
- versionCode: 101
- versionName: 3.63-ai-4.0.24
