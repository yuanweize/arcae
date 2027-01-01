<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Українська

**Відкрийте редактор Windows із телефона або комп’ютера.** Windows 10 / 11 x64 · Save Garage

[Мова · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Підключити пристрій</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Підключити пристрій" src="docs/mobile-uk.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Українська → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Галерея · 中文 / Čeština](press/README.md)

<details><summary>Редактор автомобілів · Save Garage / NotHGM · GIF</summary>

[![Редактор автомобілів](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Встановлення

Закрийте Save Garage, створіть резервну копію збережень і перевірте скрипт. Виконайте команду у звичайному вікні PowerShell на ПК.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language uk
```

## 2 · Режим доступу

Удома виберіть 2 і номер активного адаптера Wi-Fi або Ethernet. Поза домом виберіть 3 з Tailscale на обох пристроях. Варіант 5 поєднує обидва режими.

| # | Режим доступу | Відкрити |
|---|---|---|
| 1 | Лише цей комп’ютер | `http://127.0.0.1:8787` |
| 2 | Домашня мережа | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Публічний HTTPS | `https://<DNS>:8443` |
| 5 | Домашня мережа + Tailscale | 2 + 3 |

> ⚠️ Публічний доступ дає повний контроль над редактором. Введіть HTTPS для продовження. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN-код або пароль

Двічі введіть PIN або збережіть згенерований пароль. Виберіть автозапуск і правила брандмауера.

- Створити постійний випадковий пароль? `y` → Збережіть пароль у надійному місці · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Запускати під час входу у Windows? `y` ✓ / `n` ✗
- Додати правила брандмауера Windows? Потрібна згода адміністратора. `y` ✓ / `n` ✗

![Встановлення](docs/terminal-uk.png)

## 4 · Підключити пристрій

Відкрийте вказану адресу на телефоні. Перше підключення запускає редактор. Не переводьте ПК у режим сну. Окремо увійдіть у застосунок Xbox.

- Мова → **Українська** → PIN-код або пароль → **Підключити**
- Ручний запуск → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Підключити пристрій · Cookie 12 h
- 429 → Забагато спроб. Зачекайте 15 хвилин.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Перевірте підмережу, IP і брандмауер. Закрийте інші копії редактора. Для зміни пароля повторіть встановлення.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Локальний HTTP не шифрується. Не поширюйте конфігурацію чи збереження. Для видалення закрийте Arcae, видаліть його ярлики, правила й папку. Залиште дані SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Неофіційна модифікація

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Підтримати авторів](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
