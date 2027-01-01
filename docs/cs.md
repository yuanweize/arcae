# Arcae pro Windows

Zavřete editor a v běžném PowerShellu na Windows 10 nebo 11 x64 spusťte po kontrole [instalačního skriptu](../install.ps1) tento příkaz.

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/yuanweize/arcae/arcae/install.ps1)))
```

Vyberte režim 1 pro místní počítač, 2 pro domácí síť, 3 pro Tailscale, 4 pro veřejné HTTPS nebo 5 pro domácí síť i Tailscale. Pro přístup mimo domov doporučujeme Tailscale. V domácí síti není HTTP šifrované. Veřejný režim vyžaduje doménu, certifikát, soukromý klíč a heslo o délce alespoň 16 znaků.

Nastavte si PIN nebo si nechte vygenerovat náhodné heslo. Zvolte automatické spouštění po přihlášení do Windows a otevřete zobrazenou adresu. Pro ruční spuštění použijte zástupce Start Arcae.lnk ve složce %LOCALAPPDATA%\Arcae. Před úpravami zálohujte uložené hry a nikdy nesdílejte soubor config.json.
