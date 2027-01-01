<p align="center"><img src="web/arcae.svg" width="82" alt="Arcae"></p>
<h1 align="center">Arcae</h1>
<p align="center"><strong>A Windows gateway for Save Garage</strong><br>Pair a phone or laptop. Start the editor on demand. Keep saves on your PC.</p>
<p align="center"><a href="https://github.com/yuanweize/arcae/releases/latest"><img alt="Release" src="https://img.shields.io/github/v/release/yuanweize/arcae?style=flat-square&color=ff956f"></a> <a href="https://github.com/yuanweize/arcae/actions/workflows/test.yml"><img alt="Windows tests" src="https://github.com/yuanweize/arcae/actions/workflows/test.yml/badge.svg?branch=arcae"></a> <a href="https://github.com/yuanweize/arcae/actions/workflows/upstream.yml"><img alt="Upstream sync" src="https://github.com/yuanweize/arcae/actions/workflows/upstream.yml/badge.svg"></a></p>
<p align="center"><a href="#install">Install</a> · <a href="#networking">Networking</a> · <a href="README.zh-CN.md"><b>简体中文完整教程</b></a> · <a href="README.zh-TW.md">繁體中文</a> · <a href="README.cs.md">Česky</a> · <a href="LANGUAGES.md"><b>All 30 languages</b></a> · <a href="https://github.com/yuanweize/arcae/issues">Issues</a></p>

**[中文使用指南](README.zh-CN.md)** · [Deutsch](README.de.md) · [Français](README.fr.md) · [Español](README.es.md) · [Italiano](README.it.md) · [Português](README.pt.md) · [Polski](README.pl.md) · [Українська](README.uk.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [More](LANGUAGES.md)

**Trying this for the first time?** For a phone on your home Wi-Fi, choose **2**. For access outside your home, install Tailscale on both devices and choose **3**. Only the Windows computer needs the gateway. Your phone needs a browser. Keep the computer awake.

<table><tr><td width="33%"><img src="docs/mobile-en.png" alt="mobile"></td><td width="33%"><img src="docs/showcase/console-en.png" alt="console"></td><td width="33%"><img src="docs/showcase/xbox-en.png" alt="xbox"></td></tr></table>

Pair in your browser → choose a console → open Xbox cloud saves. Editor screens use sample state, without a personal account. [Screenshots](docs/showcase/README.md)

[Gallery · 中文 / Čeština](press/README.md)

<details><summary>Car editor · Save Garage / NotHGM · GIF</summary>

[![Car editor](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## Install

Open a regular Windows PowerShell console on Windows 10 or 11 x64. Close other Save Garage instances first. Run this command only after reviewing [the installer](install.ps1). It downloads and executes code from this repository.

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1)))
```

### Walkthrough

1. **Pick a language.** Enter the number or language code, or press Enter for the Windows display language when supported. Append `-Language en` to skip this menu, or `-Preview` to test the menu without installing anything. [Language codes](LANGUAGES.md).
2. **Choose a network.** The default, 1, works on the PC only. Select 2 for home use, then enter the number next to the active Wi-Fi or Ethernet adapter. Avoid virtual adapters. If your PC has no Tailscale address, connect Tailscale first.
3. **Choose a secret.** Enter `y` to generate one and save it in a password manager. Enter `n` to choose your own. The input stays hidden. Confirm it twice if prompted. Private modes accept 4–12 digits or a passphrase of at least 16 characters. Public HTTPS requires a passphrase. The limit is 128 UTF-8 bytes.
4. **Choose when to start.** Enter `y` to launch when you sign in, or `n` for manual startup next time. Both choices start Arcae now. The optional firewall step asks for administrator approval. Check the program, address and port before approving.
5. **Connect from the phone.** Open the full printed URL, including its port. For example, if the PC has address 192.168.1.23, open `http://192.168.1.23:8787/`. Never substitute 127.0.0.1 on the phone. Select the language at the top, then pair. Save the page as a bookmark.
6. **Check the editor.** The first paired request starts the editor. For Xbox, sign in to the Xbox app on Windows, close the game on the console and wait for cloud sync. Verify the account, slot and timestamp. Back up the original before editing. Avoid simultaneous edits from multiple devices.
7. **Finish.** Close the browser tab when done. After roughly ten idle minutes with no job running, the official editor can exit. The gateway stays available while you are signed in.

Arcae provides localized setup and pairing. Save Garage controls its own editor languages. Some system diagnostics may appear in English. No separate Go, Node.js or Python installation is needed for the Windows package.

![Setup wizard](docs/terminal-en.png)

## Networking

| Choice | Where to connect | Scope |
|---|---|---|
| 1 · This PC | http://127.0.0.1:8787 | Default, loopback only |
| 2 · Home LAN | http://LAN-IP:8787 | Selected private IPv4 interface and its subnet |
| 3 · Tailscale | http://TAILSCALE-IP:8787 | Selected tailnet IP. Restrict peers with tailnet grants |
| 4 · Public HTTPS | https://your-domain:8443 | All IPv4 interfaces. Requires matching PEM certificate, key, explicit confirmation and a 16+ character secret |
| 5 · Both private networks | Both addresses above | LAN and Tailscale listeners |

Prefer Tailscale for travel. The gateway does not install Tailscale, configure DNS, renew certificates or forward router ports. LAN HTTP is unencrypted. Use a randomly generated secret even on shared private networks. An optional UAC prompt adds firewall rules for the executable and selected scope. Public mode grants full editor access to anyone with the secret. Use only on a dedicated, patched PC with external access controls. Never share a Windows or Xbox session with strangers.

If GitHub limits the release lookup (403/429) or returns a temporary server error, setup prints a warning and downloads the verified official v1.70.0 ZIP. Hash mismatches still stop installation. Existing engines are left in place.

## Troubleshooting

| Symptom | Check first |
|---|---|
| Phone cannot connect | Use the actual PC address. Check sleep, guest Wi-Fi isolation, subnet, firewall and any DHCP address change. |
| No matching adapter | Run `ipconfig`. Reconnect the interface and rerun setup. |
| 403 after a restart | Reopen the root URL, allow cookies and pair again. |
| 429 | Wait 15 minutes. Rerun setup after closing the editor if you forgot the secret. |
| 503 | Close other editor instances. Check the local port and gateway log. |
| No saves or accounts | Pairing only connects the browser. Confirm Xbox login and cloud sync on Windows. |
| No launch after a reboot | Sign in to Windows. Check `shell:startup` and Windows Script Host. |

Read-only diagnostics in PowerShell. Redact personal paths and addresses before sharing.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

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
