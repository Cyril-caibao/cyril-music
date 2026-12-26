# CyrilMusic 3.63-ai-4.0.20

CyrilMusic 逆向重建版 4.0.20 的源码变更快照。包名 `com.multitrack.app`，主界面为纯本地播放器，专业多轨编辑器为同包二级页面。

## 本版本修复

- `CyrDsp.dynEq`：动态 EQ 在归一化浮点域计算后乘回 32768，修复 DSP 输出被截断为 0 导致 CYL 无声。
- `CyrPlay`：解码缓存键加入 `CACHE_VERSION=4.0.20`，升级后不再复用 4.0.18/4.0.19 生成的旧静音 WAV。
- `DawExport.normalize`：不再把每条轨道的 `frames` 延长到工程总长，保留每轨真实结束点。
- `DawImport`：恢复 CYL 每轨真实 `startFrame`，多轨工程保存为 CYL 后可正确读回起止时间。
- 版本升级到 versionCode 97 / versionName 3.63-ai-4.0.20。

## 仓库内容

本仓库提交的是 4.0.20 的关键源码与改动补丁；完整反编译工程约 1 GB，APK 约 149 MB，不适合直接放入 GitHub 普通仓库，完整源码包见聊天交付的 `CyrilMusic-v3.63-ai-4.0.20-fullsource.zip`。

- `new-features/java/com/cyril/app/CyrDsp.java`
- `new-features/java/com/cyril/app/CyrPlay.java`
- `build.sh`
- `apktool-project/apktool.yml`
- `patches/4.0.20.patch`
- `CHANGELOG-4.0.20.md`

## 构建

```bash
ANDROID_HOME=/path/to/android-sdk \
JAVA_HOME=/path/to/jdk-17 \
bash build.sh
```

签名证书 SHA-256：`86cd71ff1078f567925a61e7a3db62d3780adcccf569dcf34c4cde5e646e7823`
