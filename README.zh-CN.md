<p align="center"><img src="web/arcae.svg" width="82" alt="Arcae"></p>

# Arcae 中文使用指南

**让家里的 Windows 电脑运行 Save Garage，用手机、平板或 Mac 浏览器管理存档。** 电脑端安装一次，其他设备只需要浏览器。在家可以直接连局域网，出门建议走 Tailscale。

[English](README.md) · [繁體中文](README.zh-TW.md) · [全部语言](LANGUAGES.md) · [下载与校验](https://github.com/yuanweize/arcae/releases/latest) · [反馈问题](https://github.com/yuanweize/arcae/issues)

<table><tr><td width="33%"><img src="docs/mobile-zh-CN.png" alt="mobile"></td><td width="33%"><img src="docs/showcase/console-zh-CN.png" alt="console"></td><td width="33%"><img src="docs/showcase/xbox-zh-CN.png" alt="xbox"></td></tr></table>

手机浏览器配对 → 选择主机 → 进入 Xbox 云存档页面。后两张是演示数据下的编辑器实拍，未连接个人账号。 [Screenshots](docs/showcase/README.md)

[实拍与宣传素材 · 中文 / Čeština](press/README.md)

<details><summary>上游演示 · 改车漆、轮毂和外观 · Save Garage / NotHGM · GIF</summary>

[![上游演示 · 改车漆、轮毂和外观](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 我该选哪一种？

| 你的使用场景 | 安装时输入 | 之后打开什么 |
|---|---:|---|
| 只在 Windows 本机试用 | 1 | http://127.0.0.1:8787 |
| 手机和电脑都在家里 | 2 | 安装完成时显示的局域网地址 |
| 手机用流量，或在外地访问 | 3 | Windows 的 Tailscale 地址，带 8787 端口 |
| 已经有域名、证书、独立设备和访问控制 | 4 | https://你的域名:8443 |
| 在家用 Wi-Fi，外出走 Tailscale | 5 | 保存两个书签，按网络切换 |

**第一次用，想直接在手机上打开，选 2。** 默认的 1 只允许电脑自己访问。手机上的 127.0.0.1 指向手机自身。

## 安装前准备

- 准备一台 Windows 10 或 11 的 x64 电脑，安装时需要能访问 GitHub。手机、Mac 和 Xbox 都不需要运行安装命令。
- 保存正在编辑的内容，退出原来的 Save Garage 和其他占用 7283 端口的程序。请勿在云同步或写回存档时强制结束进程。
- 首次使用前备份存档。Arcae 使用当前 Windows 用户的编辑器数据，配对成功的人可能修改同一份存档。只给可信的人使用。
- 无需另外安装 Go、Python 或 Node.js。选 3 或 5 时，先在电脑和手机上装好 Tailscale，并确认双方可以互访。
- Arcae 是社区项目。Windows 网关程序未签名，请先查看[安装脚本](install.ps1)和发布页的 SHA256SUMS.txt。遇到拦截请先核对来源和校验值，不要关闭安全软件。

## 第一步 · 在 Windows 上安装

从开始菜单打开 **Windows PowerShell**，建议使用 Windows Terminal。普通用户权限即可。复制下面整行，粘贴后按回车。它会从本仓库下载并执行安装器。

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language zh-CN
```

这条命令直接用简体中文。去掉末尾的 `-Language zh-CN` 会先显示语言菜单，可以输入序号、语言代码，或按回车接受系统语言。只想预览语言时，在命令末尾加 `-Preview`，不会安装程序。

安装器先下载并校验 Arcae，再从官方发布页取得 Windows 便携版。解压可能需要一会儿，请保持窗口打开。

![安装向导示例，使用真实终端输出排版](docs/terminal-zh-CN.png)

如果 GitHub 暂时限流或服务异常，安装器会提示并下载已验证的官方 v1.70.0。校验不通过仍会停止。安装完成后可在编辑器内检查更新。

## 第二步 · 跟着向导设置

以**手机连接家里的 Windows 电脑**为例：

1. **访问方式** 输入 `2`。如果看到多张网卡，选正在连接家庭网络的 WLAN 或以太网。输入网卡前的序号即可。不要选虚拟机、Docker 或闲置网卡。
2. **固定口令** 输入 `y` 自动生成，立即保存到密码管理器。输入 `n` 自己设置，再输一次确认。输入时屏幕不回显，这是正常现象。内网允许 4–12 位数字或至少 16 个字符的口令，建议使用随机口令。口令不会每次启动都变化。
3. **登录后自动启动** 输入 `y`，以后登录 Windows 后网关会在后台待命。选 `n` 也会在本次安装后立即启动。下次登录要自己打开快捷方式。
4. **防火墙** 选 `y` 会请求管理员权限建立入站规则。只在确认程序路径、网络范围和端口无误时批准。选 `n` 则保留现有规则，其他设备可能暂时无法访问。
5. **记下地址** 假设电脑地址是 `192.168.1.23`，手机应打开 `http://192.168.1.23:8787/`。请换成你窗口里显示的真实地址。记得保留 http 和端口号。

## 第三步 · 打开手机浏览器

![Arcae](docs/desktop-zh-CN.png)

1. 手机连到同一家庭网络。在 Safari 或 Chrome 地址栏输入上一步的网址，右上角可以切换语言。
2. 输入你设置的配对码或口令，点「连接」。首次访问会启动 Windows 编辑器，通常要等几秒。看到主机选择界面就说明配对成功了。
3. 使用 Xbox 时，先在 Windows 的 Xbox 应用登录正确账号，在主机上退出游戏并等待云同步。再在浏览器中选择 Xbox Series X|S。**配对码不能替代微软账号登录。**
4. 下载后先核对游戏、存档时间和槽位，保留原始备份。修改完成后再确认是否写回。不要让两台设备同时编辑或上传同一个存档。
5. 可以把地址加入书签或添加到手机主屏幕。退出页面约十分钟且无运行任务时，官方编辑器可自动退出，网关仍待命。Windows 睡眠、关机或注销后无法随时访问。

## 外出、隐私与公网

家庭网络上的 HTTP 没有传输加密。不要在酒店、校园、访客网络或共享 Wi-Fi 上直接使用。外出时选择 3 或 5，手机打开 Tailscale，再访问 Windows 的 Tailscale 地址。在 Tailscale 中限制允许访问的设备。

模式 4 对所有 IPv4 网卡监听 8443。需要你自己管理 DNS、路由、受信任的证书链、私钥和续期。向导要求输入域名、证书和私钥的 PEM 文件路径，输入 HTTPS 明确确认，口令至少 16 个字符，最多 128 个 UTF-8 字节。仅建议有独立主机和额外访问控制的用户使用。不要把内网 HTTP 端口或 7283 直接映射到公网。

## 日常管理与故障排查

按 Win + R 输入 `%LOCALAPPDATA%\Arcae`，可以找到以下文件。

| 文件 | 用途 |
|---|---|
| `Start Arcae.lnk` | 手动启动，资源管理器可能隐藏扩展名。已经运行时不要重复打开 |
| `gateway.log` | 查看监听地址、端口占用、配对失败和启动错误 |
| `config.json` | 本地配置，含后台令牌。不要上传到 GitHub、群聊或工单 |
| `engine` | 官方编辑器程序。存档和备份另存于 `%LOCALAPPDATA%\SaveGarage` |

| 现象 | 建议按顺序检查 |
|---|---|
| 安装命令报错 | 确认使用 PowerShell、整行复制无换行、GitHub 可访问。校验不通过时停止使用该下载 |
| 手机打不开 | 检查电脑没有休眠，选的是 2 或 5，双方在同一子网。检查访客隔离、防火墙和电脑 IP 是否变化 |
| 本机能开，手机打不开 | 排除 127.0.0.1，检查浏览器是否强制把 http 改成 https，切换到正确的网络地址 |
| 提示配对码错误 | 确认输入的是 Arcae 口令。连续失败被限流后等待 15 分钟。忘记口令可退出编辑器后重新运行安装命令 |
| 登录后返回 403 | 从根地址重新进入，允许浏览器保存本站 Cookie。会话最长 12 小时，重启网关后要重新配对 |
| 返回 503 或一直连接中 | 检查 7283 是否被另一套编辑器占用，再看日志。不要同时运行独立版和网关版 |
| 看不到云存档 | 先检查 Windows Xbox 应用登录状态、云同步和选中的账号。部分操作仍需在电脑本机完成 |
| 重启后不能用 | 先登录 Windows，确认是否选择自动启动。检查 `shell:startup` 快捷方式和 Windows Script Host |

以下命令只读取状态。分享输出前请遮住私人地址、用户名和路径。

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 修改设置、更新与卸载

- **改密码、换网卡或切换启动方式** 先退出编辑器，再运行安装命令，重新选择全部设置。无需手动编辑配置。变更网络范围后清理不再使用的旧防火墙规则。
- **更新** 安装器会复用已安装的官方编辑器。编辑器用内置更新功能，Arcae 网关需重新运行安装器。仓库的 main 分支每六小时尝试同步上游源码，不会自动替换你的程序。
- **回退** 保存好本地配置备份，停止网关，使用之前已核验的发布版与对应配置。配置备份同样包含敏感内容。
- **卸载** 先退出编辑器，再在任务管理器中结束 Arcae。删除 `shell:startup` 中的 Arcae 快捷方式、Arcae 防火墙入站规则和安装目录。**不要删除 SaveGarage 数据目录**，其中可能有你唯一的存档备份。
- **反馈** 请附上 Windows 版本、Arcae 和编辑器版本、访问模式、浏览器、错误码和复现步骤。不要提交存档、Cookie、配置文件、私钥或口令。

## 项目说明

本项目为非官方修改版，由独立网关启动未改动的官方编辑器。上游作者不负责本项目的审核和技术支持。界面语言设置仅适用于 Arcae，编辑器内部语言由上游提供。

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [支持原作者](https://savegarage.dev/support)

[许可证](LICENSE) · [附加条款与素材说明](NOTICE) · [构建与运维](docs/operations.md) · [安全说明](SECURITY.md)
