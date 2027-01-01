<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Lietuvių

**Atverkite „Windows“ redaktorių telefone arba kompiuteryje.** Windows 10 / 11 x64 · Save Garage

[Kalba · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Susieti įrenginį</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Susieti įrenginį" src="docs/mobile-lt.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Lietuvių → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Galerija · 中文 / Čeština](press/README.md)

<details><summary>Automobilių redagavimas · Save Garage / NotHGM · GIF</summary>

[![Automobilių redagavimas](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Diegimas

Uždarykite Save Garage, sukurkite žaidimų įrašų kopiją ir patikrinkite scenarijų. Paleiskite komandą įprastame PowerShell lange.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language lt
```

## 2 · Prieigos būdas

Namuose rinkitės 2 ir aktyvaus tinklo adapterio numerį. Kelionėje rinkitės 3 su Tailscale abiejuose įrenginiuose. 5 sujungia abu režimus.

| # | Prieigos būdas | Atverti |
|---|---|---|
| 1 | Tik šis kompiuteris | `http://127.0.0.1:8787` |
| 2 | Namų tinklas | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Viešas HTTPS | `https://<DNS>:8443` |
| 5 | Namų tinklas + Tailscale | 2 + 3 |

> ⚠️ Vieša prieiga suteikia visišką valdymą. Įveskite HTTPS, kad tęstumėte. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN arba slaptažodis

Du kartus įveskite PIN arba išsaugokite sugeneruotą slaptažodį. Pasirinkite automatinį paleidimą ir užkardos taisykles.

- Sugeneruoti nuolatinį atsitiktinį slaptažodį? `y` → Saugiai išsaugokite slaptažodį · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Paleisti prisijungus prie „Windows“? `y` ✓ / `n` ✗
- Pridėti užkardos taisykles? Reikia administratoriaus leidimo. `y` ✓ / `n` ✗

![Diegimas](docs/terminal-lt.png)

## 4 · Susieti įrenginį

Atverkite adresą telefone. Pirmas ryšys paleidžia redaktorių. Kompiuteris turi likti aktyvus. Atskirai prisijunkite prie Xbox.

- Kalba → **Lietuvių** → PIN arba slaptažodis → **Prijungti**
- Rankinis paleidimas → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Susieti įrenginį · Cookie 12 h
- 429 → Per daug bandymų. Palaukite 15 minučių.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Patikrinkite potinklį, IP ir užkardą. Uždarykite kitus redaktorius. Norėdami pakeisti PIN, pakartokite diegimą.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Vietinis HTTP nešifruotas. Nesidalykite nuostatomis ar įrašais. Norėdami pašalinti, uždarykite Arcae ir pašalinkite jo nuorodas, taisykles bei aplanką. Išsaugokite SaveGarage duomenis.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Neoficiali pakeista versija

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Paremti pradinį projektą](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
