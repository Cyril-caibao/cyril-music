# CyrilMusic 4.0.69 — 歌词触发特效

## 功能
- 播放页新增**歌词触发特效**：自动读取当前歌曲的同步歌词（同目录同名 `.lrc` 优先；没有则读取歌曲内嵌歌词，与 App 歌词页来源一致），按 `PlaybackManager` 每 50ms 发布的播放进度定位当前句。
- 当前歌词句命中触发词时，在播放页显示对应全屏透明粒子特效；**只在那一句歌词的时间区间内显示**，换到下一句 / 间奏 / 暂停 / 切歌立即清空，不在其他歌词句残留。
- 不申请权限、不录音、不修改播放器；特效层不拦截触摸，位于频谱之后、底部导航栏之前，5 个播放页 Tab 都可见。
- 设置 → 界面 新增「歌词触发特效」入口：弹窗内可一键开启/关闭（默认开启，立即生效并持久化），并列出完整触发词表。

## 触发词与特效（16 类，按优先级匹配）
| 特效 | 触发词示例 |
| --- | --- |
| 烟花 | firework / fireworks / 烟花 / 烟火 / 花火 / 爆竹 |
| 星光 | star / stars / starry / starlight / sparkle / 星 / 星星 / 星光 / 星辰 / 星空 / 闪耀 / 璀璨 |
| 雷电 | thunder / lightning / storm / 雷 / 雷电 / 闪电 / 风暴 |
| 雨滴 | rain / raining / rainy / 雨 / 下雨 / 雨滴 / 雨夜 |
| 雪花 | snow / snowflake / 雪 / 雪花 / 下雪 / 飞雪 |
| 爱心 | love / heart / 爱 / 心动 / 心跳 / 思念 |
| 火焰 | fire / flame / burning / 火 / 火焰 / 燃烧 / 火花 |
| 花瓣 | flower / petal / rose / 花 / 花朵 / 花瓣 / 玫瑰 / 樱花 |
| 海浪气泡 | ocean / sea / wave / tide / 海 / 大海 / 海浪 / 浪花 |
| 月光 | moon / moonlight / 月 / 月亮 / 月光 / 明月 |
| 光芒 | light / shine / glow / sunshine / 光 / 阳光 / 曙光 / 黎明 |
| 夜空 | night / tonight / midnight / 夜 / 夜晚 / 今夜 / 夜空 |
| 风 | wind / breeze / 风 / 微风 / 清风 |
| 梦幻 | dream / magic / fantasy / 梦 / 梦想 / 梦幻 / 魔法 |
| 彩纸庆贺 | happy / celebrate / party / birthday / 快乐 / 庆祝 / 生日 |
| 落叶 | autumn / leaf / leaves / 秋 / 秋天 / 落叶 / 枫叶 |

- 英文按独立单词匹配（`start` 不会误触发 `star`，`rainbow` 不会误触发 `rain`）；中文按子串匹配。
- 一句歌词同时命中多类时按表内优先级取一类（例如「烟花」优先于「火 / 花」）。
- 只有带时间轴的 LRC 生效；无时间轴歌词不会乱触发。支持多时间戳行、`[mm:ss.xx]` / `[mm:ss:xx]`、增强 LRC `<mm:ss.xx>` 行内标签、空歌词行作为间奏边界、GBK/UTF-8/UTF-16 .lrc；内嵌歌词覆盖 CYL/CYR 以及 FLAC/MP3 等 jaudiotagger 可读标签。

## 版本
- versionCode 146 / versionName `3.63-ai-4.0.69`。
- 基于 4.0.68（频谱透明度、动态同步延迟、全页面竖向频谱等）继续增量修改。