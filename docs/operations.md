# Maintenance

The editor archive is fetched from NotHGM and checked against the GitHub asset digest. Arcae binaries are unsigned. The SHA-256 values in install.ps1 check downloads against the selected script. Review that script and pin a reviewed commit for unattended deployment. The checks do not protect you if the publishing account itself is compromised.

## Build and test

Use the Go version in go.mod. Run from the arcae branch.

```sh
go mod verify
go vet ./...
go test -v ./...
GOOS=windows GOARCH=amd64 go build -buildvcs=false -trimpath -ldflags="-s -w" -o arcae-win-x64.exe .
```

The embedded interface has no runtime npm dependency. To stage the installer without creating a shortcut, changing firewall rules or launching an editor, run in a checked-out copy on Windows.

```powershell
.\install.ps1 -StageOnly -Root "$env:TEMP\Arcae smoke"
```

To capture your own pairing screens, use a browser profile that has never paired. The following commands run from a development machine with Node.js. Do not capture a signed-in editor.

```sh
npx playwright install chromium
npx playwright screenshot --viewport-size="1280,840" http://127.0.0.1:8787/ desktop.png
npx playwright screenshot --viewport-size="390,812" http://127.0.0.1:8787/ mobile.png
```

## Upgrade and rollback

Close the editor before rerunning install.ps1. The installer reuses an existing official engine. Use its built-in updater for signed engine releases. To revert Arcae, stop the gateway, restore your protected local configuration backup and launch the previously reviewed binary. Never attach backups to an issue. The main mirror never deploys code to your device. Check the Actions tab for failed syncs. Upstream workflow changes may require maintainer review.

## Remove

Exit the editor and stop the Arcae process in Task Manager. Delete only the Arcae shortcut in shell:startup and your Arcae installation directory after backing up anything you need. Remove inbound rules named Arcae in Windows Firewall, including any previous scopes when changing network modes. Keep the separate SaveGarage data directory, which holds your saves and backups.

## Translations and reproducible docs

The [language index](../LANGUAGES.md) links to the localized guides. The first menu accepts a number or code. Add `-Language cs` to skip it or `-Preview` to test without installation. Browser language selection is independent of the Windows setting. To change it, use the selector in the pairing header. The official editor has a separate language menu.

Translate one row in web/messages.txt and scripts/guides.txt. Preserve field order. The English and two Chinese long-form guides are maintained by hand. Run the following in the repository root before committing. Use UTF-8 for source strings. Keep the generated PowerShell file ASCII-safe for legacy console hosts.

```sh
python3 scripts/catalog.py
python3 scripts/guides.py
go test ./...
```
