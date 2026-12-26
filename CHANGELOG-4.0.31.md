# CyrilMusic 3.63-ai-4.0.31

## 均衡器改为标准图形均衡（增益 / 衰减）
- 移除“触发阈值 / 压缩比例 / 启动时间 / 释放 / 范围”的动态压缩机制，改为 5 段图形均衡：
  80 Hz、250 Hz、800 Hz、2.5 kHz、8 kHz，每段 -12 dB ~ +12 dB（0.5 dB 一档）。
- 原生 `cyl_dsp.c` 改为 RBJ 峰值均衡器级联（Q=1.2，正增益提升、负增益衰减），仍保留 3D 空间感/立体声宽度与总强度；
  Java `CyrDsp.java` 同步为相同算法，用于轻量编辑器预览/导出。
- `DspActivity` 与 `DspInline` 每个频段只保留一个增益滑块，显示 `+X dB` / `-X dB`；时间段参数也同步保存各段增益。
- CYL 内嵌 `CYRILDSP` JSON 改为 `{f,gain}`；旧版动态压缩配置读取时按 0 dB 平直均衡迁移，不再误当作增益。
- 版本：versionCode 108 / versionName 3.63-ai-4.0.31。
