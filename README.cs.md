<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Čeština

**Otevřete editor ve Windows z telefonu nebo počítače.** Windows 10 / 11 x64 · Save Garage

[Jazyk · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Spárovat zařízení</th><th>02 · Save Garage · cs</th><th>03 · Xbox · cs</th></tr>
<tr><td width="33%"><img alt="Spárovat zařízení" src="docs/mobile-cs.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-cs.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-cs.png"></td></tr></table>

[Arcae · Čeština → Save Garage 1.70.0 · Demo (cs)](docs/showcase/README.md) Český překlad editoru je zatím návrh pro původní projekt.

[Galerie · 中文 / Čeština](press/README.md)

<details><summary>Úpravy vozidel · Save Garage / NotHGM · GIF</summary>

[![Úpravy vozidel](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Instalace

Ukončete Save Garage, zálohujte hry a zkontrolujte skript. Příkaz spusťte na PC v běžném PowerShellu.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language cs
```

## 2 · Režim přístupu

Pro telefon doma vyberte 2 a číslo aktivního adaptéru Wi-Fi nebo Ethernet. Mimo domov zvolte 3 a připojte obě zařízení k Tailscale. Volba 5 umožní obojí.

| # | Režim přístupu | Otevřít |
|---|---|---|
| 1 | Pouze tento počítač | `http://127.0.0.1:8787` |
| 2 | Domácí síť | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Veřejné HTTPS | `https://<DNS>:8443` |
| 5 | Domácí síť + Tailscale | 2 + 3 |

> ⚠️ Veřejný přístup umožní plné ovládání editoru. Pokračujte zadáním HTTPS. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN nebo heslo

Zadejte vlastní PIN dvakrát nebo vygenerujte heslo a uložte si ho. Potvrďte automatické spuštění a pravidla firewallu podle potřeby.

- Vygenerovat náhodné trvalé heslo? `y` → Heslo si bezpečně uložte · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Spouštět po přihlášení do Windows? `y` ✓ / `n` ✗
- Přidat pravidla brány firewall? Je nutné schválení správce. `y` ✓ / `n` ✗

![Instalace](docs/terminal-cs.png)

## 4 · Spárovat zařízení

Otevřete uvedenou adresu v prohlížeči telefonu. První připojení spustí editor. PC musí zůstat vzhůru. K Xboxu se přihlaste zvlášť ve Windows.

- Jazyk → **Čeština** → PIN nebo heslo → **Připojit**
- Ruční spuštění → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Spárovat zařízení · Cookie 12 h
- 429 → Příliš mnoho pokusů. Počkejte 15 minut.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Při potížích ověřte podsíť, IP adresu a firewall. Ukončete další instanci editoru. Pro změnu hesla spusťte instalaci znovu.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Místní HTTP není šifrované. Nesdílejte konfiguraci ani uložené hry. Při odinstalaci ukončete Arcae, odstraňte zástupce, pravidla a složku Arcae. Ponechte data SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Neoficiální upravená verze

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Podpořit autory](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
