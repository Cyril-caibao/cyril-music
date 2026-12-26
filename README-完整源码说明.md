# CyrilMusic 3.63-ai 完整逆向源码包

对应底包：`CyrilMusic-CYR-CYL-v2.9.apk`（APK 内部版本名实际是 `3.63-ai`，versionCode 76）。
本工程已合并 4.0 新功能并升版为 `3.63-ai-4.0` / versionCode 77，新增 `classes16.dex`。

## 一、这份 ZIP 里有什么

```
CyrilMusic-3.63-ai-4.0-fullsource/
├── apktool-project/      ← 完整可重建工程（重点）
│   ├── AndroidManifest.xml
│   ├── apktool.yml
│   ├── smali/ … smali_classes15/   （15 个 dex 的全部 smali，32,799 个 .smali）
│   ├── res/                        （全部资源）
│   ├── assets/                     （全部 AI 模型，75MB，未删减）
│   ├── lib/                        （arm64-v8a + armeabi-v7a 全部 .so，31MB）
│   ├── kotlin/、META-INF/、original/
├── java-source/          ← JADX 全量 Java 反编译（20,552 个文件）
├── addon-source/         ← 原源码包里的 cyr-addon-java、cyr-addon-cpp、dex补丁
│   └── legacy-build/     ← 原始 build_merge.sh 与 README（历史脚本，不能单独跑）
├── tools/apktool.jar     ← apktool 2.9.3
├── keystore/             ← 重建测试用签名（不是原包签名）
├── original/             ← 原包解码后的 Manifest、apktool.yml、原 META-INF 证书
├── new-features/         ← 4.0 新增功能源码（Java）+ 编译期桩 + 预编译 classes16.dex
│   ├── java/com/cyril/app/   （CyrDisk/CyrPlay/CyrFmt/CyrDsp/CyrDspTag/DspActivity…）
│   ├── stub/                 （编译期桩，仅供 javac 引用）
│   ├── prebuilt/classes16.dex
│   └── 说明.md               （6 处 smali 补丁逐条说明）
├── patches/              ← 可选补丁（导入落顶部）
├── new-features-4.0-reference/  ← 4.0 的 DSP/3D 参考源码（历史参考）
├── APK-AI模型与Native库清单.md
├── APK-信息.md
└── build.sh              ← 一键重建
```

### 关键数字

| 项目 | 值 |
|---|---|
| 原始 APK 大小 | 129,770,875 字节 |
| 原始 APK SHA-256 | `eae49d95e0df60b3f8861ce7ee0c97788bae59ccf682f3e76a02bdbf2461f1bb` |
| 包名 | `com.multitrack.app` |
| versionName / versionCode | `3.63-ai` / `76` |
| minSdk / targetSdk / compileSdk | 24 / 34 / 35 |
| dex 数量 | 底包 15 + 新功能 `classes16.dex` = 16 |
| AI 模型 | 8 个 ONNX + 1 个 config.ini，共约 77.9MB |
| native 库 | arm64-v8a + armeabi-v7a，共约 31MB |
| Java 反编译文件 | 20,552 |
| 完整重建 APK | 129,914,245 字节，已验证签名与 zipalign |

## 二、怎么构建

要求：JDK 17、Android SDK build-tools 34.0.0（或 35.x）、Linux/macOS。

```bash
cd CyrilMusic-3.63-ai-4.0-fullsource
chmod +x build.sh
./build.sh
```

输出：`dist/CyrilMusic-v3.63-ai-rebuilt.apk`

如果 SDK 不在默认位置：

```bash
ANDROID_HOME=/path/to/android-sdk BUILD_TOOLS=/path/to/build-tools/34.0.0 ./build.sh
```

换自己的签名：

```bash
KEYSTORE=/path/to/your.jks KS_ALIAS=yourAlias KS_PASS=yourPass KEY_PASS=yourPass ./build.sh
```

`build.sh` 做五件事：编译 `new-features` Java → `d8` 出 `classes16.dex` → `apktool b` → 注入 `classes16.dex` → `zipalign -p 4` + `apksigner sign` + 校验。本机已用同一脚本成功重建并验证，16 个 dex 都在，AI 模型 SHA-256 与原包逐字节一致。

> 已打补丁的 `apktool-project` 就是本包内这一份：`AndroidManifest.xml`、`apktool.yml` 与 5 个 smali 已是新功能状态，不需要再手工 patch。

## 三、必须说清楚的限制：为什么不能“字节级一模一样”

这不是偷懒，是 APK 逆向的客观边界：

1. **原签名私钥不在任何源码包里**。原包证书是 `CN=Cyril Merge`，SHA-256 `c7486d00…81df`；没有私钥就无法生成同签名 APK。重建包默认用 `keystore/cyrilmusic-release.jks`（`CN=CyrilMusic`，SHA-256 `86cd71ff…e7823`）。要覆盖安装原版，必须用你手里的原 keystore；否则只能卸载旧版再装。
2. **原包是 Kotlin + Jetpack Compose + R8 优化/混淆后的产物**。JADX 反编译出的 `java-source/` 是“可读的 Java 等价代码”，不是原始 Kotlin 工程；其中 32 个方法有反编译错误，不能直接 Gradle 编译成原包。真正可重建的是 `apktool-project/` 里的 smali 工程。
3. 因此本包能保证的是：**同包名、同版本号、同 15 个 dex 的 smali、同 res、同 assets（含全部 AI 模型）、同 native 库、功能一致**；重建包与原包体积只差约 143KB（签名块与压缩差异），不是“精简版”。
4. 如果谁声称能从 APK 还原出原始 Kotlin 工程并字节级复刻，那是不准确的。你要的“完整、包括 AI 模型、可直接编译”，这份包给的是完整可重建工程 + 全量 Java 参考源码；不是伪造的“原工程”。

