<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Latviešu

**Atveriet Windows redaktoru tālrunī vai datorā.** Windows 10 / 11 x64 · Save Garage

[Valoda · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Savienot ierīci</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Savienot ierīci" src="docs/mobile-lv.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Latviešu → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galerija · 中文 / Čeština](press/README.md)

<details><summary>Auto redaktors · Save Garage / NotHGM · GIF</summary>

[![Auto redaktors](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Instalēšana

Aizveriet Save Garage, izveidojiet spēļu saglabājumu kopiju un pārbaudiet skriptu. Palaidiet komandu parastā PowerShell logā.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language lv
```

## 2 · Piekļuves režīms

Mājās izvēlieties 2 un aktīvā tīkla adaptera numuru. Ceļā izvēlieties 3 ar Tailscale abās ierīcēs. 5 apvieno abus režīmus.

| # | Piekļuves režīms | Atvērt |
|---|---|---|
| 1 | Tikai šis dators | `http://127.0.0.1:8787` |
| 2 | Mājas tīkls | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Publisks HTTPS | `https://<DNS>:8443` |
| 5 | Mājas tīkls + Tailscale | 2 + 3 |

> ⚠️ Publiska piekļuve sniedz pilnu kontroli. Ievadiet HTTPS, lai turpinātu. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN vai parole

Ievadiet PIN divreiz vai saglabājiet ģenerēto paroli. Izvēlieties automātisko palaišanu un ugunsmūra kārtulas.

- Ģenerēt pastāvīgu nejaušu paroli? `y` → Droši saglabājiet paroli · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Palaist, piesakoties Windows? `y` ✓ / `n` ✗
- Pievienot ugunsmūra kārtulas? Vajadzīga administratora atļauja. `y` ✓ / `n` ✗

![Instalēšana](docs/terminal-lv.png)

## 4 · Savienot ierīci

Atveriet adresi tālrunī. Pirmais savienojums palaiž redaktoru. Dators nedrīkst aizmigt. Xbox lietotnē piesakieties atsevišķi.

- Valoda → **Latviešu** → PIN vai parole → **Savienot**
- Manuāla palaišana → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Savienot ierīci · Cookie 12 h
- 429 → Pārāk daudz mēģinājumu. Gaidiet 15 minūtes.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Pārbaudiet apakštīklu, IP un ugunsmūri. Aizveriet citus redaktorus. Lai mainītu PIN, atkārtojiet instalēšanu.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Vietējais HTTP nav šifrēts. Nekopīgojiet iestatījumus vai saglabājumus. Lai atinstalētu, aizveriet Arcae un noņemiet tā saīsnes, kārtulas un mapi. Saglabājiet SaveGarage datus.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Neoficiāla modificēta versija

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Atbalstīt sākotnējo projektu](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
