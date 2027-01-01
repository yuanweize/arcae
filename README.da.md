<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Dansk

**Åbn Windows-editoren fra telefon eller computer.** Windows 10 / 11 x64 · Save Garage

[Sprog · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Par enheden</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Par enheden" src="docs/mobile-da.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Dansk → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galleri · 中文 / Čeština](press/README.md)

<details><summary>Bilredigering · Save Garage / NotHGM · GIF</summary>

[![Bilredigering](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Installation

Luk Save Garage, sikkerhedskopiér dine gemte spil, og gennemgå scriptet. Kør kommandoen i et normalt PowerShell-vindue.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language da
```

## 2 · Adgangstype

Hjemme vælger du 2 og nummeret på det aktive netkort. På farten vælger du 3 med Tailscale på begge enheder. 5 kombinerer begge.

| # | Adgangstype | Åbn |
|---|---|---|
| 1 | Kun denne pc | `http://127.0.0.1:8787` |
| 2 | Hjemmenetværk | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Offentlig HTTPS | `https://<DNS>:8443` |
| 5 | Hjemmenetværk + Tailscale | 2 + 3 |

> ⚠️ Offentlig adgang giver fuld kontrol over editoren. Skriv HTTPS for at fortsætte. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN eller adgangskode

Indtast PIN to gange eller gem den genererede adgangskode. Vælg automatisk start og firewallregler.

- Opret en fast tilfældig adgangskode? `y` → Gem adgangskoden sikkert · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Start ved login i Windows? `y` ✓ / `n` ✗
- Tilføj firewallregler? Kræver administratorgodkendelse. `y` ✓ / `n` ✗

![Installation](docs/terminal-da.png)

## 4 · Par enheden

Åbn adressen på mobilen. Første forbindelse starter editoren. Hold pc’en vågen. Log ind separat i Xbox-appen.

- Sprog → **Dansk** → PIN eller adgangskode → **Forbind**
- Manuel start → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Par enheden · Cookie 12 h
- 429 → For mange forsøg. Vent 15 minutter.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Tjek undernet, IP og firewall. Luk andre editorer. Gentag installationen for at ændre PIN.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokal HTTP er ukrypteret. Del ikke indstillinger eller gemte spil. Luk Arcae og fjern dets genveje, regler og mappe ved afinstallation. Bevar SaveGarage-data.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Uofficiel ændret version

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Støt originalprojektet](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
