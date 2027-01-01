<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Suomi

**Avaa Windows-editori puhelimella tai tietokoneella.** Windows 10 / 11 x64 · Save Garage

[Kieli · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Yhdistä laite</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Yhdistä laite" src="docs/mobile-fi.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Suomi → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galleria · 中文 / Čeština](press/README.md)

<details><summary>Autojen muokkaus · Save Garage / NotHGM · GIF</summary>

[![Autojen muokkaus](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Asennus

Sulje Save Garage, varmuuskopioi tallennukset ja tarkista komentosarja. Suorita komento tavallisessa PowerShell-ikkunassa.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language fi
```

## 2 · Yhteystapa

Valitse kotona 2 ja aktiivisen verkkosovittimen numero. Valitse matkoilla 3 ja käytä Tailscalea molemmilla laitteilla. 5 yhdistää nämä tavat.

| # | Yhteystapa | Avaa |
|---|---|---|
| 1 | Vain tämä tietokone | `http://127.0.0.1:8787` |
| 2 | Kotiverkko | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Julkinen HTTPS | `https://<DNS>:8443` |
| 5 | Kotiverkko + Tailscale | 2 + 3 |

> ⚠️ Julkinen yhteys antaa editorin täyden hallinnan. Jatka kirjoittamalla HTTPS. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN tai salasana

Syötä PIN kahdesti tai tallenna luotu salasana. Valitse automaattinen käynnistys ja palomuurisäännöt.

- Luo pysyvä satunnainen salasana? `y` → Säilytä salasana turvallisesti · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Käynnistä Windowsiin kirjauduttaessa? `y` ✓ / `n` ✗
- Lisätäänkö palomuurisäännöt? Vaatii järjestelmänvalvojan luvan. `y` ✓ / `n` ✗

![Asennus](docs/terminal-fi.png)

## 4 · Yhdistä laite

Avaa osoite puhelimessa. Ensimmäinen yhteys käynnistää editorin. Pidä tietokone hereillä. Kirjaudu erikseen Xbox-sovellukseen.

- Kieli → **Suomi** → PIN tai salasana → **Yhdistä**
- Manuaalinen käynnistys → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Yhdistä laite · Cookie 12 h
- 429 → Liian monta yritystä. Odota 15 minuuttia.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Tarkista aliverkko, IP ja palomuuri. Sulje muut editorit. Vaihda PIN toistamalla asennus.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Paikallista HTTP-yhteyttä ei salata. Älä jaa asetuksia tai tallennuksia. Poista Arcae sulkemalla se ja poistamalla sen pikakuvakkeet, säännöt ja kansio. Säilytä SaveGarage-tiedot.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Epävirallinen muokattu versio

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Tue alkuperäistä projektia](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
