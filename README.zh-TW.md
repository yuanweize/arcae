<p align="center"><img src="web/arcae.svg" width="82" alt="Arcae"></p>

# Arcae 繁體中文使用指南

**讓家裡的 Windows 電腦執行 Save Garage，用手機、平板或 Mac 瀏覽器管理存檔。** 電腦端安裝一次，其他裝置只需要瀏覽器。在家可以直接連區域網路，出門建議走 Tailscale。

[English](README.md) · [简体中文](README.zh-CN.md) · [全部語言](LANGUAGES.md) · [下載與校驗](https://github.com/yuanweize/arcae/releases/latest) · [反饋問題](https://github.com/yuanweize/arcae/issues)

<table><tr><td width="33%"><img src="docs/mobile-zh-TW.png" alt="mobile"></td><td width="33%"><img src="docs/showcase/console-zh-TW.png" alt="console"></td><td width="33%"><img src="docs/showcase/xbox-zh-TW.png" alt="xbox"></td></tr></table>

手機瀏覽器配對 → 選擇主機 → 進入 Xbox 雲端存檔頁面。後兩張為示範資料下的編輯器畫面，未連接個人帳號。 [Screenshots](docs/showcase/README.md)

[實拍與宣傳素材 · 中文 / Čeština](press/README.md)

<details><summary>上游示範 · 修改車漆、輪圈和外觀 · Save Garage / NotHGM · GIF</summary>

[![上游示範 · 修改車漆、輪圈和外觀](https://raw.githubusercontent.com/NotHGM/save-garage/4113549e9ddccd00e7b3485b0cc9c280ce18aa3a/assets/screens/garage-car-editor-studio.gif)](https://github.com/NotHGM/save-garage#readme)

</details>

## 我該選哪一種？

| 你的使用場景 | 安裝時輸入 | 之後打開甚麼 |
|---|---:|---|
| 只在 Windows 本機試用 | 1 | http://127.0.0.1:8787 |
| 手機和電腦都在家裡 | 2 | 安裝完成時顯示的區域網路位址 |
| 手機用流量，或在外地訪問 | 3 | Windows 的 Tailscale 位址，帶 8787 連接埠 |
| 已經有網域名稱、憑證、獨立裝置和訪問控制 | 4 | https://你的網域名稱:8443 |
| 在家用 Wi-Fi，外出走 Tailscale | 5 | 保存兩個書簽，按網路切換 |

**第一次用，想直接在手機上打開，選 2。** 預設的 1 只允許電腦自己訪問。手機上的 127.0.0.1 指向手機自身。

## 安裝前準備

- 準備一台 Windows 10 或 11 的 x64 電腦，安裝時需要能訪問 GitHub。手機、Mac 和 Xbox 都不需要執行安裝命令。
- 保存正在編輯的內容，退出原來的 Save Garage 和其他佔用 7283 連接埠的程式。請勿在雲同步或寫回存檔時強制結束進程。
- 首次使用前備份存檔。Arcae 使用當前 Windows 使用者的編輯器資料，配對成功的人可能修改同一份存檔。只給可信的人使用。
- 無需另外安裝 Go、Python 或 Node.js。選 3 或 5 時，先在電腦和手機上裝好 Tailscale，並確認雙方可以互訪。
- Arcae 是社區項目。Windows 閘道器程式未簽名，請先查看[安裝腳本](install.ps1)和發佈頁的 SHA256SUMS.txt。遇到攔截請先核對來源和校驗值，不要關閉安全軟體。

## 第一步 · 在 Windows 上安裝

從開始菜單打開 **Windows PowerShell**，建議使用 Windows Terminal。普通使用者權限即可。複製下面整行，粘貼後按 Enter 。它會從本倉庫下載並執行安裝器。

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1))) -Language zh-TW
```

這條命令直接用繁體中文。去掉末尾的 `-Language zh-TW` 會先顯示語言菜單，可以輸入序號、語言代碼，或按 Enter 接受系統語言。只想預覽語言時，在命令末尾加 `-Preview`，不會安裝程式。

安裝器先下載並校驗 Arcae，再從官方發佈頁取得 Windows 便攜版。解壓可能需要一會兒，請保持窗口打開。

![安裝嚮導示例，使用真實終端輸出排版](docs/terminal-zh-TW.png)

如果 GitHub 暫時限制查詢或服務異常，安裝程式會提示並下載已驗證的官方 v1.70.0。驗證失敗仍會停止。安裝完成後可在編輯器內檢查更新。

## 第二步 · 跟著嚮導設置

以**手機連接家裡的 Windows 電腦**為例：

1. **訪問方式** 輸入 `2`。如果看到多張網路介面卡，選正在連接家庭網路的 WLAN 或以太網。輸入網路介面卡前的序號即可。不要選虛擬機、Docker 或閒置網路介面卡。
2. **固定密碼** 輸入 `y` 自動生成，立即保存到密碼管理員。輸入 `n` 自己設置，再輸一次確認。輸入時屏幕不回顯，這是正常現象。內網允許 4–12 位數字或至少 16 個字元的密碼，建議使用隨機密碼。密碼不會每次啓動都變化。
3. **登入後自動啓動** 輸入 `y`，以後登入 Windows 後閘道器會在後台待命。選 `n` 也會在本次安裝後立即啓動。下次登入要自己打開捷徑。
4. **防火牆** 選 `y` 會請求管理員權限建立入站規則。只在確認程式路徑、網路範圍和連接埠無誤時批准。選 `n` 則保留現有規則，其他裝置可能暫時無法訪問。
5. **記下位址** 假設電腦位址是 `192.168.1.23`，手機應打開 `http://192.168.1.23:8787/`。請換成你窗口裡顯示的真實位址。記得保留 http 和連接埠號。

