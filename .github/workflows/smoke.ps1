# Only for the disposable GitHub-hosted Windows runner. No user account or saves.
$ErrorActionPreference = 'Stop'
if ($env:GITHUB_ACTIONS -ne 'true' -or $env:RUNNER_ENVIRONMENT -ne 'github-hosted') { throw 'CI only' }
$root = "$env:RUNNER_TEMP\Arcae smoke"
Set-Location $root
$secret = [guid]::NewGuid().ToString('N')
$salt = [guid]::NewGuid().ToString('N')
$kdf = [Security.Cryptography.Rfc2898DeriveBytes]::new($secret, [Text.Encoding]::UTF8.GetBytes($salt), 600000, [Security.Cryptography.HashAlgorithmName]::SHA256)
$settings = @{
  Mode = '1'
  Address = '127.0.0.1:8787'
  App = "$root\engine\SaveGarage\app"
  Salt = $salt
  Hash = [Convert]::ToBase64String($kdf.GetBytes(32))
  EngineToken = [guid]::NewGuid().ToString('N')
}
$settings | ConvertTo-Json | Set-Content config.json -Encoding ascii
$exe = Get-ChildItem arcae-v*.exe | Select-Object -First 1
$proc = Start-Process -FilePath $exe.FullName -WorkingDirectory $root -PassThru
try {
  Start-Sleep 2
  $url = 'http://127.0.0.1:8787'
  $page = Invoke-WebRequest -UseBasicParsing "$url/"
  if ($page.Content -notmatch 'Pair this device') { throw 'Missing pairing screen' }
  if (Get-NetTCPConnection -LocalPort 7283 -State Listen -ErrorAction SilentlyContinue) { throw 'Engine started before pairing' }
  $status = curl.exe -sS -c jar -o NUL -w '%{http_code}' -H "Origin: $url" -d "pin=$secret" "$url/pair"
  if ($status -ne '303') { throw "Pairing failed $status" }
  $code = curl.exe -sS -b jar -o state.json -w '%{http_code}' "$url/api/state"
  if ($code -ne '200') { throw "Cold start failed $code" }
  $state = Get-Content -Raw state.json | ConvertFrom-Json
  if (!$state.version) { throw 'Missing editor version' }
  Write-Host "Editor ready $($state.version)"
  $code = curl.exe -sS -o NUL -w '%{http_code}' http://127.0.0.1:7283/api/state
  if ($code -ne '403') { throw 'Engine missing token check' }
} finally {
  if (!$proc.HasExited) { Stop-Process -Id $proc.Id }
  Remove-Item -ErrorAction SilentlyContinue config.json,jar,state.json
}
