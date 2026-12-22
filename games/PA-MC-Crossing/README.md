# 山河来信 · 双城初遇

**非官方 Minecraft 模组。未经 Mojang 或 Microsoft 批准，与两者均无关联。**

从前哨出发，沿路去穗渡、砧岭，或自己穿过山谷。哪怕你不接活，两城也会运货。看见居民、货位或核心时，试试右键。对着居民按 H 也能交谈，支持有限的中文输入。离开一阵再回来，看看货到了哪里。

[下载单人核心试玩包 · 0.1.0](https://github.com/AKAZIK-py/AkazikGame-Studio/releases/download/crossing-v0.1.0-fdbcf83cbcb1/Crossing-fdbcf83cbcb1-Prism.zip) · [交给 Agent 安装](HANDOFF.md) · [反馈](https://github.com/AKAZIK-py/AkazikGame-Studio/issues)

由 AKAZIK-py 发布。免费试玩，模组保留所有权利。仅含原创玩家模组与实例配置。未附开发环境里的 14 项可选扩展、第三方光影或存档，画面、帧率和部分操作体验可能不同。需要正版 Minecraft Java 版及联网下载。公开包处于预览阶段，完整的正版登录与进档流程待实测，macOS 和 Linux 尚未实机验证。

## 第一次安装

无需 PCL、预装 Minecraft 客户端、Java 或 Python。请用拥有正版 Java 版的 Microsoft 账号本人登录。可以把这个仓库地址交给 Agent，说「请安装双城初遇，装好先问我是否打开」。[从零安装](HANDOFF.md)包含三个平台的 Prism 来源、Java 自动管理和免 Python 安装方式。

## 用 Prism Launcher 导入

1. 从 [Prism 官网](https://prismlauncher.org/download/)获取启动器，在启动器内自行登录拥有游戏的 Microsoft 账号。优先让 Prism 自动检测和下载 Java，或为此实例选择 64 位 Java 21。
2. 核对下载的 ZIP。Windows 可用下方 PowerShell 命令。macOS 用 `shasum -a 256`，Linux 用 `sha256sum`，后接文件路径。校验不符就停止。保留压缩格式。
3. 在 Prism 添加实例，选择导入，选中 ZIP 并使用全新的实例目录。**不要合并进已有世界或复制旧存档**。若用过同一版本，直接选择原实例即可续玩。
4. 用同一方法核对 mods 里的 JAR 与下表相符。启动前在编辑实例中核对版本和下方两个 Java 参数。部分启动器导入时会清除自定义参数，若缺失，在该实例的 Java 设置中启用 JVM 参数覆盖并填入整行。只改此实例。
5. 准备好后双击实例。首次启动由 Prism 下载所需文件。完成游戏首次设置后等待自动进入前哨。若停在主菜单，退出并检查参数，手建普通世界不会激活试玩。按 Esc 保存退出，再关闭游戏。下次启动同一实例会读取其中的 `saves/Farroads`。

~~~powershell
Get-FileHash .\Crossing-fdbcf83cbcb1-Prism.zip -Algorithm SHA256
~~~

~~~text
-Dfarroads.launch=true -Dfarroads.build=fdbcf83cbcb1
~~~

| 文件 | SHA-256 |
| --- | --- |
| Crossing-fdbcf83cbcb1-Prism.zip | f8293432a4c943ef78f9391440286568d4e5e6aca16bb8ee6bdd18a2ad6bf830 |
| farroads-0.1-fdbcf83cbcb1.jar | 1ca416cfaa790fa0ccd34fd92cb38a20f871ac70ec998af9eb23f99c86fac5dd |

## 运行环境

以下组件由启动器按平台获取，均未随包分发。核验来源时可对照以下上游记录。

- Minecraft Java 1.21.1，遵守 [Minecraft EULA](https://www.minecraft.net/eula)。[Mojang 版本清单](https://piston-meta.mojang.com/v1/packages/467f556e32880aa59b8eb2d209e83d96202cf94a/1.21.1.json)中客户端 SHA-1 为 30c73b1c5da787909b2f73340419fdf13b9def88。
- [NeoForge 21.1.219](https://meta.prismlauncher.org/v1/net.neoforged/21.1.219.json)，[LGPL 2.1](https://maven.neoforged.net/releases/net/neoforged/neoforge/21.1.219/neoforge-21.1.219.pom)。[上游安装器 SHA-256](https://maven.neoforged.net/releases/net/neoforged/neoforge/21.1.219/neoforge-21.1.219-installer.jar.sha256) 为 140df0fa17fd438848051ecfa3d091081515ad12bfe34fa126405037ba01de44。
- [Java 21 设置](https://prismlauncher.org/wiki/getting-started/installing-java/)，具体发行版、校验值及许可随系统和运行时供应商而定。
