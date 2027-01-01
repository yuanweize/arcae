# Arcae for Windows x64. Run in a normal PowerShell console.
[CmdletBinding()]
param([string]$Root = "$env:LOCALAPPDATA\Arcae", [switch]$StageOnly)
$ErrorActionPreference = 'Stop'
if ($env:OS -ne 'Windows_NT' -or ![Environment]::Is64BitOperatingSystem) { throw 'Windows x64 required' }
if (-not [IO.Path]::IsPathRooted($Root)) { throw 'Use an absolute installation path' }
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
$version = 'v0.1.0'
$expected = 'bb48c5306afd44dce671a2d7aac8ccea68c002d1fe39cd9ec432f193d8bf7fcf'
New-Item -ItemType Directory -Force -Path $Root | Out-Null
$Root = (Get-Item -LiteralPath $Root).FullName
$exe = Join-Path $Root "arcae-$version.exe"
$launcher = Join-Path $Root 'Start Arcae.lnk'
$startup = Join-Path ([Environment]::GetFolderPath('Startup')) 'Arcae.lnk'
function Receive-CheckedFile($Url,$File,$Sha) {
    if ($Sha -notmatch '^[0-9a-f]{64}$') { throw 'No valid SHA-256 digest' }
    if ((Test-Path -LiteralPath $File) -and (Get-FileHash -LiteralPath $File).Hash -eq $Sha) { return }
    $tmp = "$File.$([guid]::NewGuid()).download"
    try {
        Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $tmp
        if ((Get-FileHash -LiteralPath $tmp).Hash -ne $Sha) { throw 'SHA-256 mismatch' }
        Move-Item -LiteralPath $tmp -Destination $File -Force
    } finally { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp } }
}
Write-Host "Arcae $version | Checking gateway and official upstream package"
Receive-CheckedFile "https://github.com/yuanweize/arcae/releases/download/$version/arcae-win-x64.exe" $exe $expected
Receive-CheckedFile "https://github.com/yuanweize/arcae/releases/download/$version/favicon.ico" "$Root\arcae.ico" "307520ab5778f49b0e35b7f578d8cef210fdfb01926c3f9ab96080bf77fcf7e3"
$app = Join-Path $Root 'engine\SaveGarage\app'
if (!(Test-Path "$app\engine\main.py") -or !(Test-Path "$app\python\python.exe")) {
    if (Test-Path "$Root\engine") { throw 'Incomplete installation. Preserve and rename the engine directory first.' }
    $release = Invoke-RestMethod 'https://api.github.com/repos/NotHGM/save-garage/releases/latest'
    $asset = @($release.assets | Where-Object { $_.name -match '^SaveGarage-[0-9.]+-windows-x64\.zip$' })
    if ($asset.Count -ne 1 -or $asset[0].browser_download_url -notlike 'https://github.com/NotHGM/save-garage/releases/download/*') { throw 'Unknown upstream package' }
    $zip = Join-Path $Root $asset[0].name
    Receive-CheckedFile $asset[0].browser_download_url $zip ($asset[0].digest -replace '^sha256:','')
    $stage = Join-Path $Root ([guid]::NewGuid().ToString())
    Expand-Archive -LiteralPath $zip -DestinationPath $stage
    foreach ($item in 'engine\main.py','python\python.exe','NOTICE','LICENSE') {
        if (!(Test-Path "$stage\SaveGarage\app\$item")) { throw "Missing $item in official ZIP" }
    }
    Move-Item -LiteralPath $stage -Destination "$Root\engine"
    Remove-Item -LiteralPath $zip
}
if ($StageOnly) { Write-Host "Verified files in $Root"; return }
if (Get-NetTCPConnection -LocalPort 7283 -State Listen -ErrorAction SilentlyContinue) { throw 'Close your active Save Garage session and quit its engine before setup.' }
Push-Location $Root
try {
    & $exe setup $app
    if ($LASTEXITCODE -ne 0) { throw 'Setup cancelled or failed' }
    $config = Get-Content config.json -Raw -Encoding UTF8 | ConvertFrom-Json
    Get-Process -Name 'arcae-v*' -ErrorAction SilentlyContinue | Where-Object {
        $_.Path -and (Split-Path $_.Path -Parent) -eq $Root
    } | Stop-Process
    $shell = New-Object -ComObject WScript.Shell
    $shortcut = $shell.CreateShortcut($launcher)
    $shortcut.TargetPath = "$env:SystemRoot\System32\wscript.exe"
    $shortcut.WorkingDirectory = $Root
    $shortcut.Arguments = '//B //Nologo "' + $Root + '\start.js"'
    $shortcut.IconLocation = "$Root\arcae.ico,0"
    $shortcut.Save()
    $scriptText = 'var s=new ActiveXObject("WScript.Shell");s.CurrentDirectory=new ActiveXObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName);s.Run(''".\\arcae-' + $version + '.exe"'',0,false);'
    Set-Content -LiteralPath "$Root\start.js" -Value $scriptText -Encoding ASCII
    if (Test-Path $startup) {
        if ($shell.CreateShortcut($startup).Arguments -notlike "*$Root\start.js*") { throw 'Startup shortcut belongs to another installation' }
        Remove-Item -LiteralPath $startup
    }
    if ($config.Auto) { Copy-Item $launcher $startup }
    if ($config.Mode -ne '1' -and (Read-Host 'Add scoped Windows Firewall rules? Requires UAC [y/N]') -eq 'y') {
        $rules = @()
        foreach ($binding in $config.Address.Split(',')) {
            $ip,$port = $binding.Split(':')
            if ($config.Mode -eq '4') { $local='Any'; $remote='Any' }
            elseif ($ip -match '^100\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7])\.') { $local=$ip; $remote='100.64.0.0/10' }
            else { $local=$ip; $remote='LocalSubnet' }
            $rules += "New-NetFirewallRule -DisplayName 'Arcae $version $ip' -Direction Inbound -Protocol TCP -Action Allow -Program '$($exe.Replace("'","''"))' -LocalAddress '$local' -RemoteAddress '$remote' -LocalPort $port -Profile Any -ErrorAction Stop"
        }
        $code = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes(($rules -join [Environment]::NewLine)))
        $process = Start-Process powershell.exe -ArgumentList "-NoProfile -EncodedCommand $code" -Verb RunAs -Wait -PassThru
        if ($process.ExitCode) { Write-Warning 'Check Windows Firewall settings.' }
    }
    Start-Process -FilePath $launcher
    Start-Sleep -Seconds 2
    $running = Get-Process -Name "arcae-$version" -ErrorAction SilentlyContinue | Where-Object Path -eq $exe
    if (!$running) { throw 'Launch failed. Check gateway.log and Windows Script Host availability.' }
    foreach ($address in $config.Address.Split(',')) {
        $url = if ($config.Mode -eq '4') { "https://$($config.Host)/" } else { "http://$address/" }
        Write-Host "Open $url"
    }
    Write-Host "Manual start: $launcher"
    if ($config.Mode -ne '1') { Write-Host 'Check Windows Firewall. Allow only the selected app, addresses and port. See the networking guide.' }
} finally { Pop-Location }