## 第三步 · 打開手機瀏覽器

![Arcae](docs/desktop-zh-TW.png)

1. 手機連到同一家庭網路。在 Safari 或 Chrome 位址欄輸入上一步的網址，右上角可以切換語言。
2. 輸入你設置的配對碼或密碼，點「連接」。首次訪問會啓動 Windows 編輯器，通常要等幾秒。看到主機選擇界面就說明配對成功了。
3. 使用 Xbox 時，先在 Windows 的 Xbox 應用登入正確帳號，在主機上退出遊戲並等待雲同步。再在瀏覽器中選擇 Xbox Series X|S。**配對碼不能替代微軟帳號登入。**
4. 下載後先核對游戲、存檔時間和槽位，保留原始備份。修改完成後再確認是否寫回。不要讓兩台裝置同時編輯或上傳同一個存檔。
5. 可以把位址加入書簽或添加到手機主屏幕。退出頁面約十分鐘且無執行任務時，官方編輯器可自動退出，閘道器仍待命。Windows 睡眠、關機或注銷後無法隨時訪問。

## 外出、隱私與公網

家庭網路上的 HTTP 沒有傳輸加密。不要在酒店、校園、訪客網路或共享 Wi-Fi 上直接使用。外出時選擇 3 或 5，手機打開 Tailscale，再訪問 Windows 的 Tailscale 位址。在 Tailscale 中限制允許訪問的裝置。

模式 4 對所有 IPv4 網路介面卡監聽 8443。需要你自己管理 DNS、路由、受信任的憑證鏈、私密金鑰和續期。嚮導要求輸入網域名稱、憑證和私密金鑰的 PEM 檔案路徑，輸入 HTTPS 明確確認，密碼至少 16 個字元，最多 128 個 UTF-8 位元組。僅建議有獨立主機和額外訪問控制的使用者使用。不要把內網 HTTP 連接埠或 7283 直接映射到公網。

## 日常管理與故障排查

按 Win + R 輸入 `%LOCALAPPDATA%\Arcae`，可以找到以下檔案。

