# 在手机上用 Save Garage，我做了一个开源的 Windows 网关

我平时用 Mac 和手机，Windows 电脑放在一边接着电源。每次想看存档，还要走到那台电脑前操作。于是我做了 **Arcae**，让 Windows 负责运行编辑器，手机、平板和 Mac 用浏览器打开就行。

![Arcae 中文配对页](https://raw.githubusercontent.com/yuanweize/arcae/arcae/docs/desktop-zh-CN.png)

**在家用手机，安装时选 2。出门也想用，先给两台设备装上 Tailscale，再选 5。** Windows 登录后可以让网关在后台待命，第一次配对并访问时才启动编辑器。配对码自己设，也可以让它生成随机口令。安装和配对支持简繁中文。

### 怎么用

在 Windows 10 或 11 的 x64 电脑上，先备份存档并退出正在运行的 Save Garage。看过[安装脚本](https://github.com/yuanweize/arcae/blob/arcae/install.ps1)后，在普通 PowerShell 里运行下面这一行。它会下载并执行安装器。

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language zh-CN
```

选好网卡和口令，把窗口里显示的网址输入手机浏览器即可。电脑要保持开机、登录和联网。配对只负责连接编辑器，Xbox 账号还是在自己的 Windows 上登录。

![手机端](https://raw.githubusercontent.com/yuanweize/arcae/arcae/docs/mobile-zh-CN.png)

### 先说清楚几个限制

- 这是单用户工具。配对成功的人可能操作你的存档，口令和链接请自己保管。
- 局域网 HTTP 没有加密。外出建议使用受限的 Tailscale 网络，不要把 HTTP 端口直接转发到公网。
- 当前 Windows 程序没有代码签名。发布页有校验值，可以下载源码自己编译。官方编辑器内部的语言和功能由上游提供。

[GitHub 源码](https://github.com/yuanweize/arcae) · [完整中文教程](https://github.com/yuanweize/arcae/blob/arcae/README.zh-CN.md) · [版本下载](https://github.com/yuanweize/arcae/releases/latest)

如果你碰到了问题，欢迎在 Issues 里留一下设备、Windows 版本、浏览器和复现步骤。不要上传个人存档、配对码、账号信息或配置文件。

Arcae 是非官方修改版，感谢原作者的工作。

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [支持原作者](https://savegarage.dev/support)
