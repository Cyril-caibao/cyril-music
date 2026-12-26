# CyrilMusic 4.0.40 更新日志（热修复）

版本：3.63-ai-4.0.40（versionCode 117）

## 修复：点击「效果」菜单闪退

- 原因：4.0.39 在 `BarsKt.auGroups` 里拼装「融合效果」7 个 `AuItem` 时，把 `shortcut` 参数传成了 `null`；而 `AuItem` 构造器会执行 `Intrinsics.checkNotNullParameter(shortcut, "shortcut")`，导致每次打开「效果」菜单构建列表时抛出异常闪退。
- 修复：7 个融合效果项的 `shortcut` 改为空字符串 `""`（与其他菜单项一致）。
- 未改动其他效果逻辑与菜单顺序。

## 版本与构建

- `build.sh`：`NAME="CyrilMusic-v3.63-ai-4.0.40"`
- `apktool.yml`：`versionCode: 117` / `versionName: 3.63-ai-4.0.40`
- 修改：`apktool-project/smali_classes5/com/multitrack/app/ui/BarsKt.smali`
