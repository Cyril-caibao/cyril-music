# CyrilMusic 3.63-ai-4.0.11

## 修复

- **同名播放队列堆叠**：`QueueRepository.createFromSongs` 每点一次歌都会新建一个「全部歌曲」队列，列表上限 20 个，所以左侧队列页会出现一长串同名条目。4.0.11 在应用启动时清理已有重复队列，只保留最新一个；同时安装 `AFTER INSERT` 触发器，之后新建同名「全部歌曲」队列会自动删除旧队列及旧条目。
- **轻量多轨编辑器打不开**：`StemEditorActivity.lambda$doEncode$38` 的 smali 在调用 `setBusy` 时把 `int 0` 直接当 `String` 传，ART 校验器报 `VerifyError: Verifier rejected class`。4.0.11 重写了这个编码完成回调，改用空字符串，并保留按钮状态恢复。
- **标签保存后歌词不显示**：保存 CYL/CYR 标签时，除写入容器内嵌标签外，同步写一份同名 `.lrc` 到音频旁边；播放页的歌词仓库优先读旁挂歌词，返回播放页或重启后即可显示。
- **标签成功提示颜色**：标签写入成功提示由红色改为主题绿色；失败提示仍保持红色。
- **CYL 专属 3D/EQ 入口**：专业多轨编辑器右上角新增「CYL 3D/EQ」悬浮按钮，当前播放歌曲是 `.cyl` 时显示，点击直接打开 `DspActivity` 调整 CYL 的 3D 与动态均衡器参数。

## 说明

- 队列去重只针对 `name = '全部歌曲' AND sourceType = 'manual'` 的手动队列，不动专辑、文件夹和其他命名队列。
- 歌词旁挂文件写入失败不会影响标签本身保存；内嵌标签仍是主数据源。
- 版本：`versionCode 88` / `versionName 3.63-ai-4.0.11`。
