<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Русский

**Откройте редактор Windows с телефона или компьютера.** Windows 10 / 11 x64 · Save Garage

[Язык · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Подключить устройство</th><th>02 · Save Garage · ru</th><th>03 · Xbox · ru</th></tr>
<tr><td width="33%"><img alt="Подключить устройство" src="docs/mobile-ru.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-ru.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-ru.png"></td></tr></table>

[Arcae · Русский → Save Garage 1.70.0 · Demo (ru)](docs/showcase/README.md)

[Галерея · 中文 / Čeština](press/README.md)

<details><summary>Редактор автомобилей · Save Garage / NotHGM · GIF</summary>

[![Редактор автомобилей](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Установка

Закройте Save Garage, сделайте резервную копию сохранений и проверьте скрипт. Выполните команду в обычном окне PowerShell на компьютере.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language ru
```

## 2 · Режим доступа

Дома выберите 2 и номер активного адаптера Wi-Fi или Ethernet. Вне дома выберите 3 с Tailscale на обоих устройствах. Вариант 5 совмещает оба режима.

| # | Режим доступа | Открыть |
|---|---|---|
| 1 | Только этот компьютер | `http://127.0.0.1:8787` |
| 2 | Домашняя сеть | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Публичный HTTPS | `https://<DNS>:8443` |
| 5 | Домашняя сеть + Tailscale | 2 + 3 |

> ⚠️ Публичный доступ даёт полный контроль над редактором. Введите HTTPS для продолжения. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · ПИН-код или пароль

Дважды введите ПИН-код или сохраните созданный пароль. Выберите автозапуск и правила брандмауэра.

- Создать постоянный случайный пароль? `y` → Сохраните пароль в безопасном месте · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Запускать при входе в Windows? `y` ✓ / `n` ✗
- Добавить правила брандмауэра Windows? Нужны права администратора. `y` ✓ / `n` ✗

![Установка](docs/terminal-ru.png)

## 4 · Подключить устройство

Откройте указанный адрес на телефоне. Первое подключение запускает редактор. Не переводите компьютер в спящий режим. Отдельно войдите в приложение Xbox.

- Язык → **Русский** → ПИН-код или пароль → **Подключить**
- Ручной запуск → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Подключить устройство · Cookie 12 h
- 429 → Слишком много попыток. Подождите 15 минут.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Проверьте подсеть, IP и брандмауэр. Закройте другие экземпляры редактора. Чтобы изменить пароль, повторите установку.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Локальный HTTP не зашифрован. Не публикуйте конфигурацию и сохранения. Для удаления закройте Arcae, удалите его ярлыки, правила и папку. Сохраните данные SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Неофициальная модификация

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Поддержать авторов](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
