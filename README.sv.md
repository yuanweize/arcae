<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Svenska

**Öppna Windows-redigeraren från mobilen eller datorn.** Windows 10 / 11 x64 · Save Garage

[Språk · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Parkoppla enheten</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Parkoppla enheten" src="docs/mobile-sv.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Svenska → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galleri · 中文 / Čeština](press/README.md)

<details><summary>Fordonsredigering · Save Garage / NotHGM · GIF</summary>

[![Fordonsredigering](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Installation

Stäng Save Garage, säkerhetskopiera sparfilerna och granska skriptet. Kör kommandot i ett vanligt PowerShell-fönster.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language sv
```

## 2 · Åtkomstläge

Hemma väljer du 2 och numret på ditt aktiva nätverkskort. På resa väljer du 3 med Tailscale på båda enheterna. 5 kombinerar båda.

| # | Åtkomstläge | Öppna |
|---|---|---|
| 1 | Endast denna dator | `http://127.0.0.1:8787` |
| 2 | Hemnätverk | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Publik HTTPS | `https://<DNS>:8443` |
| 5 | Hemnätverk + Tailscale | 2 + 3 |

> ⚠️ Publik åtkomst ger full kontroll över redigeraren. Skriv HTTPS för att fortsätta. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN eller lösenord

Ange PIN två gånger eller spara det skapade lösenordet. Välj automatisk start och brandväggsregler.

- Skapa ett fast slumpmässigt lösenord? `y` → Spara lösenordet säkert · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Starta vid inloggning i Windows? `y` ✓ / `n` ✗
- Lägg till brandväggsregler? Kräver administratörsgodkännande. `y` ✓ / `n` ✗

![Installation](docs/terminal-sv.png)

## 4 · Parkoppla enheten

Öppna adressen i mobilen. Första anslutningen startar redigeraren. Håll datorn vaken. Logga in separat i Xbox-appen.

- Språk → **Svenska** → PIN eller lösenord → **Anslut**
- Manuell start → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Parkoppla enheten · Cookie 12 h
- 429 → För många försök. Vänta 15 minuter.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Kontrollera undernät, IP och brandvägg. Stäng andra redigerare. Kör installationen igen för ny PIN.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokal HTTP är okrypterad. Dela inte inställningar eller sparfiler. Stäng Arcae och ta bort dess genvägar, regler och mapp vid avinstallation. Behåll SaveGarage-data.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Inofficiell ändrad version

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Stöd originalprojektet](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
