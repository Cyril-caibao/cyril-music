# CyrilMusic 3.63-ai-4.0.19

## 修复

- **CYL 编辑/播放无声**：`CyrDsp.dynEq` 在归一化浮点域计算后直接 `clip((float) out)` 转 short，导致所有采样被截断为 0。改为 `clip((float)(out * 32768.0))`。这会影响轻量 CYL 编辑器试听、混音试听、主界面 CYL 播放和带 DSP 的导出。
- **多轨工程保存/读取丢失每轨起止时间**：
  - `DawExport.normalize` 不再把每条轨道的 `frames` 延长到工程总长，保留 `collect()` 计算出的真实结束点，CYL 元数据中的 `start/length` 不再全部变成“到工程末尾”。
  - `DawImport` 恢复 CYL `nativeStemRange` 返回的每轨 `startFrame`（不再强制归零），导入多轨工程后再次保存可以写回原始起始帧。
