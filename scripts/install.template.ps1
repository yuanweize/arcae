# Arcae for Windows x64. Run in a normal PowerShell console.
[CmdletBinding()]
param([string]$Root = "$env:LOCALAPPDATA\Arcae", [switch]$StageOnly, [string]$Language, [switch]$Preview)
$ErrorActionPreference = 'Stop'
# Generated from web/messages.txt. Keep this script ASCII-safe for Windows PowerShell.
$catalog = @'
@@CATALOG@@
'@ | ConvertFrom-Json
$codes = @($catalog.PSObject.Properties.Name)
$default = (Get-UICulture).Name
if ($default -match '^zh-(TW|HK|MO|Hant)') { $default='zh-TW' }
elseif ($default -like 'zh*') { $default='zh-CN' }
elseif ($default -like 'no*' -or $default -like 'nn*') { $default='nb' }
else { $default = $default.Split('-')[0] }
if ($default -notin $codes) { $default='en' }
if ($Language -eq 'zh') { $Language='zh-CN' }
if ($Language -and $Language -notin $codes) { throw "Language: $($codes -join ', ')" }
if (!$Language -and !$StageOnly) {
    Write-Host "ARCAE   /   Language   /   $($catalog.'zh-CN'.name)"
    for ($i=0; $i -lt $codes.Count; $i+=2) {
        $row = for ($j=$i; $j -lt [Math]::Min($i+2,$codes.Count); $j++) {
            '{0,2}  {1,-8} {2,-19}' -f ($j+1),$codes[$j],$catalog.($codes[$j]).name
        }
        Write-Host ($row -join ' ')
    }
    do {
        $answer = (Read-Host "Language [$default]").Trim()
        if (!$answer) { $Language=$default }
        elseif ($answer -in $codes) { $Language=$answer }
        elseif ($answer -match '^\d{1,2}$' -and [int]$answer -ge 1 -and [int]$answer -le $codes.Count) { $Language=$codes[([int]$answer-1)] }
    } until ($Language)
}
if (!$Language) { $Language=$default }
$Language = @($codes | Where-Object { $_ -eq $Language })[0]
$ui = $catalog.$Language
function Message([string]$key,[string]$fallback) {
    if ($ui.$key) { return $ui.$key }
    return $fallback
}
Write-Host "Arcae | $($ui.setup) | $($ui.name)"
if ($Preview) { return }
if ($env:OS -ne 'Windows_NT' -or ![Environment]::Is64BitOperatingSystem) { throw (Message e0 'Windows x64 required') }
if (-not [IO.Path]::IsPathRooted($Root)) { throw (Message e1 'Use an absolute installation path') }
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
$version = 'v0.2.1'
$expected = '8bd191b4b0778d623c44580659a9773d7c91d3f2e0663a167f181155517a6178'
New-Item -ItemType Directory -Force -Path $Root | Out-Null
$Root = (Get-Item -LiteralPath $Root).FullName
$exe = Join-Path $Root "arcae-$version.exe"
$launcher = Join-Path $Root 'Start Arcae.lnk'
$startup = Join-Path ([Environment]::GetFolderPath('Startup')) 'Arcae.lnk'
function Receive-CheckedFile($Url,$File,$Sha) {
    if ($Sha -notmatch '^[0-9a-f]{64}$') { throw (Message e2 'No valid SHA-256 digest') }
    if ((Test-Path -LiteralPath $File) -and (Get-FileHash -LiteralPath $File).Hash -eq $Sha) { return }
    $tmp = "$File.$([guid]::NewGuid()).download"
    try {
        Invoke-WebRequest -UseBasicParsing -Uri $Url -OutFile $tmp
        if ((Get-FileHash -LiteralPath $tmp).Hash -ne $Sha) { throw (Message e3 'SHA-256 mismatch') }
        Move-Item -LiteralPath $tmp -Destination $File -Force
    } finally { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp } }
}
Write-Host "Arcae $version | $($ui.check) ..."
Receive-CheckedFile "https://github.com/yuanweize/arcae/releases/download/$version/arcae-win-x64.exe" $exe $expected
Receive-CheckedFile "https://github.com/yuanweize/arcae/releases/download/$version/favicon.ico" "$Root\arcae.ico" "307520ab5778f49b0e35b7f578d8cef210fdfb01926c3f9ab96080bf77fcf7e3"
$app = Join-Path $Root 'engine\SaveGarage\app'
if (!(Test-Path "$app\engine\main.py") -or !(Test-Path "$app\python\python.exe")) {
    if (Test-Path "$Root\engine") { throw (Message e4 'Incomplete installation. Preserve and rename the engine directory first.') }
    try {
        $release = Invoke-RestMethod 'https://api.github.com/repos/NotHGM/save-garage/releases/latest' -TimeoutSec 20 -ErrorAction Stop
    } catch {
        $status = [int]$_.Exception.Response.StatusCode
        if ($status -notin @(403,429,500,502,503,504)) { throw }
        Write-Warning (Message e12 'GitHub API unavailable. Using the verified official Save Garage v1.70.0 archive.')
        $release = [pscustomobject]@{assets=@([pscustomobject]@{
            name='SaveGarage-1.70.0-windows-x64.zip'
            browser_download_url='https://github.com/NotHGM/save-garage/releases/download/v1.70.0/SaveGarage-1.70.0-windows-x64.zip'
            digest='sha256:30f343221b695fbf676b62ca8dff2637530105797ea67db0b10d7cbc3a6692bf'
        })}
    }
    $asset = @($release.assets | Where-Object { $_.name -match '^SaveGarage-[0-9.]+-windows-x64\.zip$' })
    if ($asset.Count -ne 1 -or $asset[0].browser_download_url -notlike 'https://github.com/NotHGM/save-garage/releases/download/*') { throw (Message e5 'Unknown upstream package') }
    Write-Host "Save Garage | $($asset[0].name)"
    $zip = Join-Path $Root $asset[0].name
    Receive-CheckedFile $asset[0].browser_download_url $zip ($asset[0].digest -replace '^sha256:','')
    $stage = Join-Path $Root ([guid]::NewGuid().ToString())
    Expand-Archive -LiteralPath $zip -DestinationPath $stage
    foreach ($item in 'engine\main.py','python\python.exe','NOTICE','LICENSE') {
        if (!(Test-Path "$stage\SaveGarage\app\$item")) { throw ((Message e5 "Unknown package") + " / $item") }
    }
    Move-Item -LiteralPath $stage -Destination "$Root\engine"
    Remove-Item -LiteralPath $zip
}
if ($StageOnly) { Write-Host "OK | $Root"; return }
if (Get-NetTCPConnection -LocalPort 7283 -State Listen -ErrorAction SilentlyContinue) { throw (Message e6 'Close your active Save Garage session and quit its engine before setup.') }
Push-Location $Root
try {
    & $exe setup $app $Language
    if ($LASTEXITCODE -ne 0) { throw (Message e7 'Setup cancelled or failed') }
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
        if ($shell.CreateShortcut($startup).Arguments -notlike "*$Root\start.js*") { throw (Message e8 'Startup shortcut belongs to another installation') }
        Remove-Item -LiteralPath $startup
    }
    if ($config.Auto) { Copy-Item $launcher $startup }
    if ($config.Mode -ne '1' -and (Read-Host "$($ui.firewall) [y/N]") -eq 'y') {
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
        if ($process.ExitCode) { Write-Warning (Message e9 'Check Windows Firewall settings.') }
    }
    Start-Process -FilePath $launcher
    Start-Sleep -Seconds 2
    $running = Get-Process -Name "arcae-$version" -ErrorAction SilentlyContinue | Where-Object Path -eq $exe
    if (!$running) { throw (Message e10 'Launch failed. Check gateway.log and Windows Script Host availability.') }
    $listeners = @(Get-NetTCPConnection -State Listen -OwningProcess $running.Id -ErrorAction SilentlyContinue)
    foreach ($address in $config.Address.Split(',')) {
        if (!($listeners | Where-Object { "$($_.LocalAddress):$($_.LocalPort)" -eq $address })) {
            Write-Warning "$address / gateway.log / ipconfig"
            continue
        }
        $url = if ($config.Mode -eq '4') { "https://$($config.Host)/" } else { "http://$address/" }
        Write-Host "$($ui.open)  $url"
    }
    Write-Host "$($ui.manual)  $launcher"
    if ($config.Mode -ne '1') { Write-Host (Message e11 'Check Windows Firewall. Allow only the selected app, addresses and port. See the networking guide.') }
} finally { Pop-Location }
