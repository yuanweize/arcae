<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Slovenščina

**Odprite urejevalnik Windows v telefonu ali računalniku.** Windows 10 / 11 x64 · Save Garage

[Jezik · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Seznani napravo</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Seznani napravo" src="docs/mobile-sl.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Slovenščina → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galerija · 中文 / Čeština](press/README.md)

<details><summary>Urejanje vozil · Save Garage / NotHGM · GIF</summary>

[![Urejanje vozil](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Namestitev

Zaprite Save Garage, varnostno kopirajte shranjene igre in preverite skript. Zaženite ukaz v navadnem oknu PowerShell.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language sl
```

## 2 · Način dostopa

Doma izberite 2 in številko aktivnega omrežnega vmesnika. Na poti izberite 3 s Tailscale na obeh napravah. Možnost 5 združuje obe.

| # | Način dostopa | Odpri |
|---|---|---|
| 1 | Samo ta računalnik | `http://127.0.0.1:8787` |
| 2 | Domače omrežje | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Javni HTTPS | `https://<DNS>:8443` |
| 5 | Domače omrežje + Tailscale | 2 + 3 |

> ⚠️ Javni dostop omogoča popoln nadzor. Za nadaljevanje vnesite HTTPS. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN ali geslo

Dvakrat vnesite PIN ali shranite ustvarjeno geslo. Izberite samodejni zagon in pravila požarnega zidu.

- Ustvari stalno naključno geslo? `y` → Varno shranite geslo · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Zaženi ob prijavi v Windows? `y` ✓ / `n` ✗
- Dodaj pravila požarnega zidu? Potrebna je odobritev skrbnika. `y` ✓ / `n` ✗

![Namestitev](docs/terminal-sl.png)

## 4 · Seznani napravo

Odprite naslov v telefonu. Prva povezava zažene urejevalnik. Računalnik naj ostane buden. V Xbox se prijavite ločeno.

- Jezik → **Slovenščina** → PIN ali geslo → **Poveži**
- Ročni zagon → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Seznani napravo · Cookie 12 h
- 429 → Preveč poskusov. Počakajte 15 minut.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Preverite podomrežje, IP in požarni zid. Zaprite druge urejevalnike. Za spremembo PIN-a ponovite namestitev.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokalni HTTP ni šifriran. Ne delite nastavitev ali shranjenih iger. Za odstranitev zaprite Arcae ter odstranite njegove bližnjice, pravila in mapo. Ohranite podatke SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Neuradna spremenjena različica

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Podpri izvirni projekt](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
