<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Italiano

**Apri l’editor Windows dal telefono o dal computer.** Windows 10 / 11 x64 · Save Garage

[Lingua · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Associa dispositivo</th><th>02 · Save Garage · it</th><th>03 · Xbox · it</th></tr>
<tr><td width="33%"><img alt="Associa dispositivo" src="docs/mobile-it.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-it.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-it.png"></td></tr></table>

[Arcae · Italiano → Save Garage 1.70.0 · Demo (it)](docs/showcase/README.md)

[Galleria · 中文 / Čeština](press/README.md)

<details><summary>Modifica veicoli · Save Garage / NotHGM · GIF</summary>

[![Modifica veicoli](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Installazione

Chiudi Save Garage, salva una copia dei salvataggi e controlla lo script. Esegui il comando sul PC in PowerShell senza privilegi elevati.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language it
```

## 2 · Modalità di accesso

A casa scegli 2 e il numero della scheda Wi-Fi o Ethernet attiva. Fuori casa scegli 3 con Tailscale su entrambi i dispositivi. 5 combina le due modalità.

| # | Modalità di accesso | Apri |
|---|---|---|
| 1 | Solo questo PC | `http://127.0.0.1:8787` |
| 2 | Rete domestica | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | HTTPS pubblico | `https://<DNS>:8443` |
| 5 | Rete domestica + Tailscale | 2 + 3 |

> ⚠️ L’accesso pubblico consente il controllo completo dell’editor. Digita HTTPS per continuare. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN o password

Digita due volte il PIN o conserva la password generata. Scegli se attivare avvio automatico e regole del firewall.

- Generare una password casuale permanente? `y` → Conserva la password in un luogo sicuro · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Avviare all’accesso a Windows? `y` ✓ / `n` ✗
- Aggiungere regole a Windows Firewall? Serve l’autorizzazione di un amministratore. `y` ✓ / `n` ✗

![Installazione](docs/terminal-it.png)

## 4 · Associa dispositivo

Apri sul telefono l’indirizzo visualizzato. La prima connessione avvia l’editor. Evita che il PC vada in sospensione. Accedi separatamente all’app Xbox.

- Lingua → **Italiano** → PIN o password → **Connetti**
- Avvio manuale → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Associa dispositivo · Cookie 12 h
- 429 → Troppi tentativi. Attendi 15 minuti.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Controlla sottorete, IP e firewall. Chiudi le altre istanze dell’editor. Ripeti l’installazione per cambiare il PIN.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

HTTP locale non è cifrato. Non condividere configurazione o salvataggi. Per disinstallare, chiudi Arcae e rimuovi collegamenti, regole e cartella Arcae. Conserva i dati di SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Versione modificata non ufficiale

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Sostieni il progetto originale](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
