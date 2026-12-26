# APK 内 AI 模型与 Native 库清单

以下文件全部原样保留在 `apktool-project/` 中，未删减、未重编码。

## AI 模型（assets）

| 文件 | 大小(字节) | SHA-256 |
|---|---:|---|
| `assets/dfn3/config.ini` | 2,067 | `415eb925d44990d938fb739f514aa3662c1ec0ea836cff044fa1291b82cb4290` |
| `assets/dfn3/df_dec.onnx` | 3,340,803 | `23114ce3b0f6464b763ee62f7bb8aab6b2a129a21eabd5bcfe59413db05f278a` |
| `assets/dfn3/enc.onnx` | 1,954,042 | `7c5399d3da8a50ebef1c1a0ae421b33376aa5e45d0e92df16da7e83c9c131916` |
| `assets/dfn3/erb_dec.onnx` | 3,292,397 | `ab669a1d10afe20911728b33053a452071042317a90581092b325da7b2f9d895` |
| `assets/encodec_dec.onnx` | 23,556,108 | `bef7665330e0dc7d22fae28ad140b7d2dade3769018a5eedc1dcb58a86a9eaf0` |
| `assets/encodec_enc.onnx` | 31,828,190 | `9d240d52cb700aba810d766a459aacea68567e23c8f8a99823e8b04021a968ac` |
| `assets/lavasr/backbone_int8.onnx` | 13,211,106 | `1a61a1b01254bf28af34aecdfdb580e77892cb9e02e038c691fac2a5fce2837f` |
| `assets/lavasr/head_int8.onnx` | 1,064,942 | `f801a5c7fb49dcd3c6c8e3ecba0df83ed72a4af0a389b907a5f9e1fa319a0ed2` |

## Native 库（lib）

| 文件 | 大小(字节) | SHA-256 |
|---|---:|---|
| `lib/arm64-v8a/libcylcodec.so` | 85,392 | `f7930c7b17d2c91a67197afdfd77fdae976339dca8b2e755e3cd78888d0bfa7a` |
| `lib/arm64-v8a/libdatastore_shared_counter.so` | 7,112 | `d3e48717c9aa147e0ab21063ba0e8e0211cabf8bf40b222640829519edbf58e1` |
| `lib/arm64-v8a/libonnxruntime.so` | 17,575,696 | `b414d0bab0f1b1fcaf78423c9a8d9b74e15fb44297605861e8eeada325af7bc5` |
| `lib/arm64-v8a/libonnxruntime4j_jni.so` | 866,128 | `b1cc22660e96a0a2e0617cbb99e7f5dc1dea33853fe9588ee48319984685b89e` |
| `lib/armeabi-v7a/libcylcodec.so` | 81,024 | `5f0f3a902b240b8763a1dcce5d3b3b9eef25b482c2677363a14f73066088d7fa` |
| `lib/armeabi-v7a/libdatastore_shared_counter.so` | 4,416 | `716c5d8d2cac8ca0edf65da8f139c7886b726ac79d542a14edeb94994ba6d3dc` |
| `lib/armeabi-v7a/libonnxruntime.so` | 12,290,332 | `174233cf1a3f841f1eac82a4328f4f23f8819d5c62969c09e994a6b1abf498c1` |
| `lib/armeabi-v7a/libonnxruntime4j_jni.so` | 730,540 | `0302c3f35feac8af416756e5e99181be065857ff42275f9bd2823a7b9c7b57c8` |
