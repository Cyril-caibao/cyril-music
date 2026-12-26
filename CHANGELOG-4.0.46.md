# CyrilMusic 3.63-ai-4.0.46（versionCode 123）

## 自测
- JVM 引擎测试 47 项全部通过：10 种输出布局（2/4/6/8/10/12/16/4/9/16 声道）WAV 头/`cyrO` 元数据块、双耳方向性、头追 yaw/pitch 旋转、遮挡低通与衰减、近场低频、发散加宽、区域排除、通道锁定、9.1.6 顶部声道、AmbiX 1/3 阶方向编码、ADM XML / DAMF YAML、极端参数软限幅（峰值 0.9796）。
- 修复 5.1.4 / 7.1.4 顶部声道（TFL/TFR/TRL/TRR）早期反射/混响映射遗漏的问题；早期反射与混响现在正确分配到顶部声道。

## 新增：3D 全景声界面扩展（全图形化）
### 视角与导航
- 场景内左下角新增「视角摇杆」：按住拖动连续旋转视角（偏航/俯仰），松手复位；与拖空白旋转、双指缩放并存。
- 场景下新增快捷条：能量图 开/关、自动旋转视角 开/关、复位视角。
- 听者朝向箭头绘制在地面环上；HUD 增加摇杆操作提示与听者偏航角。
- 3D 场景固定在窗口上方不随控制区滚走；下方改为「对象 / 房间 / 声场 / 互通」四页签，状态条固定在底部按钮上方。

### 对象式功能（libspatialaudio / Cavern / OAR / ROAR / OBR 思路）
- 每对象新增：对象发散 Divergence（0–100%）、遮挡 Occlusion（0–100%）、近场效应 Near-field（0–100%）、区域排除 Zone（0–100%）、通道锁定 ChannelLock 开/关。
- 双耳：Divergence 等效加宽声像；Occlusion 直达低通（20k→650Hz）+ 衰减；Near-field 低频增强（170Hz 低架，随距离衰减）；ChannelLock 收紧宽度。
- 多声道：Divergence/Spread 混合扩散；Zone 抑制对侧扬声器（最多压制 90%）；ChannelLock 锁定最近非 LFE 扬声器；9.1.6 布局新增 16 声道（L/R/C/LFE/Lw/Rw/Ls/Rs/Lb/Rb + 6 顶部）。

### 场景式 / Ambisonics（OAR / ROAR / SAF / SPARTA / IEM / Resonance 思路）
- 新增 AmbiX 1 阶（4ch）/ 2 阶（9ch）/ 3 阶（16ch）输出：ACN 排序 + SN3D 归一化，球谐编码支持对象宽度按阶衰减扩散。
- 场景中 AmbiX 模式绘制 26 个斐波那契球面虚拟解码点。
- 新增加 9.1.6 扩展布局并更新扬声器自动绘制。

### 房间声学（SAF / SPARTA RoomSim / IEM RoomEncoder / Resonance Audio 思路）
- 新增图形化滑块：早期反射 0–100%、混响量 0–100%、RT60 倍率 0.5–1.8×、距离衰减 0–100%、LFE 分频 60–200Hz；实时显示自动/有效 RT60、听者朝向、双耳配置与 HRTF。
- 混响/反射强度、距离衰减与 LFE 分频已接入离线渲染链路。

### 双耳 / 头追（OBR / OAR / ROAR / Resonance Audio / libmysofa / SSR 思路）
- 双耳配置：直达 Direct / 环境 Ambient / 混响 Reverberant（控制直达/早期/混响比例）。
- HRTF 预设：KEMAR / SADIE II / 宽声场（参数化 ITD、头影、远耳低通近似）。
- 听者 3DoF 朝向：偏航 -180…180°、俯仰 -90…90°、滚转 -90…90°，同时作用于双耳、多声道 panning 与 AmbiX 编码；附「复位听者朝向」。

### 可视化
- 能量图：按对象方位、增益、距离实时绘制 36 向极坐标能量多边形（IEM EnergyVisualizer 思路）。
- 自动旋转视角、复位视角、听者朝向箭头。

### 交换 / 导出（libadm / truehdd / OpenJOC / Cavern 思路）
- 新增「互通」页签，可分别开关：对象 JSON（.objects.json）、ADM XML（.adm.xml，ITU-R BS.2076 风格）、DAMF YAML（.damf.yaml，0.5.1 风格 bed + object 清单）。
- WAV 继续内嵌 `cyrO` 元数据块；元数据升级 version 2，新增 room 声学参数、listener head_tracking/binaural_profile/hrtf_preset、output ambisonics 字段、对象 divergence/occlusion/near_field/zone/channel_lock、export 选项。
- 「互通」页列出 14 个参考项目（OBR/OAR/ROAR/libspatialaudio/Resonance/SAF/SPARTA/IEM/SSR/libmysofa/libadm/truehdd/OpenJOC/Cavern）对应的本界面功能映射，并明确 TrueHD / E-AC-3 JOC 码流解码未集成（仅元数据导出）。

## 工程改动
- `CyrSpatialEngine.java`：新增 9.1.6、AmbiX 1–3 阶布局，3DoF 听者旋转、球谐编码、遮挡/近场/发散/区域/通道锁定、房间声学参数、HRTF/双耳配置、ADM/DAMF 生成器；修复顶部声道反射/混响映射。
- `CyrSpatial.java`：Panel 重构为固定场景 + 四页签；新增通用 SliderCtl、视角摇杆 ticker、能量图、自动旋转、听者箭头、AmbiX 虚拟解码点、扩展元数据与导出。
- 版本 4.0.46 / versionCode 123。
