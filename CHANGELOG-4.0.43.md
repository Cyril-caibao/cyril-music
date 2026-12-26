# CyrilMusic 4.0.43 更新日志

版本：3.63-ai-4.0.43（versionCode 120）

## 修复：融合效果点击提示「请先进入多轨编辑器」

- 原因：`CyrFusionFx` 的 `resolveActivity` 只能从 `EditorState.appContext` 反射或 `AppCtxProvider.app()`（Application Context）中取 Activity；`EditorState` 上并没有 `appContext` 字段，取到的是 Application，不是 Activity，所以始终返回 null。
- 多声道编辑一直正常，是因为 `EditorScreenKt` 在 Compose 里显式调用了 `CyrMultiChannel.attach(activity, state)` 注入 Activity。
- 修复：为 `CyrFusionFx` 增加 `attach(Activity, Object)` / `detach()`，在 `EditorScreenKt` 与 `CyrMultiChannel.attach` 同一位置注入，并在页面销毁时同步清理；与多声道编辑共用同一套 Activity 注入机制。
- 体验优化：如果当前没有点选片段，自动取工程中第一个可编辑片段作为处理对象，而不是直接拒绝；工程完全没有音频片段时才提示先导入。

## 版本与构建

- `build.sh`：`NAME="CyrilMusic-v3.63-ai-4.0.43"`
- `apktool.yml`：`versionCode: 120` / `versionName: 3.63-ai-4.0.43`
- 修改：`new-features/java/com/cyril/app/CyrFusionFx.java`、`EditorScreenKt.smali`、`EditorScreenKt$EditorScreen$4$invoke$$inlined$onDispose$1.smali`、`build.sh`、`apktool.yml`
