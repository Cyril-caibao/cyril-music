# CyrilMusic 3.63-ai-4.0.12

## 修复与调整

- **轻量多轨 VerifyError**：继续修正 `StemEditorActivity.lambda$doEncode$40`。`CyrDspTag.mergeKV` 返回 `Object[]`，原 smali 直接把 `aget-object` 结果传给 `CylCodec.encode` 的 `String[]` 参数，ART 校验器判定类型不匹配；这版在传入前加了 `check-cast [Ljava/lang/String;`。同时保留上一版对 `lambda$doEncode$38` 的 `setBusy` 类型修正。
- **CYL 专属按钮被状态栏/菜单栏挡住**：按钮从顶部状态栏区域移到工具栏下方（topMargin 112dp），右侧留 12dp；不再盖住右上角设置齿轮。
- **液态玻璃按钮**：新增 `Widget.CyrGlass.Button` 和 `cyr_glass_button` 四层 drawable，包含冷色半透明底、顶部高光、斜向折射带、底部冷色反光、白色镜面描边；`Theme.CyrilMusic` 与 `CyrTheme` 的原生 `Button` 统一走这套样式，CYL 专属按钮也使用它（`DspButton` 直接按资源名加载 `cyr_glass_button` 并清除背景 tint，不依赖主题是否继承）。参考 `vepando/liquid-glass-react` 的边缘透镜/镜面高光层级和 `liquid_glass_widgets` 的折射带、动态高光思路，当前用 Android drawable 做无依赖轻量实现。
- **Compose 工具栏按钮**：`Palette.BtnBg`/`Palette.Border` 在深色主题改为半透明冷白（`0x33E8F2FF` / `0x66FFFFFF`），专业多轨编辑器的播放、导入、导出、分割、删除等自绘工具栏按钮不再是实心深灰，和 CYL 专属玻璃按钮统一到同一种冷色玻璃基调；受 Compose 绘制机制限制，这一层仍是透明底色 + 描边的轻量近似，不是逐帧采样背景的真实折射。

## 说明

- 轻量多轨的编码/打开 CYL 依赖原有 `CylCodec` native；这版只修校验错误，不改变 native 接口。
- Compose 主界面的自绘工具栏按钮不是 Android `Button`，这套 `buttonStyle` 不会自动作用到它们；本版通过 `Palette` 的半透明底色 + 描边先统一观感，真实背景采样折射仍需要在 `BarsKt` 的 `TBtn` 里做自绘 shader。
- 版本：`versionCode 89` / `versionName 3.63-ai-4.0.12`。
