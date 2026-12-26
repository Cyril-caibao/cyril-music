# CyrilMusic CYR / CYL 多轨改造工程（v2.7）

基于 CyrilMusic 原版 APK（R8+Compose，14 个 dex）合并自研 `classes15.dex` 与 `libcylcodec.so`，在原版专业多轨 DAW 界面上直接导入/导出 `.cyr`、`.cyl`。

## v2.8 修的问题（重点）

1. **校验失败“PCM 校验不一致”**：中侧/自适应立体声模式把 L−R 差值按 16 位存，差值超过 ±32767 就被截断，解码无法还原。已把差值子帧改为 17 位（自适应模式 18 位），16/24 位源均无损。
2. **导出卡 90%**：编码收尾计算“流 CRC”时把整个文件 malloc 进内存，手机上 OOM/长时间卡住。改为 1MB 分块流式计算，编码与校验两处都改。
3. **校验阶段无进度**：新增 `cyl_verify_progress` 与 JNI `nativeVerifyProgress`，导出时 92%→95.5% 真实推进。
4. **浮窗缩放/全屏切换回到初始界面**：四个 Activity 的 `configChanges` 补上 `smallestScreenSize|density`，避免窗口尺寸变化触发 Activity 重建。

## v2.7 修的两个问题

1. **导出时右上角显示“导入中”**
   原版状态栏文案写死在 `BarsKt`（`"\u5bfc\u5165\u4e2d "`）。已在 smali 中改为调用
   `Lcom/cyril/app/DawExport;->statusPrefix()Ljava/lang/String;`，导出期间返回“导出中 ”，导入仍返回“导入中 ”。

2. **进度卡在 95%**
   根因是编码进度轮询线程（`progressPoller`）在 `nativeEncode` 返回后没有被停掉，仍每 250ms 用 `0.05 + 0.9 * done/total` 把进度重算并写回 0.95，覆盖了校验、写文件阶段的真实进度。
   修复：编码一返回立即 `interrupt()` 轮询线程；进度改为分阶段
   `0.02 → 0.90（编码）→ 0.92（校验）→ 0.96 → 1.00（写入下载目录，按字节推进）`；
   所有状态写入统一 `Handler.post` 到主线程（Compose 状态不再跨线程写）。
   另加阶段 Toast：“编码完成，正在校验文件… / 校验通过，正在写入下载目录…”，失败时也会清掉进度。

## 目录

- `apktool工程/`：合并后的关键 dex 与 AndroidManifest（完整工程需配合原版 14 dex、res、assets、lib）
- `cyr-addon-java/`：自研 Java（`DawImport` / `DawExport` / `DawSwitch` / `NeuralCodec` 等）
- `cyr-addon-cpp/`：`cyl_jni.c` 与 CYL 内核副本
- `dex补丁/`：`SmaliTool.java`（单 dex 反汇编/回汇编）、`DexPatch.java`
- `build_merge.sh`：七步重建脚本（同步资源 → pass1 → R.java → javac+d8 → 注入 dex/so/模型 → apktool b → zipalign+apksigner）

## 五处 smali 补丁（classes5 / classes8）

1. `EditorState.importUri(Uri)` 头部：`.cyr/.cyl` 走 `DawImport` 早退
2. `EditorState.exportTo(Uri,String)` 头部：走 `DawExport`
3. `EditorScreenKt$EditorScreen$5$1$9$1.invoke`：`isCylFormat` 时直接 `DawExport.startDirect`，绕过 SAF
4. `BarsKt$ExportWindow$2$3`：导出菜单三行（CYL 无损 / CYL p6 / CYR）
5. `BarsKt` 状态栏：`导入中 ` 改为 `DawExport.statusPrefix()`
6. `classes8`：绿色音符 FAB 三界面循环 + `editing` 初值走 `DawSwitch.initialEditing()`

## 校验

- `class_defs_size`：classes5 = 383、classes8 = 782
- `dexdump -f` 可读；`classes5` 中已无 `"导入中 "` 字面量，改为 `statusPrefix` 调用
- 签名 CN=Cyril Merge，SHA-256 `c7486d008e181fde79f295d5c0569c4abafab32cc371b12ed4f7aeebe2bc81df`

## v2.9 追加

- 修上一条“差值扩展位深”在 mode 1（独立双声道）上误扩展的问题：现在仅中侧/自适应模式（mode 2/3/4/5）使用 17/18 位差值子帧，mode 1 保持原位深。
- 主机回归通过：单帧随机 4096×2ch（3 轨）badL=badR=0；1/2/3 轨 20s 全曲 verify=0；3 轨 205s、不同起始点、p4 与 p6 均 verify=0。
