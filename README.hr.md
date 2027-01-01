<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Hrvatski

**Otvorite Windows uređivač s mobitela ili računala.** Windows 10 / 11 x64 · Save Garage

[Jezik · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Upari uređaj</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Upari uređaj" src="docs/mobile-hr.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Hrvatski → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galerija · 中文 / Čeština](press/README.md)

<details><summary>Uređivanje vozila · Save Garage / NotHGM · GIF</summary>

[![Uređivanje vozila](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Instalacija

Zatvorite Save Garage, sigurnosno kopirajte spremljene igre i pregledajte skriptu. Pokrenite naredbu u običnom PowerShellu.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language hr
```

## 2 · Način pristupa

Kod kuće odaberite 2 i broj aktivnog mrežnog prilagodnika. Na putu odaberite 3 uz Tailscale na oba uređaja. Opcija 5 objedinjuje obje.

| # | Način pristupa | Otvori |
|---|---|---|
| 1 | Samo ovo računalo | `http://127.0.0.1:8787` |
| 2 | Kućna mreža | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Javni HTTPS | `https://<DNS>:8443` |
| 5 | Kućna mreža + Tailscale | 2 + 3 |

> ⚠️ Javni pristup omogućuje potpunu kontrolu. Upišite HTTPS za nastavak. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN ili lozinka

Unesite PIN dvaput ili spremite generiranu lozinku. Odaberite automatsko pokretanje i pravila vatrozida.

- Generirati trajnu nasumičnu lozinku? `y` → Spremite lozinku na sigurno · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Pokrenuti pri prijavi u Windows? `y` ✓ / `n` ✗
- Dodati pravila vatrozida? Potrebna je dozvola administratora. `y` ✓ / `n` ✗

![Instalacija](docs/terminal-hr.png)

## 4 · Upari uređaj

Otvorite adresu na mobitelu. Prva veza pokreće uređivač. Računalo mora biti budno. Posebno se prijavite u Xbox.

- Jezik → **Hrvatski** → PIN ili lozinka → **Poveži**
- Ručno pokretanje → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Upari uređaj · Cookie 12 h
- 429 → Previše pokušaja. Pričekajte 15 minuta.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Provjerite podmrežu, IP i vatrozid. Zatvorite druge uređivače. Za promjenu PIN-a ponovite instalaciju.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokalni HTTP nije šifriran. Ne dijelite postavke ili spremljene igre. Za uklanjanje zatvorite Arcae i izbrišite njegove prečace, pravila i mapu. Sačuvajte podatke SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Neslužbena izmijenjena verzija

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Podržite izvorni projekt](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
