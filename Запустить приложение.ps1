$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$url = 'http://127.0.0.1:4173'
try { $null = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 2 } catch {
  $node = (Get-Command node.exe).Source
  $vite = Join-Path $root 'node_modules\vite\bin\vite.js'
  Start-Process -FilePath $node -ArgumentList @($vite, 'preview', '--host', '127.0.0.1', '--port', '4173', '--strictPort') -WorkingDirectory $root -WindowStyle Hidden
  $ready = $false
  for ($i = 0; $i -lt 30; $i++) { Start-Sleep -Milliseconds 500; try { $null = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 2; $ready = $true; break } catch {} }
  if (-not $ready) { throw 'Не удалось запустить локальный сервер.' }
}
$browser = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe"
if (Test-Path $browser) {
  $profile = Join-Path $env:LOCALAPPDATA 'FinanceTracker\ChromeProfile'
  New-Item -ItemType Directory -Force -Path $profile | Out-Null
  Start-Process -FilePath $browser -ArgumentList @("--user-data-dir=$profile", '--no-first-run', '--disable-extensions', '--app=http://127.0.0.1:4173')
} else { Start-Process $url }

