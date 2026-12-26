# CyrilMusic 4.0.39 更新日志

版本：3.63-ai-4.0.39（versionCode 116）
重点：融合 Qtractor / LMMS / Ardour / Tenacity 特色效果，接入多轨编辑器「效果」菜单。

## 新增：效果 → 融合效果（7 个特色效果）

入口位置：专业多轨编辑器 → 效果 → 融合效果。全部为独立 Java 实现（仅参考开源项目参数与算法思路，未复制 GPL 代码），在后台线程离线处理当前选中片段，应用后刷新波形峰值并接入「回退 / 前进」。

| 菜单项 | 参考来源 | 参数 | 说明 |
| --- | --- | --- | --- |
| Bitcrush 位粉碎 | LMMS Bitcrush | 位深 4–16 bit、降采样 1–32×、干湿比 | 降低位深 + 采样保持，复古 8-bit / lo-fi 颗粒 |
| Bass Boost 低频激励 | LMMS BassBooster | 低频分频 40–180 Hz、增益 0–18 dB、干湿比 | 低架滤波提升低频厚度与冲击力 |
| Stereo Matrix 立体声矩阵 | LMMS StereoMatrix | LL / LR / RL / RR（-1..+1）、干湿比 | 声道互换、反相、宽度调整、单声道折叠 |
| ACE Delay 磁带延迟 | Ardour ACE Delay | 时间 20–1500 ms、反馈 0–95%、低通 500–12000 Hz、干湿比 | 反馈回路带低通的立体声延迟 |
| ACE Reverb 空间混响 | Ardour ACE Reverb | 房间大小 50–100%、混合 0–30…100%、阻尼 0–100% | Schroeder 梳状 + 全通结构空间混响 |
| WahWah 哇音 | Tenacity WahWah | 速度 0.1–4 Hz、深度、偏移、共振 0.5–10、干湿比 | TPT 状态变量滤波器扫频哇音，左右 90° 相位差 |
| GVerb 大厅混响 | Tenacity GVerb | 大厅大小、尾音衰减、阻尼、混合、预延迟 0–120 ms | 大空间长尾混响，左右交叉展宽 |

- 融合效果面板：暗色圆角弹窗、来源徽标、片段信息、滑块实时数值、应用状态提示。
- 每个效果均可反复调参再应用；每次应用前自动调用 `CyrUndo.beforeEffect(..., "fusion_<id>")`，支持回退 / 前进。
- 处理范围为选中片段的 L/R 主声道；3–8 声道片段其余声道保持不变（面板内已注明）。

## 修复：多声道源缓冲在编辑后失效与读取性能问题

- `CyrFfmpeg.SOURCES` 从 `WeakHashMap`（按 `PcmBuffer` data class 的内容 equals/hashCode）改为自研 `WeakIdentityMap<Source>`（按对象身份弱引用）。
- 修复均衡、融合效果、回退替换 L/R 数组或修改数组内容后哈希变化导致多声道源 WAV 映射丢失、导出退化为双声道/丢声道的问题。
- 修复每次 `readBlock` 取多声道源时对整段 float 数组重算 `Arrays.hashCode` 的性能开销，降低多声道片段播放/导出延迟。
- 弱引用 + `ReferenceQueue` 清理，不阻止 `PcmBuffer` 回收。

## 版本与构建

- `build.sh`：`NAME="CyrilMusic-v3.63-ai-4.0.39"`
- `apktool.yml`：`versionCode: 116` / `versionName: 3.63-ai-4.0.39`
- 新文件：`new-features/java/com/cyril/app/CyrFusionFx.java`、`apktool-project/smali_classes5/com/multitrack/app/ui/BarsKt$auGroups$fusion.smali`
- 修改：`BarsKt.smali`（`auGroups` 外层从 0xd 扩为 0xe，追加「融合效果」分组）、`CyrFfmpeg.java`（`WeakIdentityMap`）、`build.sh`、`apktool.yml`
- 开源参考仅作算法/参数参考：LMMS (`fd73d5d5`)、Ardour (`36cb46ed`)、Tenacity (`5433dc03`)、Qtractor (`d53f04ce`)。
