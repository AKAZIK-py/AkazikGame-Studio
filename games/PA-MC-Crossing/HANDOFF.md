# 双城初遇 · 从空白电脑到安装完成

**玩家只需拥有正版 Minecraft Java 版并亲自登录 Microsoft 账号。** 无需 PCL、预装 Minecraft 客户端、预装 Java 或 Python。需要联网和 Prism Launcher。首次获准启动后，Prism 会准备游戏与加载器。非官方模组，未经 Mojang 或 Microsoft 批准，与两者均无关联。

给 Agent 的任务是安装一个独立实例。禁止代登录、读取账号文件、接受条款、操作现有存档或自动启动游戏。没有安装软件或变更系统设置的授权时，先说明要装什么、来源及影响，获得同意后再做。只有询问能否运行时，先回答，不执行安装。

## 1　找到或准备 Prism

检查操作系统和架构，先查已注册的应用、PATH、便携版及已有 Prism。已有可用版本就复用。仅有 PCL 或官方启动器时，保留原配置，不往默认 `.minecraft` 添加文件。缺 Prism 时按所在平台选一条稳定渠道，先核对包名和来源。不要添加未知软件源或为了这款试玩安装包管理器。

| 平台 | 安装前核对 | 获准后安装 |
| --- | --- | --- |
| [Windows](https://prismlauncher.org/download/windows/) | `winget show --id PrismLauncher.PrismLauncher -e --source winget` | `winget install --id PrismLauncher.PrismLauncher -e --source winget`。没有 WinGet 就从官网选对应架构的 Installer 或 Portable。 |
| [macOS 13+](https://prismlauncher.org/download/macos/) | 已有 Homebrew 时用 `brew info --cask prismlauncher` | `brew install --cask prismlauncher`，或下载官方 Universal ZIP，解压后将应用放到 Applications。 |
| [Linux](https://prismlauncher.org/download/linux/) | 已配置可信 Flathub 时用 `flatpak remote-info flathub org.prismlauncher.PrismLauncher` | `flatpak install flathub org.prismlauncher.PrismLauncher`。没有该来源时可在官网选 x86_64 或 ARM64 的 AppImage，核对后仅为该文件增加执行权限。 |

让玩家本人打开 Prism 完成首次设置，在账号管理中自行添加 Microsoft 账号并完成正版验证。已有登录不需重复。若等玩家操作，明确说还缺哪一步。不要索取密码、验证码或令牌。

优先使用 [Prism 9+ 的 Java 管理](https://prismlauncher.org/wiki/getting-started/installing-java/)。检查设置 → Java 中的版本自动检测与 Mojang Java 自动下载。切勿擅改影响其他实例的全局选项。发行包没有下载功能时，优先为本实例选已安装的 64 位 Java 21，否则经同意从 [Adoptium](https://adoptium.net/temurin/releases/?version=21) 选对应架构的 Temurin 21，核验官方校验值，只给本实例指定运行时。

## 2　只用一种方式装试玩

从 Prism 的实例文件夹设置确认实际目录和写权限，参考[各平台数据位置](https://prismlauncher.org/wiki/getting-started/data-location/)。不要猜路径或创建第二个 Prism 配置。找不到实例根时走界面导入。同名实例已存在时仅核对，匹配就保留并报告已安装，不匹配就停止。绝不合并或替换。

[固定试玩 ZIP](https://github.com/AKAZIK-py/AkazikGame-Studio/releases/download/crossing-v0.1.0-fdbcf83cbcb1/Crossing-fdbcf83cbcb1-Prism.zip) · [玩家说明](README.md)。所有路径使用同一包。下载脚本先保存、查验，再执行。使用下方链接的原始文件以避免 Git 改写换行。任何校验失败立即停止，不跳过证书验证。

| 文件 | SHA-256 |
| --- | --- |
| [install.ps1](https://raw.githubusercontent.com/AKAZIK-py/AkazikGame-Studio/ad3e4e9e58e3105be8fa17fd91ca4cc127920044/games/PA-MC-Crossing/install.ps1) | `cfcb1fd83531f5d2dd674eb796a96b20c1398f73488ef1dfaac5ba55e8dd5c89` |
| [install.py](https://raw.githubusercontent.com/AKAZIK-py/AkazikGame-Studio/crossing-v0.1.0-fdbcf83cbcb1/games/PA-MC-Crossing/install.py) | `846834f19cb42f5a8a6a50126b24c13a08749e20f0860923ead73edb8686969e` |
| Crossing-fdbcf83cbcb1-Prism.zip | `f8293432a4c943ef78f9391440286568d4e5e6aca16bb8ee6bdd18a2ad6bf830` |
| farroads-0.1-fdbcf83cbcb1.jar | `1ca416cfaa790fa0ccd34fd92cb38a20f871ac70ec998af9eb23f99c86fac5dd` |

**Windows 无 Python**　在脚本目录执行以下 PowerShell 命令，把占位符替换为已确认的目录。无参数运行脚本仅显示指引。系统禁止脚本时走界面导入，不绕过执行策略。

~~~powershell
if ((Get-FileHash -LiteralPath .\install.ps1 -Algorithm SHA256).Hash -ne 'cfcb1fd83531f5d2dd674eb796a96b20c1398f73488ef1dfaac5ba55e8dd5c89') { throw 'Unexpected install.ps1' } else { .\install.ps1 -Instances '<Prism 实例根目录>' }
~~~

**已有 Python 3.9+**　核对脚本后运行 `python3 install.py --instances "<Prism 实例根目录>"`，Windows 可用 `py -3`。两种脚本都会下载、核对 ZIP 与 JAR 并回读文件。已有 ZIP 可分别追加 `-Archive "ZIP路径"` 或 `--archive "ZIP路径"`。

**三个平台都可免脚本**　下载表中的固定 ZIP。Windows 用 `Get-FileHash -Algorithm SHA256 -LiteralPath "文件路径"`，macOS 用 `shasum -a 256 "文件路径"`，Linux 用 `sha256sum "文件路径"`。先核 ZIP，再在 Prism 选添加实例 → [导入](https://prismlauncher.org/wiki/help-pages/zip-import/) → 本地 ZIP，建立新实例。导入后用同一命令核对实际模组 JAR。

## 3　核验成功再问玩家

在新实例检查 Minecraft 1.21.1、NeoForge 21.1.219、mods 中唯一的玩家 JAR 和空白存档。脚本创建的目录名为 `Crossing-fdbcf83cbcb1`。检查 `mmc-pack.json` 与 `instance.cfg`，确保启用 `OverrideJavaArgs`，`JvmArgs` 为下列整行。界面导入若清掉参数，只在本次新建实例的 Java 设置中恢复并回读。

~~~text
-Dfarroads.launch=true -Dfarroads.build=fdbcf83cbcb1
~~~

报告实例路径、校验、Java 状态和首次联网下载事项。只有实例核验通过、玩家登录就绪且 Java 21 可用或能自动获取时才问 **「安装好了，要现在打开游戏吗？」** 等到明确同意后才用 Prism 启动这一个实例。看到前哨或成功续档后才能报告进档成功。故障时只给脱敏摘要。

Windows 已在隔离目录验证脚本安装。真实启动器安装、正版登录、实际进档及 macOS、Linux 实机均未验证。
