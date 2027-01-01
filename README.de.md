<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Deutsch

**Öffne den Windows-Editor vom Handy oder Computer aus.** Windows 10 / 11 x64 · Save Garage

[Sprache · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Gerät koppeln</th><th>02 · Save Garage · de</th><th>03 · Xbox · de</th></tr>
<tr><td width="33%"><img alt="Gerät koppeln" src="docs/mobile-de.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-de.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-de.png"></td></tr></table>

[Arcae · Deutsch → Save Garage 1.70.0 · Demo (de)](docs/showcase/README.md)

[Galerie · 中文 / Čeština](press/README.md)

<details><summary>Fahrzeugeditor · Save Garage / NotHGM · GIF</summary>

[![Fahrzeugeditor](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Installation

Beende Save Garage, sichere deine Spielstände und prüfe das Skript. Führe den Befehl auf dem PC in einer normalen PowerShell aus.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language de
```

## 2 · Zugriffsart

Für das Handy zu Hause wähle 2 und die Nummer des aktiven WLAN- oder Ethernet-Adapters. Unterwegs wähle 3 mit Tailscale auf beiden Geräten. 5 kombiniert beide Wege.

| # | Zugriffsart | Öffnen |
|---|---|---|
| 1 | Nur dieser PC | `http://127.0.0.1:8787` |
| 2 | Heimnetz | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Öffentliches HTTPS | `https://<DNS>:8443` |
| 5 | Heimnetz + Tailscale | 2 + 3 |

> ⚠️ Öffentlicher Zugriff erlaubt volle Kontrolle über den Editor. Zum Fortfahren HTTPS eingeben. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN oder Passphrase

Gib die PIN zweimal ein oder speichere das erzeugte Passwort. Wähle Autostart und Firewallfreigabe nach Bedarf.

- Zufällige feste Passphrase erzeugen? `y` → Passphrase sicher speichern · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Bei Windows-Anmeldung starten? `y` ✓ / `n` ✗
- Windows-Firewallregeln hinzufügen? Administratorrechte erforderlich. `y` ✓ / `n` ✗

![Installation](docs/terminal-de.png)

## 4 · Gerät koppeln

Öffne die angezeigte Adresse im Handy-Browser. Die erste Verbindung startet den Editor. Der PC muss wach bleiben. Melde dich separat in der Xbox-App an.

- Sprache → **Deutsch** → PIN oder Passphrase → **Verbinden**
- Manueller Start → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Gerät koppeln · Cookie 12 h
- 429 → Zu viele Versuche. Bitte 15 Minuten warten.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Prüfe Subnetz, IP und Firewall. Schließe weitere Editorfenster. Für ein neues Passwort starte die Installation erneut.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokales HTTP ist unverschlüsselt. Teile weder Konfiguration noch Spielstände. Zum Entfernen beende Arcae und lösche seine Verknüpfungen, Regeln und den Arcae-Ordner. Behalte die SaveGarage-Daten.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Inoffizielle angepasste Version

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Originalprojekt unterstützen](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
