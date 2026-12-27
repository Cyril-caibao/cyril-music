# CyrilMusic 4.0.74 / 4.0.75 更新说明（versionCode 151 / 152）

## 4.0.74
- 歌词触发特效扩充：新增「彩虹 / 极光 / 萤火」三个自然光特效（`FX_RAINBOW=18`、`FX_AURORA=19`、`FX_FIREFLY=20`）。
  - 彩虹：SweepGradient 七色拱弧 + 副虹 + 彩色露珠折射光尘，全部为渐变光效，非手绘硬边图形。
  - 极光：多层正弦光幕 + 绿→青→蓝紫纵向渐变 + 冷色星尘。
  - 萤火：暖黄 / 黄绿真实光点 + 呼吸闪烁 + 柔光余晖 + 森林夜色环境底光。
  - 触发词扩展：彩虹/虹/七彩/虹桥/rainbow/prism；极光/北极光/欧若拉/aurora/northern lights；萤火/萤火虫/流萤/萤光/firefly 等；同时避免「雨后的彩虹」「阳光总在风雨后…有彩虹」被句首「雨/光」抢走。
- 设置页新增「离线歌词识别模型」：
  - 可分别下载中文模型 / 英文模型，并选择量级 tiny（约72MB）/ base（约129MB）/ small（约392MB）。
  - 复用 APK 内置 ONNX Runtime 1.19.2 与 Whisper quantized ONNX（encoder / decoder / decoder_with_past + tokenizer.json），下载源 hf-mirror 优先、huggingface 回退，支持进度显示与断点续下（已完成文件跳过）。
  - 模型保存到私有目录 `files/cyr_whisper_model/<zh|en>/<tiny|base|small>/`。
  - 纯 Java 实现 Whisper 80 维 log-mel 特征（`assets/cyr_mel80.bin`）、BPE byte-level 解码与 KV-cache 解码。
  - 下载完成后自动后台扫描全部歌曲（MediaStore + 文件系统兜底），按「歌名+歌手」自动去重，多份重复文件共享同一份歌词；已有同目录 .lrc 或已处理歌曲跳过。
  - 生成的带时间戳歌词只保存在 App 私有目录 `files/cyr_ai_lyrics/`（index.tsv + `<hash>.lrc`），**不写入音乐文件、不进媒体库**；歌词特效按「同目录 .lrc → 全盘 .lrc → 内嵌歌词 → 私有 AI 歌词」回退使用。
  - 同时下载中英模型时自动按歌曲语言识别；只下载单一语言模型时强制该语言转写。
  - 设置页支持「重新解析全部歌曲」清空私有歌词后重扫；App 启动时自动恢复未完成的解析。
- 标签编辑弹窗新增「导出 LRC」按钮：
  - 优先导出私有 AI 歌词，没有时回退当前已加载的同目录/全盘/内嵌歌词。
  - Android 10+ 通过 MediaStore 写入 `Download/CyrilMusic/`（无需额外存储权限），旧系统写入公共 Download/CyrilMusic。
- 修复 Android 7.x 兼容性（tokenizer 读取改用 FileInputStream，不再用 java.nio.file.Files）。
- AndroidManifest 增加 INTERNET 权限（下载离线模型）。

## 4.0.75
- 重做「月光」特效（不再使用半透明圆盘 + 硬边圆形暗斑）：
  - 球面受光月盘：径向渐变模拟左上高光、右下明暗交界与暗缘；月海暗斑改用软边径向渐变并裁剪在月盘内。
  - 月晕：广域冷蓝大气光晕 + 近月银白光晕；从月亮向左下洒落的柔和月光束（径向渐变 Additive）。
  - 薄云：横向柔边亮云缓慢掠过月面（正常混合半透明，非硬边）。
  - 月尘粒子改为银色/冷蓝柔和光点与十字微光，取消硬边实心圆点。
- 重做「光芒」特效（不再使用扁平半透明三角形）：
  - 18 道彩色棱镜体积光束：紫→蓝→青→薄荷→金→琥珀→珊瑚→玫瑰的色散光谱，径向渐变从光源白热芯向光束末端衰减，Additive 叠加，带轻微摇曳闪烁。
  - 5 道更亮的中央暖白光柱 + 顶部色散光晕（冷青 / 玫瑰 / 紫偏移叠加）+ 白色高光芯。
  - 暖金/冷青/玫瑰大气薄雾散射层，以及沿对角线分布的柔和镜头眩光环与彩色散景光斑（真实镜头特征）。
  - 光尘粒子彩色化并使用柔和散射光斑 + 白色亮芯 + 柔和拉丝高光。
- 修复：歌词特效绘制结束后重置 Paint 的 Xfermode / Alpha，避免特效切换残留混合模式。
