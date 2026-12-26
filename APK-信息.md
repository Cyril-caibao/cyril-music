# APK 信息核对

## 原始底包

- 文件名：`CyrilMusic-CYR-CYL-v2.9.apk`
- 内部 versionName：`3.63-ai`
- versionCode：`76`
- 包名：`com.multitrack.app`
- 大小：129,770,875 字节
- SHA-256：`eae49d95e0df60b3f8861ce7ee0c97788bae59ccf682f3e76a02bdbf2461f1bb`
- minSdk 24，targetSdk 34，compileSdk 35
- debuggable：true
- 签名证书 DN：`CN=Cyril Merge, O=Cyril, C=CN`
- 签名证书 SHA-256：`c7486d008e181fde79f295d5c0569c4abafab32cc371b12ed4f7aeebe2bc81df`

## 本包重建验证结果（3.63-ai-4.0，含新功能）

- 重建方式：`javac` + `d8` → `apktool b apktool-project` → 注入 `classes16.dex` → `zipalign -p 4` → `apksigner sign`
- 版本：versionName `3.63-ai-4.0`，versionCode `77`
- 大小：129,938,880 字节
- SHA-256：`f971a08eb6dadf8e10ad2863e4615499840ae0de08d65a623f22290af958b24b`
- 签名证书 DN：`CN=CyrilMusic, OU=Cyril, O=Cyril, L=Shenzhen, ST=Guangdong, C=CN`
- 签名证书 SHA-256：`86cd71ff1078f567925a61e7a3db62d3780adcccf569dcf34c4cde5e646e7823`
- 底包 15 个 dex 全部保留，另加 `classes16.dex`（52,028 字节，新功能）
- `assets/encodec_enc.onnx`、`assets/encodec_dec.onnx`、`assets/lavasr/backbone_int8.onnx`、`assets/dfn3/enc.onnx` 等模型与原包 SHA-256 逐字节一致
- `apksigner verify` 通过，`zipalign -c -p 4` 通过

## 3.63-ai 原样重建（第一阶段留档）

- 重建方式：`apktool b apktool-project` → `zipalign -p 4` → `apksigner sign`
- 大小：129,914,245 字节
- SHA-256：`a3a28fa03747c8c6a86a855ef4f1027a25b5e5d37d726ba08bdc1a5eef54b97f`
- 15 个 dex 全部保留

## 说明

重建包与原包不是同一个签名，不能直接覆盖安装原版。要覆盖安装，需要原包 keystore（`CN=Cyril Merge` 对应的私钥）；没有私钥时只能卸载原版后安装重建包。详见 `README-完整源码说明.md` 第三节。
