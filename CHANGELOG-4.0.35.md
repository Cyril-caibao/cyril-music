# CyrilMusic 3.63-ai-4.0.35

## CYL 编码器 / 解码器：FLAC 级功能全量对齐

### 位深 / 采样率 / 块大小 / 压缩档位
- WAV 输入/输出扩展到 **8 / 16 / 24 / 32 bit PCM**（8bit 按 WAV 规范无符号写回，24/32bit 小端有符号）；容器内核支持 4~32 bit，非整字节位深解码自动左对齐到 WAV 字节宽度。
- 采样率支持 **1~655350 Hz**（覆盖 FLAC 上限），块大小支持 **16~65535 样本**，压缩 profile **0~8** 全部可选（修复 profile=0 被误当默认值的问题）。
- 多声道 1~8 声道与 8/16/24/32 bit 组合已通过原生主机测试与 JNI 真调测试（6/8 声道 24/32bit 逐字节一致）。
- 24bit CYL 重封装时即使旧界面传入 16bit 参数也会自动保留 24bit（有效位深取 max）。

### 元数据块完整对齐 FLAC
编码器（`nativeEncodeEx` / `CyrCylMeta.encodeEx`）与解码器（`CylCodec.nativeMeta*` / `CyrCylMeta`）现已支持全部 FLAC 元数据语义块：
- **STREAMINFO / BITDEPTH**（容器头 + 元数据）
- **VORBIS_COMMENT**：标签上限从 64 提升到 512 条
- **PICTURE**：原生 PICTURE 块（`nativeMetaPicture` / `CyrCylMeta.buildPicture`），标签编辑器保存封面时同时写入 PICTURE 块与 METADATA_BLOCK_PICTURE 标签；`CyrTag.coverBytes` 优先读原生块
- **CUESHEET**：原生 CUESHEET 块编解码 + `CyrCueSheet` 二进制构建/解析/摘要（CD 标志、lead-in、catalog、ISRC、轨/索引）
- **SEEKTABLE**：编码时自动生成 FLAC 语义 SEEKTABLE（每 3 个 long = sample/offset/frames），与内部全帧索引并存；`nativeMetaSeekPoints` 暴露全部定位点
- **APPLICATION**：4 字节 app id + 任意负载，编码器可写入、解码器 `nativeMetaApplication` 读取
- **PADDING**：默认自动 4096 字节填充；`nativeEncodeEx` 可取 0/任意大小；标签/封面原位编辑优先复用 PADDING 保持文件大小不膨胀
- **MD5 / CRC32 / verify** 继续覆盖全部新增位深/声道组合

### 元数据原位编辑（FLAC 式，不重编码）
- `CyrTag` 新增 `readCylBlock / writeCylBlock / removeCylBlock` 通用 TLV 读写，重写时按原顺序保留未知块，并精确吃掉/补齐 PADDING；Lyrics 块（type 9）与 Vorbis Comment 同步。
- `CyrDspTag.writeInto` 改为**原位改写标签**，不再“解轨→重编码→校验”，速度大幅提升，且 100% 保留封面/CUE/APPLICATION/SEEK/PADDING/EQ/SHAPING/多声道/24bit 元数据（也消除此前的 PCM 校验失败路径）。
- `CyrCylMeta` 提供完整封装：块枚举、封面/CUE/APP/PADDING/SEEKTABLE 读取、PICTURE/APPLICATION 构建、`encodeEx` 全参数入口。
- 剖析页 `CyrAnalysis` 追加元数据摘要（标签/歌词/EQ/封面/提示表/CUE/APP/填充）。

### 验证
- 原生内核主机测试：1/2/3/6/8 声道 × 8/16/24/32bit + 4bit/20bit 容器 + 8k~655350Hz + block 16~65535 + 全部元数据块 round-trip，逐位一致并 verify 通过。
- JNI 主机真调测试（加载 libcylcodec）：8bit 单声道 / 16bit 立体声 / 24bit 3&6 声道 / 32bit 8 声道、PICTURE/CUESHEET/APPLICATION/PADDING(0 与 4096)/SEEK/标签/歌词/EQ/SHAPING/封面全部回读一致；旧 nativeEncode 16bit 旧签名兼容。
- 版本 3.63-ai-4.0.35 / versionCode 112，重编 arm64-v8a 与 armeabi-v7a `libcylcodec.so`。
