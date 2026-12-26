# CyrilMusic 4.0.42 更新日志（闪退根因修复）

版本：3.63-ai-4.0.42（versionCode 119）

## 修复：点击「效果」菜单 NPE 闪退（真正根因）

- 报错：`NullPointerException: Attempt to invoke virtual method 'java.lang.String com.multitrack.app.ui.AuItem.getLabel()' on a null object reference`。
- 根因：`BarsKt.auGroups` 里原编译代码把 `v1` 寄存器一直当作常量 13 使用（例如「降噪/恢复」分组把第 13 项 `消除嗡嗡声(D)…` 写到 `aput-object v4, v6, v1`，全程没有重新赋值）。
  4.0.39 为了把外层分组数组从 13 扩到 14，把方法开头的 `const/16 v1, 0xd` 改成了 `0xe`，导致「降噪/恢复」第 13 项写到了索引 14 并覆盖「减少混响」，索引 13 保持 null；菜单渲染遍历到该 null 项时调用 `AuItem.getLabel()` 触发 NPE。
- 修复：外层数组仍用 14 分配，但分配后立刻 `const/16 v1, 0xd` 还原，保持原有代码依赖的寄存器值不变；融合效果分组仍追加在索引 13。

## 保留的错误护栏（4.0.41）

- 效果菜单构建走 `CyrCrashGuard.auGroupsSafe`。
- 效果菜单项点击 lambda 使用 `try/catch Throwable`。
- 融合效果入口全流程 `try/catch`。
- `CyrilApp.onCreate` 安装全局未捕获异常记录器，写入 `cyr_last_error.txt`。

## 版本与构建

- `build.sh`：`NAME="CyrilMusic-v3.63-ai-4.0.42"`
- `apktool.yml`：`versionCode: 119` / `versionName: 3.63-ai-4.0.42`
