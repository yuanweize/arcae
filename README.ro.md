<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Română

**Deschide editorul Windows de pe telefon sau calculator.** Windows 10 / 11 x64 · Save Garage

[Limbă · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Asociază dispozitivul</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Asociază dispozitivul" src="docs/mobile-ro.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Română → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galerie · 中文 / Čeština](press/README.md)

<details><summary>Editor auto · Save Garage / NotHGM · GIF</summary>

[![Editor auto](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Instalare

Închide Save Garage, fă o copie a salvărilor și verifică scriptul. Rulează comanda în PowerShell fără privilegii de administrator.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language ro
```

## 2 · Mod de acces

Acasă alege 2 și numărul adaptorului activ Wi-Fi sau Ethernet. În deplasare alege 3 cu Tailscale pe ambele dispozitive. 5 le combină.

| # | Mod de acces | Deschide |
|---|---|---|
| 1 | Doar acest PC | `http://127.0.0.1:8787` |
| 2 | Rețea locală | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | HTTPS public | `https://<DNS>:8443` |
| 5 | Rețea locală + Tailscale | 2 + 3 |

> ⚠️ Accesul public permite controlul complet al editorului. Scrie HTTPS pentru a continua. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN sau parolă

Introdu PIN-ul de două ori sau salvează parola generată. Alege pornirea automată și regulile de firewall.

- Generezi o parolă fixă aleatorie? `y` → Păstrează parola în siguranță · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Pornești la conectarea în Windows? `y` ✓ / `n` ✗
- Adaugi reguli de firewall? Este necesară aprobarea administratorului. `y` ✓ / `n` ✗

![Instalare](docs/terminal-ro.png)

## 4 · Asociază dispozitivul

Deschide adresa afișată pe telefon. Prima conexiune pornește editorul. Menține PC-ul activ. Conectează-te separat în aplicația Xbox.

- Limbă → **Română** → PIN sau parolă → **Conectare**
- Pornire manuală → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Asociază dispozitivul · Cookie 12 h
- 429 → Prea multe încercări. Așteaptă 15 minute.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Verifică subrețeaua, IP-ul și firewallul. Închide celelalte instanțe ale editorului. Repetă instalarea pentru un PIN nou.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

HTTP local nu este criptat. Nu distribui configurația sau salvările. Pentru dezinstalare închide Arcae și elimină scurtăturile, regulile și dosarul său. Păstrează datele SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Versiune modificată neoficială

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Susține proiectul original](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
