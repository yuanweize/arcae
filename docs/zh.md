# Arcae 中文指南

在 Windows 10 或 11 的 x64 电脑上关闭已运行的 Save Garage，再打开普通 PowerShell。请先阅读 [安装脚本](../install.ps1)。

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1)))
```

1. 输入 1 仅本机，2 家庭局域网，3 Tailscale，4 公网 HTTPS，5 局域网加 Tailscale。出门使用建议选 3 或 5，并在 Tailscale 中限制设备访问。
2. 确认实际网卡地址。选择自己设置固定配对码，或生成随机口令并妥善保管。局域网 HTTP 未加密。公网模式必须有域名、证书、私钥和至少 16 位口令，建议使用随机生成的口令。
3. 选择登录 Windows 后是否自动启动。防火墙选项会单独申请管理员权限。手机打开安装程序显示的地址，首次配对后启动编辑器。
4. 登录页支持中文、英文和捷克语。配对不等于登录 Xbox。云存档操作前请关闭游戏并备份。

安装目录为 `%LOCALAPPDATA%\Arcae`，双击 Start Arcae.lnk 可手动启动。修改设置时先退出编辑器，再运行安装命令。更改网络范围后请清理旧防火墙规则。请勿公开 config.json。详情见[运维文档](operations.md)。