## 四、4.0 新功能（已合并进本工程）

本包不是“底包原样”，已把 4.0 的功能真正接到 3.63-ai 上，共 6 处 smali 补丁 + 1 个独立 dex（`classes16.dex`，46KB）：

1. **CYL / CYR 磁盘扫描**：`MediaScanner.queryMediaStore` 返回前调用 `CyrDisk.enrich(context, list)`，补扫 MediaStore `Files` 表里的 `.cyl/.cyr`，再遍历外部存储（跳过 Android/obb/LOST.DIR/cache，上限 12000 文件）。识别 CYL 64 字节头/CYR v1/v2/HiFi 头，读时长并生成 `SongEntity`（id 用 `0x3000…` 段，避开 MediaStore id）。
2. **CYL / CYR 解码播放**：`PlaybackManager.toMediaItem` 的 `getUri()` 改为 `CyrPlay.uri(song)`。命中缓存直接给 `file://` WAV；否则后台解码（CYL 走 `nativeOpen/nativeDecodeToWav`，CYR 分 HiFi 流式提取、v2 神经解码、旧版 `Codec.decode`），转 WAV 后若带 `CYRILDSP` 标签先做 3D/动态 EQ，再写进缓存目录。主线程最多等 4.2 秒，超时回落原 uri 并 Toast。
3. **启动接着上次歌曲与进度**：`AppContainer.restoreLastPlayback` 的 `autoPlay` 由 `false` 改为 `true`；起始位置仍由 `queue.getCursorPositionMs()` 从数据库恢复。
4. **每首歌右侧格式信息**：`SongRowKt` 的 `formatTime(durationMs)` 改为 `CyrFmt.rightText(song)`，输出如 `4:57 · FLAC 44.1k/16`；识别 FLAC/MP3/WAV/CYL/CYR/M4A/OGG/APE/WV/Opus，未知格式只显示时长。
5. **3D + 动态均衡参数无损写入**：`StemEditorActivity.lambda$doEncode$40` 在调用 `CylCodec.encode` 前合并 `CYRILDSP` 标签（Vorbis Comment `K=V`，值就是参数 JSON），保证编码出的 `.cyl` 自带参数；`DspActivity` 面板可随时改，`CyrDspTag.writeInto` 也能对已有 `.cyl` 逐轨解码→`nativeEncode` 重封装→`nativeVerify` 后原地写回。
6. **编辑器右上角“3D/EQ”入口**：`StemEditorActivity.onCreate` 注入 `DspButton.attach()`，运行时反射读 `cylFile` 传给面板。
7. **导入轨道落顶部**：`Project.addTrack()` 由 `add(size, Track)` 改为 `add(0, Track(0))`，导入音频/新建轨道出现在最上方；补丁已内置，`patches/导入落顶部/` 保留原 patch 供回滚。

### 3D 与动态均衡到底做了什么

- 3D：M/S 宽度扩展 + 左右 Haas 延迟（默认 3ms），强度与宽度可调，全部参数在 Java（`CyrDsp`）里算。
- 动态均衡：5 段（80/250/800/2500/8000Hz）RBJ 带通 + 包络跟随 + 动态衰减，`y = x + (g-1)·bp`，每段阈值、比例、起停时间可调。
- 面板入口：多轨编辑界面右上角“3D/EQ”；也可 SAF 选一个 `.cyl` 直接写入。

### 已知边界（实测前请先知道）

- 新 dex 是 Java + d8，未在真机跑过；CYL 神经编码的长文件解码可能超过 4.2 秒，首次播放会 Toast 回落。
- 重写已有 `.cyl` 依赖 `nativeEncode` 全轨解码再封装，超长多轨文件耗时/内存未实测。
- 底包已有 10 段 AutoEQ 与 `AudioFx` 空间音频，本套 `CyrDsp` 是叠加在其上、只在解码缓存 WAV 时生效，不改底包播放链。

## 五、目录里哪些东西不要误用

- `java-source/`：阅读、搜索、定位逻辑用；不要直接当 Gradle 工程编译。
- `addon-source/legacy-build/build_merge.sh`：原作者的“二次改造脚本”，依赖 `cm_work/base`、`cyrilcodec-android`、`cyrlossless`、`toolchain/apktool.jar`，这些不在原 ZIP 里，路径也硬编码为 `/home/user/.tools/tc/...`，不能单独运行。仅作历史参考。
- `keystore/cyrilmusic-release.jks`：测试签名，密码 `cyrilmusic2026`，alias `cyrilmusic`；不是原包签名。
- `original/META-INF/`：原包的证书/签名文件，只用于核对，不要拿来给新 APK 签名（签名会失效）。
