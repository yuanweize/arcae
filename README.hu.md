<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Magyar

**Nyisd meg a Windows-szerkesztőt telefonról vagy számítógépről.** Windows 10 / 11 x64 · Save Garage

[Nyelv · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Eszköz párosítása</th><th>02 · Save Garage · hu</th><th>03 · Xbox · hu</th></tr>
<tr><td width="33%"><img alt="Eszköz párosítása" src="docs/mobile-hu.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-hu.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-hu.png"></td></tr></table>

[Arcae · Magyar → Save Garage 1.70.0 · Demo (hu)](docs/showcase/README.md)

[Galéria · 中文 / Čeština](press/README.md)

<details><summary>Autószerkesztő · Save Garage / NotHGM · GIF</summary>

[![Autószerkesztő](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Telepítés

Zárd be a Save Garage alkalmazást, készíts biztonsági másolatot a mentésekről és ellenőrizd a szkriptet. Futtasd a parancsot normál PowerShell-ablakban.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language hu
```

## 2 · Elérési mód

Otthon válaszd a 2-es módot és az aktív hálózati kártya számát. Útközben a 3-as módhoz mindkét eszközön kell Tailscale. Az 5-ös mindkettőt kezeli.

| # | Elérési mód | Megnyitás |
|---|---|---|
| 1 | Csak ez a gép | `http://127.0.0.1:8787` |
| 2 | Otthoni hálózat | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Nyilvános HTTPS | `https://<DNS>:8443` |
| 5 | Otthoni hálózat + Tailscale | 2 + 3 |

> ⚠️ A nyilvános hozzáférés teljes irányítást ad. A folytatáshoz írd be: HTTPS. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN vagy jelszó

Írd be kétszer a PIN-t vagy mentsd el a generált jelszót. Válassz automatikus indítást és tűzfalszabályokat.

- Legyen állandó véletlenszerű jelszó? `y` → Őrizd meg a jelszót biztonságos helyen · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Indítás Windows-bejelentkezéskor? `y` ✓ / `n` ✗
- Tűzfalszabályok hozzáadása? Rendszergazdai jóváhagyás szükséges. `y` ✓ / `n` ✗

![Telepítés](docs/terminal-hu.png)

## 4 · Eszköz párosítása

Nyisd meg a címet telefonon. Az első kapcsolat elindítja a szerkesztőt. A gép maradjon ébren. Az Xbox alkalmazásba külön jelentkezz be.

- Nyelv → **Magyar** → PIN vagy jelszó → **Kapcsolódás**
- Kézi indítás → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Eszköz párosítása · Cookie 12 h
- 429 → Túl sok próbálkozás. Várj 15 percet.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Ellenőrizd az alhálózatot, az IP-címet és a tűzfalat. Zárd be a többi szerkesztőt. Új PIN-hez ismételd meg a telepítést.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

A helyi HTTP titkosítatlan. Ne oszd meg a beállításokat vagy mentéseket. Eltávolításkor zárd be az Arcae-t, töröld a parancsikonjait, szabályait és mappáját. A SaveGarage adatait tartsd meg.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Nem hivatalos módosított változat

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Az eredeti projekt támogatása](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
