<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Nederlands

**Open de Windows-editor vanaf je telefoon of computer.** Windows 10 / 11 x64 · Save Garage

[Taal · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Apparaat koppelen</th><th>02 · Save Garage · nl</th><th>03 · Xbox · nl</th></tr>
<tr><td width="33%"><img alt="Apparaat koppelen" src="docs/mobile-nl.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-nl.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-nl.png"></td></tr></table>

[Arcae · Nederlands → Save Garage 1.70.0 · Demo (nl)](docs/showcase/README.md)

[Galerij · 中文 / Čeština](press/README.md)

<details><summary>Voertuigeditor · Save Garage / NotHGM · GIF</summary>

[![Voertuigeditor](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Installatie

Sluit Save Garage, maak een reservekopie van je spelgegevens en controleer het script. Voer de opdracht uit in een normaal PowerShell-venster.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language nl
```

## 2 · Toegang

Kies thuis 2 en het nummer van de actieve wifi- of ethernetadapter. Kies onderweg 3 met Tailscale op beide apparaten. 5 combineert beide opties.

| # | Toegang | Openen |
|---|---|---|
| 1 | Alleen deze pc | `http://127.0.0.1:8787` |
| 2 | Thuisnetwerk | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Openbare HTTPS | `https://<DNS>:8443` |
| 5 | Thuisnetwerk + Tailscale | 2 + 3 |

> ⚠️ Openbare toegang geeft volledige controle over de editor. Typ HTTPS om door te gaan. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · Pincode of wachtwoord

Voer de pincode tweemaal in of bewaar het gegenereerde wachtwoord. Kies of je automatisch starten en firewallregels wilt.

- Een vast willekeurig wachtwoord maken? `y` → Bewaar dit wachtwoord veilig · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Starten bij aanmelding bij Windows? `y` ✓ / `n` ✗
- Windows Firewall-regels toevoegen? Beheerdersrechten vereist. `y` ✓ / `n` ✗

![Installatie](docs/terminal-nl.png)

## 4 · Apparaat koppelen

Open het getoonde adres op je telefoon. De eerste verbinding start de editor. Houd de pc wakker. Meld je apart aan bij de Xbox-app.

- Taal → **Nederlands** → Pincode of wachtwoord → **Verbinden**
- Handmatig starten → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Apparaat koppelen · Cookie 12 h
- 429 → Te veel pogingen. Wacht 15 minuten.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Controleer het subnet, IP-adres en de firewall. Sluit andere editors. Voer de installatie opnieuw uit om de pincode te wijzigen.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokaal HTTP is onversleuteld. Deel je configuratie of spelgegevens niet. Sluit Arcae en verwijder de snelkoppelingen, regels en map van Arcae om het te verwijderen. Bewaar de SaveGarage-gegevens.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Onofficiële aangepaste versie

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Origineel project steunen](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
