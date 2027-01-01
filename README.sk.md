<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Slovenčina

**Otvorte editor Windows z telefónu alebo počítača.** Windows 10 / 11 x64 · Save Garage

[Jazyk · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Spárovať zariadenie</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Spárovať zariadenie" src="docs/mobile-sk.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Slovenčina → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galéria · 中文 / Čeština](press/README.md)

<details><summary>Úprava vozidiel · Save Garage / NotHGM · GIF</summary>

[![Úprava vozidiel](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Inštalácia

Zatvorte Save Garage, zálohujte uložené hry a skontrolujte skript. Príkaz spustite v bežnom okne PowerShell.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language sk
```

## 2 · Režim prístupu

Doma zvoľte 2 a číslo aktívneho adaptéra Wi-Fi alebo Ethernet. Na cestách zvoľte 3 s Tailscale na oboch zariadeniach. Voľba 5 spája obe možnosti.

| # | Režim prístupu | Otvoriť |
|---|---|---|
| 1 | Len tento počítač | `http://127.0.0.1:8787` |
| 2 | Domáca sieť | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Verejné HTTPS | `https://<DNS>:8443` |
| 5 | Domáca sieť + Tailscale | 2 + 3 |

> ⚠️ Verejný prístup umožní úplné ovládanie editora. Pokračujte zadaním HTTPS. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN alebo heslo

Zadajte PIN dvakrát alebo uložte vytvorené heslo. Vyberte automatický štart a pravidlá brány firewall.

- Vygenerovať trvalé náhodné heslo? `y` → Heslo si bezpečne uložte · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Spustiť po prihlásení do Windows? `y` ✓ / `n` ✗
- Pridať pravidlá brány firewall? Vyžaduje sa súhlas správcu. `y` ✓ / `n` ✗

![Inštalácia](docs/terminal-sk.png)

## 4 · Spárovať zariadenie

Otvorte adresu v telefóne. Prvé spojenie spustí editor. PC musí zostať aktívny. Do aplikácie Xbox sa prihláste zvlášť.

- Jazyk → **Slovenčina** → PIN alebo heslo → **Pripojiť**
- Ručné spustenie → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Spárovať zariadenie · Cookie 12 h
- 429 → Priveľa pokusov. Počkajte 15 minút.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Skontrolujte podsieť, IP a firewall. Ukončite ostatné editory. Pri zmene PIN zopakujte inštaláciu.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokálne HTTP nie je šifrované. Nezdieľajte nastavenia ani uložené hry. Pri odinštalovaní ukončite Arcae a odstráňte jeho odkazy, pravidlá a priečinok. Ponechajte údaje SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Neoficiálna upravená verzia

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Podporiť pôvodný projekt](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
