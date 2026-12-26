# CyrilMusic 4.0.56 (versionCode 133)

## 修复：点击“能量频谱”后仍是普通波形，关闭后波形空白
- 根因：`WaveDrawKt.drawWaveform-Yod850M` 的 smali 钩子条件写反（`if-nez` 表示“非 0 跳转”）。开启时我们的频谱先画到原生 Canvas，随后仍跳回原波形代码把频谱盖住；关闭时返回 false（0）反而不跳转，直接 `return-void`，把原波形也跳过了。
- 修复：条件改为 `if-eqz`（返回 false 才继续执行原波形；返回 true 则直接返回，只显示能量频谱）。
- 开启/关闭 Toast 移除排查用诊断信息，恢复为普通提示。
