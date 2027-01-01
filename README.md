<p align="center"><img src="web/arcae.svg" width="82" alt="Arcae"></p>
<h1 align="center">Arcae</h1>
<p align="center"><strong>A Windows gateway for Save Garage</strong><br>Pair a phone or laptop. Start the editor on demand. Keep saves on your PC.</p>
<p align="center"><a href="https://github.com/yuanweize/arcae/releases/latest"><img alt="Release" src="https://img.shields.io/github/v/release/yuanweize/arcae?style=flat-square&color=ff956f"></a> <a href="https://github.com/yuanweize/arcae/actions/workflows/test.yml"><img alt="Windows tests" src="https://github.com/yuanweize/arcae/actions/workflows/test.yml/badge.svg?branch=arcae"></a> <a href="https://github.com/yuanweize/arcae/actions/workflows/upstream.yml"><img alt="Upstream sync" src="https://github.com/yuanweize/arcae/actions/workflows/upstream.yml/badge.svg"></a></p>
<p align="center"><a href="#install">Install</a> · <a href="#networking">Networking</a> · <a href="docs/zh.md">简体中文</a> · <a href="docs/cs.md">Česky</a> · <a href="https://github.com/yuanweize/arcae/issues">Issues</a></p>

![Arcae desktop pairing screen](docs/desktop.png)

## Install

Open a regular Windows PowerShell console on Windows 10 or 11 x64. Close other Save Garage instances first. Run this command only after reviewing [the installer](install.ps1). It downloads and executes code from this repository.

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1)))
```

Choose the interface, enter a fixed PIN or passphrase, or generate a secret and save it now. Choose whether Arcae starts when you sign in. Setup starts the gateway immediately. Open the printed address from the selected network. The first authenticated page starts the official Windows editor. Keep the PC awake. The official editor may close after about ten idle minutes.

<table><tr><td width="70%"><img alt="Setup wizard, actual terminal output typeset for readability" src="docs/terminal.png"></td><td><img alt="Mobile Chinese pairing screen" src="docs/mobile.png"></td></tr></table>

## Networking

| Choice | Where to connect | Scope |
|---|---|---|
| 1 · This PC | http://127.0.0.1:8787 | Default, loopback only |
| 2 · Home LAN | http://LAN-IP:8787 | Selected private IPv4 interface and its subnet |
| 3 · Tailscale | http://TAILSCALE-IP:8787 | Selected tailnet IP. Restrict peers with tailnet grants |
| 4 · Public HTTPS | https://your-domain:8443 | All IPv4 interfaces. Requires matching PEM certificate, key, explicit confirmation and a 16+ character secret |
| 5 · Both private networks | Both addresses above | LAN and Tailscale listeners |

Prefer Tailscale for travel. The gateway does not install Tailscale, configure DNS, renew certificates or forward router ports. LAN HTTP is unencrypted. Use a randomly generated secret even on shared private networks. An optional UAC prompt adds firewall rules for the executable and selected scope. Public mode grants full editor access to anyone with the secret. Use only on a dedicated, patched PC with external access controls. Never share a Windows or Xbox session with strangers.

## Operations

- Run `%LOCALAPPDATA%\Arcae\Start Arcae.lnk` for manual startup. Rerun setup to change access, pairing or sign-in preferences. Quit the active editor first. The gateway listens independently of the editor. Start the gateway only once.
- Check `%LOCALAPPDATA%\Arcae\gateway.log` if a port is busy. The engine requires loopback TCP 7283. A separate stock instance may prevent startup. Check the selected IP after DHCP changes.
- Failed pairing is throttled per listener. Sessions expire after 12 hours or a gateway restart. The fixed secret is stored as a salted PBKDF2 hash. Protect the entire configuration file because it contains a local engine token.
- Back up your saves before editing. The editor uses your Windows user profile. This is a single-user utility. Browser pairing does not sign you in to Xbox. Keep the game closed while using cloud saves. Some upstream features require a browser on the PC.
- [Maintenance, build, verification and removal](docs/operations.md) · [Security](SECURITY.md)

## Upstream

Arcae is an unofficial modified version distributed as a separate launcher. The installer fetches the unmodified official Windows archive directly. NotHGM does not make, check or support Arcae.

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Support upstream](https://savegarage.dev/support)

The `main` branch tracks the upstream source every six hours through GitHub Actions. The separate `arcae` branch owns the gateway. New installs resolve the latest official stable archive and verify its GitHub SHA-256 digest. Existing editors retain the upstream updater. Gateway upgrades are explicit. See [LICENSE](LICENSE) and [NOTICE](NOTICE) for GPL v3, additional terms, trademark and artwork exclusions.
