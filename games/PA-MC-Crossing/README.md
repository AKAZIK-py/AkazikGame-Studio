# 山河来信 · 方舟（V2-Full 完整试玩）

**非官方 Minecraft 模组。未经 Mojang 或 Microsoft 批准，与两者均无关联。**

在自然主世界的地底重生舱醒来，沿 6 级背光台阶踏上地表，用科幻测绘终端与开罗尔光幕围合首座避难所；背上三态实体背架，在木屋结识小星星，向荒野探索穗渡、砧岭、白塔三座程序化聚落。本版在 V0/V1/V2 全链路基础上进一步集成了 **V2-Full 深度因果体系（F-1 至 F-5）**：

- **F-1 无人值守演化与 T0↔T1 同 ID 水合**：滑坡/伏击直接牵动商队断供涨价（最高 1.8×）、城镇有成本绕行与缺料停工、动态前沿营地兴建与苔石荒废，离场与归来同 ID 递增版本水合零双算。
- **F-2 深度 NPC 心智与三科暗单**：潜行空手偷取私桶无目击静默 → 次晨查桶触发 `ExpectationMismatch` 预期落差与主观误判 → 物证纠偏；PA 五原语持久化具名演员；三镇工务/风控/外勤零和预算互斥暗单；20/80 平民危机幸存晋升并继承私人宅地。
- **F-3 多车编组铁路与延迟行情**：手持原版铁链连挂 3–16 节矿车（载人头车玩家开 / 纯货列自动沿轨巡航与跨区块同 ID 折叠）、车站自动装卸守恒、滑坡遇受保护铁轨仅覆可清理泥土淤积、遵循 `ORAL-11` 的延迟城际行情卡（仅经到访/信使/公告更新）。
- **F-4 隐藏双轴阵营与独立聚落司法**：隐藏 D&D 双轴永不弹窗、内化为各科与商贩经营态度；穗渡/砧岭/白塔司法独立（本城通缉停市而他城照常贸易，支持罚金/保释/核销修路回执抵劳役），极端混沌邪恶下方舟仍保持合作。
- **F-5 多人并发与零依赖语音桥**：双 UUID 末件争抢与施工原子守恒、3 秒多人休整共识、本地过场镜头隔离、零核心依赖的外部近距语音插件反射桥。

