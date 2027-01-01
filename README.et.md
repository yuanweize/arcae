<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Eesti

**Ava Windowsi redaktor telefonis või arvutis.** Windows 10 / 11 x64 · Save Garage

[Keel · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Seo seade</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Seo seade" src="docs/mobile-et.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Eesti → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galerii · 中文 / Čeština](press/README.md)

<details><summary>Sõidukite muutmine · Save Garage / NotHGM · GIF</summary>

[![Sõidukite muutmine](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Paigaldus

Sulge Save Garage, varunda salvestused ja kontrolli skripti. Käivita käsk tavalises PowerShelli aknas.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language et
```

## 2 · Juurdepääs

Kodus vali 2 ja aktiivse võrguadapteri number. Reisil vali 3 koos Tailscale’iga mõlemas seadmes. 5 ühendab mõlemad.

| # | Juurdepääs | Ava |
|---|---|---|
| 1 | Ainult see arvuti | `http://127.0.0.1:8787` |
| 2 | Koduvõrk | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Avalik HTTPS | `https://<DNS>:8443` |
| 5 | Koduvõrk + Tailscale | 2 + 3 |

> ⚠️ Avalik juurdepääs annab täieliku kontrolli. Jätkamiseks sisesta HTTPS. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN või parool

Sisesta PIN kaks korda või salvesta loodud parool. Vali automaatne käivitus ja tulemüürireeglid.

- Loo püsiv juhuslik parool? `y` → Hoia parooli turvaliselt · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Käivita Windowsi sisselogimisel? `y` ✓ / `n` ✗
- Lisa tulemüürireeglid? Vajalik on administraatori nõusolek. `y` ✓ / `n` ✗

![Paigaldus](docs/terminal-et.png)

## 4 · Seo seade

Ava aadress telefonis. Esimene ühendus käivitab redaktori. Hoia arvuti ärkvel. Logi Xboxi rakendusse eraldi sisse.

- Keel → **Eesti** → PIN või parool → **Ühenda**
- Käsitsi käivitamine → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Seo seade · Cookie 12 h
- 429 → Liiga palju katseid. Oota 15 minutit.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Kontrolli alamvõrku, IP-d ja tulemüüri. Sulge teised redaktorid. PIN-i muutmiseks korda paigaldust.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Kohalik HTTP pole krüptitud. Ära jaga seadeid ega salvestusi. Eemaldamiseks sulge Arcae ning kustuta selle otseteed, reeglid ja kaust. Säilita SaveGarage’i andmed.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Mitteametlik muudetud versioon

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Toeta algset projekti](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
