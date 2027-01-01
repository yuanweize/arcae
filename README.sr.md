<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Српски

**Отворите Windows уређивач са телефона или рачунара.** Windows 10 / 11 x64 · Save Garage

[Језик · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Упари уређај</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Упари уређај" src="docs/mobile-sr.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Српски → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galerija · 中文 / Čeština](press/README.md)

<details><summary>Уређивање возила · Save Garage / NotHGM · GIF</summary>

[![Уређивање возила](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Инсталација

Затворите Save Garage, направите резервну копију сачуваних игара и проверите скрипту. Покрените команду у обичном PowerShell прозору.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language sr
```

## 2 · Начин приступа

Код куће изаберите 2 и број активног мрежног адаптера. На путу изаберите 3 уз Tailscale на оба уређаја. Опција 5 комбинује оба режима.

| # | Начин приступа | Отвори |
|---|---|---|
| 1 | Само овај рачунар | `http://127.0.0.1:8787` |
| 2 | Кућна мрежа | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Јавни HTTPS | `https://<DNS>:8443` |
| 5 | Кућна мрежа + Tailscale | 2 + 3 |

> ⚠️ Јавни приступ омогућава потпуну контролу. Унесите HTTPS за наставак. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · ПИН или лозинка

Унесите ПИН двапут или сачувајте генерисану лозинку. Изаберите аутоматско покретање и правила заштитног зида.

- Генерисати трајну насумичну лозинку? `y` → Сачувајте лозинку на сигурном месту · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Покренути при пријави у Windows? `y` ✓ / `n` ✗
- Додати правила заштитног зида? Потребна је дозвола администратора. `y` ✓ / `n` ✗

![Инсталација](docs/terminal-sr.png)

## 4 · Упари уређај

Отворите адресу на телефону. Прва веза покреће уређивач. Рачунар мора остати будан. Посебно се пријавите у Xbox.

- Језик → **Српски** → ПИН или лозинка → **Повежи**
- Ручно покретање → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Упари уређај · Cookie 12 h
- 429 → Превише покушаја. Сачекајте 15 минута.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Проверите подмрежу, IP и заштитни зид. Затворите остале уређиваче. За промену ПИН-а поновите инсталацију.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Локални HTTP није шифрован. Не делите подешавања или сачуване игре. За уклањање затворите Arcae и обришите његове пречице, правила и фасциклу. Сачувајте податке SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Незванична измењена верзија

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Подржите изворни пројекат](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
