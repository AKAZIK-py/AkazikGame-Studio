# 双城初遇 · 自动安装交接

**非官方 Minecraft 模组。未经 Mojang 或 Microsoft 批准，与两者均无关联。**

此版固定为 `crossing-v0.1.0-fdbcf83cbcb1`。[下载试玩包](https://github.com/AKAZIK-py/AkazikGame-Studio/releases/download/crossing-v0.1.0-fdbcf83cbcb1/Crossing-fdbcf83cbcb1-Prism.zip) · [安装器源码](https://raw.githubusercontent.com/AKAZIK-py/AkazikGame-Studio/crossing-v0.1.0-fdbcf83cbcb1/games/PA-MC-Crossing/install.py)。从本地仓库执行前先核对安装器 SHA-256，使用固定版本的文件，期望值为 `846834f19cb42f5a8a6a50126b24c13a08749e20f0860923ead73edb8686969e`（按 LF 计算）。ZIP SHA-256 为 `f8293432a4c943ef78f9391440286568d4e5e6aca16bb8ee6bdd18a2ad6bf830`。校验不符立即停止。

玩家要求安装时，按下列顺序操作。只安装核心试玩实例。不要启动游戏做冒烟测试。账号登录、正版验证与条款接受均由玩家本人完成，禁止读取账号文件、索取令牌、复制登录状态或绕过验证。

1. 检测操作系统、架构、系统注册的应用、PATH 和 Prism Launcher 的实际配置位置。确认可用的正版认证启动器、64 位 Java 21 或 Prism 自动管理 Java 的能力、联网及实例根目录写权限。核实 Prism 的实例文件夹设置，可参考[数据目录](https://prismlauncher.org/wiki/getting-started/data-location/)。便携版、多安装、自定义路径以实际配置为准。仅有官方启动器时不要向默认 .minecraft 写入。缺少 Prism 或运行时则按[玩家说明](README.md)从官方来源准备，在安装授权范围外的系统改动前征询玩家。无法确定目标时先报告缺口。
2. 在本目录使用 Python 3.9+ 标准库执行以下命令，把占位符换成确认过的 Prism 实例根目录。Windows 可用 py -3，其他系统用 python3。脚本从固定公开 Release 获取 ZIP，核验 ZIP 和 JAR 的 SHA-256，并在全新目录写入和回读三个文件。已有下载可追加 --archive "ZIP绝对路径"。无 Python 时使用 README 的导入步骤并核对两项哈希。

   ~~~shell
   python install.py --instances "<Prism 实例根目录>"
   ~~~

   如果 Python 无法验证 HTTPS 证书，改用系统自带且能验证证书的浏览器或 curl.exe 从 README 的固定链接下载到新临时文件。核验 ZIP 后执行同一命令并附加 `--archive "下载路径"`。不得关闭证书校验。

3. 确认 Crossing-fdbcf83cbcb1 下 mmc-pack.json 指定 Minecraft 1.21.1 和 NeoForge 21.1.219，instance.cfg 启用 OverrideJavaArgs，JvmArgs 与 README 整行相符，.minecraft/mods 只有表中玩家 JAR，新实例无存档。校验失败即停，保留现场。目录已存在时只读核对版本、参数及 JAR，匹配则报告已安装并保留进度，不匹配则报告冲突。禁止合并、删除、移动已有实例及 saves/Farroads。
4. 向玩家报告安装路径、版本、校验结果、Java 状态和首次联网下载事项。明确实例已就绪和实际进档的区别。仅在安装核验通过后问「安装好了，要现在打开游戏吗？」等待明确同意，未同意则到此结束。
5. 同意后只用 Prism 启动该实例。若 Prism 未刷新，待玩家退出其他游戏后再重新打开启动器。需要登录时交还玩家操作。仅在看到前哨或成功续档后报告进档成功。故障时记录失败阶段和脱敏错误摘要，不上传原始日志、账号或存档。
