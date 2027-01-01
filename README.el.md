<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Ελληνικά

**Ανοίξτε τον επεξεργαστή Windows από κινητό ή υπολογιστή.** Windows 10 / 11 x64 · Save Garage

[Γλώσσα · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

<table><tr><th>01 · Σύζευξη συσκευής</th><th>02 · Save Garage · en</th><th>03 · Xbox · en</th></tr>
<tr><td width="33%"><img alt="Σύζευξη συσκευής" src="docs/mobile-el.png"></td><td width="33%"><img alt="Save Garage" src="docs/showcase/console-en.png"></td><td width="33%"><img alt="Xbox" src="docs/showcase/xbox-en.png"></td></tr></table>

[Arcae · Ελληνικά → Save Garage 1.70.0 · Demo (en)](docs/showcase/README.md)

[Συλλογή · 中文 / Čeština](press/README.md)

<details><summary>Επεξεργασία οχημάτων · Save Garage / NotHGM · GIF</summary>

[![Επεξεργασία οχημάτων](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 1 · Εγκατάσταση

Κλείστε το Save Garage, κρατήστε αντίγραφο των αποθηκεύσεων και ελέγξτε το σενάριο. Εκτελέστε την εντολή σε απλό παράθυρο PowerShell.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language el
```

## 2 · Τρόπος πρόσβασης

Στο σπίτι επιλέξτε 2 και τον αριθμό του ενεργού προσαρμογέα δικτύου. Εκτός σπιτιού επιλέξτε 3 με Tailscale και στις δύο συσκευές. Το 5 συνδυάζει τις επιλογές.

| # | Τρόπος πρόσβασης | Άνοιγμα |
|---|---|---|
| 1 | Μόνο αυτός ο υπολογιστής | `http://127.0.0.1:8787` |
| 2 | Οικιακό δίκτυο | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Δημόσιο HTTPS | `https://<DNS>:8443` |
| 5 | Οικιακό δίκτυο + Tailscale | 2 + 3 |

> ⚠️ Η δημόσια πρόσβαση παρέχει πλήρη έλεγχο. Πληκτρολογήστε HTTPS για συνέχεια. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN ή κωδικός

Δώστε το PIN δύο φορές ή φυλάξτε τον αυτόματο κωδικό. Επιλέξτε αυτόματη εκκίνηση και κανόνες τείχους προστασίας.

- Δημιουργία μόνιμου τυχαίου κωδικού; `y` → Φυλάξτε τον κωδικό με ασφάλεια · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Εκκίνηση κατά τη σύνδεση στα Windows; `y` ✓ / `n` ✗
- Προσθήκη κανόνων τείχους προστασίας; Απαιτείται έγκριση διαχειριστή. `y` ✓ / `n` ✗

![Εγκατάσταση](docs/terminal-el.png)

## 4 · Σύζευξη συσκευής

Ανοίξτε τη διεύθυνση στο κινητό. Η πρώτη σύνδεση ξεκινά τον επεξεργαστή. Κρατήστε τον υπολογιστή ενεργό. Συνδεθείτε χωριστά στην εφαρμογή Xbox.

- Γλώσσα → **Ελληνικά** → PIN ή κωδικός → **Σύνδεση**
- Μη αυτόματη εκκίνηση → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Σύζευξη συσκευής · Cookie 12 h
- 429 → Πολλές προσπάθειες. Περιμένετε 15 λεπτά.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Ελέγξτε υποδίκτυο, IP και τείχος προστασίας. Κλείστε άλλες εκδόσεις του επεξεργαστή. Επαναλάβετε την εγκατάσταση για νέο PIN.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Το τοπικό HTTP δεν κρυπτογραφείται. Μην κοινοποιείτε ρυθμίσεις ή αποθηκεύσεις. Για απεγκατάσταση κλείστε το Arcae και αφαιρέστε συντομεύσεις, κανόνες και φάκελο Arcae. Κρατήστε τα δεδομένα SaveGarage.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Ανεπίσημη τροποποιημένη έκδοση

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Υποστήριξη αρχικού έργου](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
