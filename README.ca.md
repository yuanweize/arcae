<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Català

**Obre l’editor de Windows des del mòbil o l’ordinador.** Windows 10 / 11 x64 · Save Garage

[Idioma · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Vincula el dispositiu</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Vincula el dispositiu" src="docs/mobile-ca.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Català → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galeria · 中文 / Čeština](press/README.md)

<details><summary>Editor de cotxes · Save Garage / NotHGM · GIF</summary>

[![Editor de cotxes](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Instal·lació

Tanca Save Garage, fes una còpia de les partides i revisa l’script. Executa l’ordre en una finestra normal del PowerShell.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language ca
```

## 2 · Mode d’accés

A casa tria 2 i el número de l’adaptador Wi-Fi o Ethernet actiu. Fora de casa tria 3 amb Tailscale als dos dispositius. El 5 combina tots dos modes.

| # | Mode d’accés | Obre |
|---|---|---|
| 1 | Només aquest ordinador | `http://127.0.0.1:8787` |
| 2 | Xarxa domèstica | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | HTTPS públic | `https://<DNS>:8443` |
| 5 | Xarxa domèstica + Tailscale | 2 + 3 |

> ⚠️ L’accés públic permet controlar tot l’editor. Escriu HTTPS per continuar. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN o contrasenya

Escriu el PIN dos cops o desa la contrasenya generada. Tria l’inici automàtic i les regles del tallafoc.

- Vols generar una contrasenya fixa aleatòria? `y` → Desa la contrasenya en un lloc segur · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Iniciar en entrar al Windows? `y` ✓ / `n` ✗
- Afegir regles al tallafoc? Cal permís d’administrador. `y` ✓ / `n` ✗

![Instal·lació](docs/terminal-ca.png)

## 4 · Vincula el dispositiu

Obre l’adreça indicada al mòbil. La primera connexió inicia l’editor. Evita la suspensió de l’ordinador. Inicia sessió a Xbox per separat.

- Idioma → **Català** → PIN o contrasenya → **Connecta**
- Inici manual → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Vincula el dispositiu · Cookie 12 h
- 429 → Massa intents. Espera 15 minuts.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Comprova la subxarxa, la IP i el tallafoc. Tanca altres editors. Repeteix la instal·lació per canviar el PIN.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

L’HTTP local no està xifrat. No comparteixis la configuració ni les partides. Per desinstal·lar, tanca Arcae i elimina’n les dreceres, les regles i la carpeta. Conserva les dades de SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Versió modificada no oficial

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Dona suport al projecte original](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
