<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Български

**Отворете редактора на Windows от телефон или компютър.** Windows 10 / 11 x64 · Save Garage

[Език · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Сдвояване на устройство</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Сдвояване на устройство" src="docs/mobile-bg.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Български → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Галерия · 中文 / Čeština](press/README.md)

<details><summary>Редактор на автомобили · Save Garage / NotHGM · GIF</summary>

[![Редактор на автомобили](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Инсталиране

Затворете Save Garage, архивирайте записите и проверете скрипта. Изпълнете командата в обикновен PowerShell.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language bg
```

## 2 · Режим на достъп

Вкъщи изберете 2 и номера на активния мрежов адаптер. Навън изберете 3 с Tailscale на двете устройства. Режим 5 съчетава двата.

| # | Режим на достъп | Отвори |
|---|---|---|
| 1 | Само този компютър | `http://127.0.0.1:8787` |
| 2 | Домашна мрежа | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Публичен HTTPS | `https://<DNS>:8443` |
| 5 | Домашна мрежа + Tailscale | 2 + 3 |

> ⚠️ Публичният достъп дава пълен контрол. Въведете HTTPS за продължаване. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · ПИН или парола

Въведете ПИН два пъти или запазете генерираната парола. Изберете автоматично стартиране и правила на защитната стена.

- Генериране на постоянна случайна парола? `y` → Запазете паролата на сигурно място · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Старт при влизане в Windows? `y` ✓ / `n` ✗
- Добавяне на правила за защитната стена? Изисква администратор. `y` ✓ / `n` ✗

![Инсталиране](docs/terminal-bg.png)

## 4 · Сдвояване на устройство

Отворете адреса на телефона. Първата връзка стартира редактора. Не приспивайте компютъра. Влезте отделно в приложението Xbox.

- Език → **Български** → ПИН или парола → **Свързване**
- Ръчен старт → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Сдвояване на устройство · Cookie 12 h
- 429 → Твърде много опити. Изчакайте 15 минути.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Проверете подмрежата, IP и защитната стена. Затворете другите редактори. Повторете инсталацията за нов ПИН.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Локалният HTTP не е шифрован. Не споделяйте настройки или записи. За деинсталиране затворете Arcae и премахнете преките пътища, правилата и папката му. Запазете данните на SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Неофициална променена версия

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Подкрепете оригинала](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
