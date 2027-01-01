<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Norsk bokmål

**Åpne Windows-redigereren fra mobilen eller datamaskinen.** Windows 10 / 11 x64 · Save Garage

[Språk · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Koble til enheten</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Koble til enheten" src="docs/mobile-nb.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Norsk bokmål → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galleri · 中文 / Čeština](press/README.md)

<details><summary>Bilredigering · Save Garage / NotHGM · GIF</summary>

[![Bilredigering](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Installasjon

Lukk Save Garage, ta sikkerhetskopi av lagrede spill og se gjennom skriptet. Kjør kommandoen i et vanlig PowerShell-vindu.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language nb
```

## 2 · Tilgangsmodus

Hjemme velger du 2 og nummeret til det aktive nettverkskortet. På reise velger du 3 med Tailscale på begge enhetene. 5 kombinerer begge.

| # | Tilgangsmodus | Åpne |
|---|---|---|
| 1 | Bare denne PC-en | `http://127.0.0.1:8787` |
| 2 | Hjemmenettverk | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Offentlig HTTPS | `https://<DNS>:8443` |
| 5 | Hjemmenettverk + Tailscale | 2 + 3 |

> ⚠️ Offentlig tilgang gir full kontroll over redigereren. Skriv HTTPS for å fortsette. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN eller passord

Skriv PIN to ganger eller lagre det genererte passordet. Velg automatisk start og brannmurregler.

- Lag et fast tilfeldig passord? `y` → Lagre passordet trygt · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Start ved pålogging i Windows? `y` ✓ / `n` ✗
- Legg til brannmurregler? Krever administratorgodkjenning. `y` ✓ / `n` ✗

![Installasjon](docs/terminal-nb.png)

## 4 · Koble til enheten

Åpne adressen på mobilen. Første tilkobling starter redigereren. Hold PC-en våken. Logg inn separat i Xbox-appen.

- Språk → **Norsk bokmål** → PIN eller passord → **Koble til**
- Manuell start → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Koble til enheten · Cookie 12 h
- 429 → For mange forsøk. Vent 15 minutter.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Sjekk delnett, IP og brannmur. Lukk andre redigerere. Kjør installasjonen på nytt for å endre PIN.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokal HTTP er ukryptert. Ikke del innstillinger eller lagrede spill. Avinstaller ved å lukke Arcae og fjerne snarveiene, reglene og mappen. Behold SaveGarage-data.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Uoffisiell endret versjon

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Støtt originalprosjektet](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
