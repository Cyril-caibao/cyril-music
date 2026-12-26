# CyrilMusic 3.63-ai-4.0.13

## 玻璃按钮修正

- **去掉“小胶囊错位”**：4.0.12 的 `cyr_glass_button` 用 `bottom=18dp` 等内缩层做顶部高光，按钮高度较小时就会出现“外层大胶囊 + 内部小胶囊错位”的效果。这版把所有高光、斜向折射带、底部反光层都改成**与按钮同尺寸的全尺寸层**，只靠圆角裁切，不再用内缩；同时把 `Widget.CyrGlass.Button` 的 elevation 从 6dp 改成 0dp，去掉额外投影。
- **两个并排玻璃按钮增加间距**：`DspInline` 的“保存参数 / 写入当前 CYL”之间增加 4dp 间隔，避免两个圆角胶囊贴在一起产生接缝错觉。
- **切换页签玻璃化**：新增 `cyr_glass_tab` 与两个高亮变体，给 `activity_main.xml` / `activity_stem.xml` 里的 `btnNavPlay`、`btnNavCyl`、`btnNavCyr` 全部套上玻璃背景；当前页签（CYR 或 多轨）额外使用青/蓝高亮玻璃底，页签高度固定 38dp，保留文字高亮，`backgroundTint` 清空避免系统主题二次染色。

## 说明

- 这版仍然是 Android 静态 drawable 近似：半透明冷色基底 + 顶部镜面高光 + 斜向折射带 + 底部冷色反光 + 1dp 白色描边；没有逐帧采样背景位移，和 `vepando/liquid-glass-react` 的真实背景折射仍有差距。
- 版本：`versionCode 90` / `versionName 3.63-ai-4.0.13`。
