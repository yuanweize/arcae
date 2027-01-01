<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Polski

**Otwórz edytor Windows na telefonie lub komputerze.** Windows 10 / 11 x64 · Save Garage

[Język · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Sparuj urządzenie</th><th>02 · Save Garage · pl</th><th>03 · Xbox · pl</th></tr>
<tr><td width="33%"><img alt="Sparuj urządzenie" src="docs/mobile-pl.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-pl.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-pl.png"></td></tr></table>

[Arcae · Polski → Save Garage 1.70.0 · Demo (pl)](docs/showcase/README.md)

[Galeria · 中文 / Čeština](press/README.md)

<details><summary>Edycja pojazdów · Save Garage / NotHGM · GIF</summary>

[![Edycja pojazdów](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Instalacja

Zamknij Save Garage, wykonaj kopię zapisów gry i sprawdź skrypt. Uruchom polecenie w zwykłym oknie PowerShell na komputerze.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language pl
```

## 2 · Tryb dostępu

W domu wybierz 2 i numer aktywnej karty Wi-Fi lub Ethernet. Poza domem wybierz 3 z Tailscale na obu urządzeniach. Opcja 5 łączy oba tryby.

| # | Tryb dostępu | Otwórz |
|---|---|---|
| 1 | Tylko ten komputer | `http://127.0.0.1:8787` |
| 2 | Sieć domowa | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Publiczny HTTPS | `https://<DNS>:8443` |
| 5 | Sieć domowa + Tailscale | 2 + 3 |

> ⚠️ Dostęp publiczny daje pełną kontrolę nad edytorem. Wpisz HTTPS, aby kontynuować. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN lub hasło

Wpisz PIN dwa razy lub zachowaj wygenerowane hasło. Zdecyduj o autostarcie i regułach zapory.

- Wygenerować stałe losowe hasło? `y` → Zapisz hasło w bezpiecznym miejscu · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Uruchamiać po zalogowaniu do Windows? `y` ✓ / `n` ✗
- Dodać reguły zapory Windows? Wymagana zgoda administratora. `y` ✓ / `n` ✗

![Instalacja](docs/terminal-pl.png)

## 4 · Sparuj urządzenie

Otwórz wskazany adres w telefonie. Pierwsze połączenie uruchamia edytor. Nie usypiaj komputera. Zaloguj się osobno w aplikacji Xbox.

- Język → **Polski** → PIN lub hasło → **Połącz**
- Start ręczny → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Sparuj urządzenie · Cookie 12 h
- 429 → Zbyt wiele prób. Odczekaj 15 minut.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Sprawdź podsieć, adres IP i zaporę. Zamknij pozostałe edytory. Aby zmienić PIN, powtórz instalację.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Lokalny HTTP nie jest szyfrowany. Nie udostępniaj konfiguracji ani zapisów. Aby odinstalować, zamknij Arcae i usuń jego skróty, reguły i folder. Zachowaj dane SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Nieoficjalna wersja zmodyfikowana

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Wesprzyj oryginalny projekt](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
