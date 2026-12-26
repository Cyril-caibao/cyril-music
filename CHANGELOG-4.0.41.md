# CyrilMusic 4.0.41 更新日志

版本：3.63-ai-4.0.41（versionCode 118）
重点：为效果菜单与融合效果加入错误护栏，把闪退转换为可见报错与日志。

## 新增错误护栏 `CyrCrashGuard`

- `CyrCrashGuard.report(where, Throwable)`：捕获异常 → `Log.e` → 追加写入应用私有目录 `cyr_last_error.txt` → Toast 显示「错误类型: 信息 @ 出错代码位置」。
- `CyrCrashGuard.auGroupsSafe(Object)`：通过反射调用 `BarsKt.auGroups`，若构建效果菜单时抛出异常，返回空列表并显示报错，不再让 Compose 崩溃。
- `CyrCrashGuard.install()`：在 `CyrilApp.onCreate()` 安装默认未捕获异常处理器，额外把未捕获异常写入 `cyr_last_error.txt`（仍交给系统默认处理器，不破坏进程状态）。

## 已接入护栏的闪退点

1. **效果菜单构建**：`BarsKt.EffectMenuWindow` 中 `auGroups(state)` 改为调用 `CyrCrashGuard.auGroupsSafe(state)`。
2. **所有效果菜单项点击**：`BarsKt$EffectMenuWindow$2$2$1$1.invoke()` 用 `try/catch Throwable` 包住 `onClose` 与 `item.action` 调用，异常统一走 `CyrCrashGuard.report`。
3. **融合效果入口与面板**：`CyrFusionFx.openById` 全流程 `try/catch Throwable`，任何构造弹窗/读取片段/创建视图异常都转成报错提示。

## 版本与构建

- `build.sh`：`NAME="CyrilMusic-v3.63-ai-4.0.41"`
- `apktool.yml`：`versionCode: 118` / `versionName: 3.63-ai-4.0.41`
- 新增：`new-features/java/com/cyril/app/CyrCrashGuard.java`
- 修改：`new-features/java/com/cyril/app/CyrFusionFx.java`、`BarsKt.smali`、`BarsKt$EffectMenuWindow$2$2$1$1.smali`、`CyrilApp.smali`、`build.sh`、`apktool.yml`