[下载单人/联机完整试玩包 · 0.3.0 (V2-Full)](https://github.com/AKAZIK-py/AkazikGame-Studio/releases/download/crossing-v0.3.0-cb71cb477428/Crossing-cb71cb477428-Prism.zip) · [交给 Agent 安装](HANDOFF.md) · [反馈](https://github.com/AKAZIK-py/AkazikGame-Studio/issues)

由 AKAZIK-py 发布。免费试玩，模组保留所有权利。仅含原创玩家模组与 Prism 实例配置，不含 Minecraft 游戏本体、存档、API 密钥，以及开发环境中的 21 项可选手感/光影扩展（含可选远视距 `Distant Horizons 2.4.5-b`、`Sodium 0.6.13`、`Iris 1.8.12`、`Photon 1.4`、`Spatial GUI` 等；因第三方许可未随包分发，裸装画质与 3D 越肩视角会与开发录屏存在差异）。自由交涉默认自带完整离线中文商谈，如需接入外部 LLM 需由玩家自行在仓库外配置本地密钥。需要正版 Minecraft Java 版及联网下载。已在 Windows NeoForge 21.1.268 完成 Gate 4 独立冷审（122/122 Java + 62/62 Python + 906/906 Release 字节一致 + 5/5 串行实机含正式包冷启 0 报错）及隔离目录脚本安装验证；真实 Prism 正版登录流程及 macOS / Linux 尚待实机验证。

## 第一次安装

无需 PCL、预装 Minecraft 客户端、Java 或 Python。请用拥有正版 Java 版的 Microsoft 账号本人登录。可以把这个仓库地址交给 Agent，说「请安装山河来信，装好先问我是否打开」。[从零安装](HANDOFF.md)包含三个平台的 Prism 来源、Java 自动管理和免 Python 安装方式。

## 用 Prism Launcher 导入

1. 从 [Prism 官网](https://prismlauncher.org/download/)获取启动器，在启动器内自行登录拥有游戏的 Microsoft 账号。优先让 Prism 自动检测和下载 Java，或为此实例选择 64 位 Java 21。
2. 核对下载的 ZIP。Windows 可用下方 PowerShell 命令。macOS 用 `shasum -a 256`，Linux 用 `sha256sum`，后接文件路径。校验不符就停止。保留压缩格式。
3. 在 Prism 添加实例，选择导入，选中 ZIP 并使用全新的实例目录。**不要合并进已有世界或复制旧存档**。若用过同一版本，直接选择原实例即可续玩。
4. 用同一方法核对 mods 里的 JAR 与下表相符。启动前在编辑实例中核对版本（Minecraft 1.21.1 + NeoForge 21.1.268）和下方三个 Java 参数。部分启动器导入时会清除自定义参数，若缺失，在该实例的 Java 设置中启用 JVM 参数覆盖并填入整行。只改此实例。
5. 准备好后双击实例。首次启动由 Prism 下载所需文件。完成游戏首次设置后等待自动创建并进入自然主世界 `saves/Farroads-V0`（载入首块后自动建好重生舱与首区避难所）。若停在主菜单，退出并检查参数，手建普通世界不会激活试玩。按 Esc 保存退出，再关闭游戏。下次启动同一实例会续玩其中的 `saves/Farroads-V0`。

~~~powershell
Get-FileHash .\Crossing-cb71cb477428-Prism.zip -Algorithm SHA256
~~~

~~~text
-Dfarroads.launch=true -Dfarroads.v0=true -Dfarroads.build=cb71cb477428
~~~

| 文件 | SHA-256 |
| --- | --- |
| Crossing-cb71cb477428-Prism.zip | ffcb4fe7571360e8b3e4c0ec3cd47a7d415016f370e2beec8b0ad3227ffad0df |
| farroads-0.1-cb71cb477428.jar | 66db53959ac68c59c19a1805b80521995b562879b3f00365c7500d8c25853774 |

## 常用按键与交互提示

- `J` 打开方舟终端（行记 / 通讯 / 打印与商城 / 地图与雷达含延迟城际行情 / 残缺回忆，右下角可切开发者调参面板 `F8`）
- `H` 对着附近居民或小星星自由中文交涉；`/pamc social` 打开三科私单、司法罚金/保释/劳役柜台
- `E` 打开实体背架物品栏；`B` 卸放/背回背架；`Shift + B` 折叠空背架至储物快捷栏
- 潜行 + 空主手右击私桶：夜间潜行窃货（无目击静默，次晨柜主查桶触发预期落差）
- 手持原版铁链顺序右击矿车（复点车尾确认 / 潜行解挂）：连挂 3–16 节多车编组列车；潜行持漏斗右击自有轨旁桶切换装/卸货站
- `M` / `R` 测绘地图与斜视雷达；`Z / X / C / U` 骑砍小队跟随/坚守/突击/集结

## 运行环境

以下组件由启动器按平台获取，均未随包分发。核验来源时可对照以下上游记录。

- Minecraft Java 1.21.1，遵守 [Minecraft EULA](https://www.minecraft.net/eula)。[Mojang 版本清单](https://piston-meta.mojang.com/v1/packages/467f556e32880aa59b8eb2d209e83d96202cf94a/1.21.1.json)中客户端 SHA-1 为 30c73b1c5da787909b2f73340419fdf13b9def88。
- [NeoForge 21.1.268](https://meta.prismlauncher.org/v1/net.neoforged/21.1.268.json)，[LGPL 2.1](https://maven.neoforged.net/releases/net/neoforged/neoforge/21.1.268/neoforge-21.1.268.pom)。[上游安装器 SHA-256](https://maven.neoforged.net/releases/net/neoforged/neoforge/21.1.268/neoforge-21.1.268-installer.jar.sha256) 为 6e9da1f350ab34b303ebdec2d446389bd176632d84b61f7ba52eb5a80086c8ff。
- [Java 21 设置](https://prismlauncher.org/wiki/getting-started/installing-java/)，具体发行版、校验值及许可随系统和运行时供应商而定。