| 檔案 | 用途 |
|---|---|
| `Start Arcae.lnk` | 手動啓動，資源管理器可能隱藏擴展名。已經執行時不要重復打開 |
| `gateway.log` | 查看監聽位址、連接埠佔用、配對失敗和啓動錯誤 |
| `config.json` | 本地設定，含後台令牌。不要上傳到 GitHub、群聊或工單 |
| `engine` | 官方編輯器程式。存檔和備份另存於 `%LOCALAPPDATA%\SaveGarage` |

| 現象 | 建議按順序檢查 |
|---|---|
| 安裝命令報錯 | 確認使用 PowerShell、整行複製無換行、GitHub 可訪問。校驗不通過時停止使用該下載 |
| 手機打不開 | 檢查電腦沒有休眠，選的是 2 或 5，雙方在同一子網。檢查訪客隔離、防火牆和電腦 IP 是否變化 |
| 本機能開，手機打不開 | 排除 127.0.0.1，檢查瀏覽器是否強制把 http 改成 https，切換到正確的網路位址 |
| 提示配對碼錯誤 | 確認輸入的是 Arcae 密碼。連續失敗被限流後等待 15 分鐘。忘記密碼可退出編輯器後重新執行安裝命令 |
| 登入後返回 403 | 從根位址重新進入，允許瀏覽器保存本站 Cookie。會話最長 12 小時，重啓閘道器後要重新配對 |
| 返回 503 或一直連接中 | 檢查 7283 是否被另一套編輯器佔用，再看記錄。不要同時執行獨立版和閘道器版 |
| 看不到雲端存檔 | 先檢查 Windows Xbox 應用登入狀態、雲同步和選中的帳號。部分操作仍需在電腦本機完成 |
| 重啓後不能用 | 先登入 Windows，確認是否選擇自動啓動。檢查 `shell:startup` 捷徑和 Windows Script Host |

以下命令只讀取狀態。分享輸出前請遮住私人位址、使用者名和路徑。

```powershell
Get-NetTCPConnection -State Listen -LocalPort 7283,8787,8443 -ErrorAction SilentlyContinue
Get-Content "$env:LOCALAPPDATA\Arcae\gateway.log" -Tail 30
```

## 修改設置、更新與卸載

- **改密碼、換網路介面卡或切換啓動方式** 先退出編輯器，再執行安裝命令，重新選擇全部設置。無需手動編輯設定。變更網路範圍後清理不再使用的舊防火牆規則。
- **更新** 安裝器會復用已安裝的官方編輯器。編輯器用內置更新功能，Arcae 閘道器需重新執行安裝器。倉庫的 main 分支每六小時嘗試同步上游源碼，不會自動替換你的程式。
- **回退** 保存好本地設定備份，停止閘道器，使用之前已核驗的發佈版與對應設定。設定備份同樣包含敏感內容。
- **卸載** 先退出編輯器，再在任務管理器中結束 Arcae。刪除 `shell:startup` 中的 Arcae 捷徑、Arcae 防火牆入站規則和安裝目錄。**不要刪除 SaveGarage 資料目錄**，其中可能有你唯一的存檔備份。
- **反饋** 請附上 Windows 版本、Arcae 和編輯器版本、訪問模式、瀏覽器、錯誤碼和復現步驟。不要提交存檔、Cookie、設定檔案、私密金鑰或密碼。

## 項目說明

本項目為非官方修改版，由獨立閘道器啓動未改動的官方編輯器。上游作者不負責本項目的審核和技術支持。界面語言設置僅適用於 Arcae，編輯器內部語言由上游提供。

Based on Save Garage by NotHGM (https://github.com/NotHGM/save-garage) · [支持原作者](https://savegarage.dev/support)

[許可證](LICENSE) · [附加條款與素材說明](NOTICE) · [構建與運維](docs/operations.md) · [安全說明](SECURITY.md)
