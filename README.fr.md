<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Français

**Ouvrez l’éditeur Windows depuis votre téléphone ou votre ordinateur.** Windows 10 / 11 x64 · Save Garage

[Langue · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Associer cet appareil</th><th>02 · Save Garage · fr</th><th>03 · Xbox · fr</th></tr>
<tr><td width="33%"><img alt="Associer cet appareil" src="docs/mobile-fr.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-fr.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-fr.png"></td></tr></table>

[Arcae · Français → Save Garage 1.70.0 · Demo (fr)](docs/showcase/README.md)

[Galerie · 中文 / Čeština](press/README.md)

<details><summary>Éditeur de véhicules · Save Garage / NotHGM · GIF</summary>

[![Éditeur de véhicules](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Installation

Fermez Save Garage, sauvegardez vos parties et vérifiez le script. Lancez la commande sur le PC dans PowerShell sans élévation.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language fr
```

## 2 · Mode d’accès

À domicile, choisissez 2 puis le numéro de la carte Wi-Fi ou Ethernet active. En déplacement, choisissez 3 avec Tailscale sur les deux appareils. 5 combine les deux.

| # | Mode d’accès | Ouvrir |
|---|---|---|
| 1 | Ce PC uniquement | `http://127.0.0.1:8787` |
| 2 | Réseau domestique | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | HTTPS public | `https://<DNS>:8443` |
| 5 | Réseau domestique + Tailscale | 2 + 3 |

> ⚠️ L’accès public donne le contrôle total de l’éditeur. Tapez HTTPS pour continuer. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · Code PIN ou phrase secrète

Saisissez deux fois votre code ou conservez le mot de passe généré. Choisissez le démarrage automatique et les règles du pare-feu selon vos besoins.

- Générer une phrase secrète aléatoire permanente ? `y` → Conservez ce secret en lieu sûr · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Démarrer à l’ouverture de session Windows ? `y` ✓ / `n` ✗
- Ajouter des règles au pare-feu Windows ? Autorisation administrateur requise. `y` ✓ / `n` ✗

![Installation](docs/terminal-fr.png)

## 4 · Associer cet appareil

Ouvrez l’adresse affichée sur le téléphone. La première connexion lance l’éditeur. Gardez le PC éveillé. Connectez-vous séparément à l’application Xbox.

- Langue → **Français** → Code PIN ou phrase secrète → **Connexion**
- Démarrage manuel → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Associer cet appareil · Cookie 12 h
- 429 → Trop de tentatives. Patientez 15 minutes.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Vérifiez le sous-réseau, l’adresse IP et le pare-feu. Fermez toute autre instance de l’éditeur. Relancez l’installation pour changer le code.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Le HTTP local est en clair. Ne partagez ni configuration ni sauvegardes. Pour désinstaller, quittez Arcae et supprimez ses raccourcis, ses règles et son dossier. Gardez les données SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Version modifiée non officielle

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Soutenir le projet original](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
