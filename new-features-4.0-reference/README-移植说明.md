# 4.0 新功能参考实现（未直接合并）

这里是上一轮 4.0 工程里的关键文件，放在这里是为了在 3.63-ai 底包上继续移植时对照，不是已经编译进底包的代码。

| 文件 | 作用 |
|---|---|
| `CyrilDsp.kt` | 10 段动态 EQ + 3D 空间声场参数/处理核心 |
| `Spectrum3D.kt` | Compose 3D 环形频谱 |
| `EffectsDialog.kt` | 3D / 动态 EQ 参数面板 |
| `CyrilRenderersFactory.kt` | 把 DSP AudioProcessor 接入 ExoPlayer |
| `PlaybackService-4.0参考.kt` | 4.0 的播放服务接法 |

## 为什么不能直接复制进 3.63-ai

- 3.63-ai 的音频链是 `com.multitrack.app.player.playback.FxAudioProcessor`（已含 10 段 EQ、AutoEQ、AI、限幅、宽度），不是 4.0 的 `CyrilDsp`；两个类都叫 EQ，但字段/接口/状态机不同。
- 3.63-ai 的 UI 是 Compose 编译后的 smali，不是 4.0 的 Kotlin 源码；直接加 `Spectrum3D.kt` 需要 Compose 编译器与对应 Kotlin/Compose 版本，不能只靠 apktool 加 smali。
- 正确路线：在 `FxAudioProcessor` 里加 3D/动态 EQ 的 DSP 字段与 `queueInput` 处理，在 `AudioFx` 里加参数持久化，然后在现有 Compose 界面/或新增一个原生 View 面板接参数。详见根目录 README 第四节。
