<img src="web/arcae.svg" width="64" alt="Arcae">

# Arcae · Türkçe

**Windows düzenleyicisini telefon veya bilgisayardan açın.** Windows 10 / 11 x64 · Save Garage

[Dil · 30](LANGUAGES.md) · [English](README.md) · [简体中文](README.zh-CN.md) · [GitHub Releases](https://github.com/yuanweize/arcae/releases/latest)

## 1 · Kurulum

Save Garage’ı kapatın, kayıtlarınızı yedekleyin ve betiği inceleyin. Komutu normal PowerShell penceresinde çalıştırın.

[install.ps1](install.ps1) · [SHA-256](https://github.com/yuanweize/arcae/releases/latest)

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language tr
```

## 2 · Erişim modu

Evde 2 ve etkin Wi-Fi veya Ethernet bağdaştırıcısının numarasını seçin. Dışarıda iki cihazda da Tailscale ile 3’ü kullanın. 5 ikisini birleştirir.

| # | Erişim modu | Aç |
|---|---|---|
| 1 | Yalnız bu bilgisayar | `http://127.0.0.1:8787` |
| 2 | Ev ağı | `http://<LAN-IP>:8787` |
| 3 | Tailscale | `http://<Tailscale-IP>:8787` |
| 4 | Genel HTTPS | `https://<DNS>:8443` |
| 5 | Ev ağı + Tailscale | 2 + 3 |

> ⚠️ Genel erişim düzenleyicide tam denetim sağlar. Devam etmek için HTTPS yazın. DNS + TLS (fullchain.pem, privkey.pem) · 0.0.0.0:8443 · 🔑 ≥ 16

## 3 · PIN veya parola

PIN’i iki kez yazın veya oluşturulan parolayı saklayın. Otomatik başlatmayı ve güvenlik duvarı kurallarını seçin.

- Kalıcı rastgele parola oluşturulsun mu? `y` → Parolayı güvenli bir yerde saklayın · `n` → PIN (4–12) / 🔑 ≥ 16 · UTF-8 ≤ 128 B
- Windows oturumu açıldığında başlatılsın mı? `y` ✓ / `n` ✗
- Güvenlik duvarı kuralları eklensin mi? Yönetici izni gerekir. `y` ✓ / `n` ✗

<table><tr><td width="70%"><img alt="Kurulum" src="docs/terminal-en.png"></td><td><img alt="Cihazı eşleştir" src="docs/mobile-en.png"></td></tr></table>

## 4 · Cihazı eşleştir

Gösterilen adresi telefonda açın. İlk bağlantı düzenleyiciyi başlatır. Bilgisayar uyumamalıdır. Xbox uygulamasında ayrıca oturum açın.

- Dil → **Türkçe** → PIN veya parola → **Bağlan**
- Elle başlatma → `%LOCALAPPDATA%\Arcae\Start Arcae.lnk`
- 403 → Cihazı eşleştir · Cookie 12 h
- 429 → Çok fazla deneme. 15 dakika bekleyin.
- 503 → Save Garage · TCP 7283 · `gateway.log`

Alt ağı, IP’yi ve güvenlik duvarını kontrol edin. Diğer düzenleyicileri kapatın. PIN için kurulumu tekrarlayın.

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 5 · Windows · Arcae

Yerel HTTP şifrelenmez. Ayarları veya kayıtları paylaşmayın. Kaldırmak için Arcae’yi kapatıp kısayollarını, kurallarını ve klasörünü silin. SaveGarage verilerini koruyun.

- ⛔ `config.json` · Cookie · PIN · `privkey.pem`
- 🗑️ `shell:startup` → Arcae · Windows Firewall → Arcae · `%LOCALAPPDATA%\Arcae`
- 💾 `%LOCALAPPDATA%\SaveGarage`
- [GitHub Issues](https://github.com/yuanweize/arcae/issues) · [SECURITY](SECURITY.md) · [Build](docs/operations.md)

Arcae · Resmî olmayan değiştirilmiş sürüm

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [Özgün projeyi destekle](https://savegarage.dev/support)

[LICENSE](LICENSE) · [NOTICE](NOTICE)
