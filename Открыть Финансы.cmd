@echo off
setlocal
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "$u='http://127.0.0.1:4173'; try {$null=Invoke-WebRequest $u -UseBasicParsing -TimeoutSec 2} catch {Start-Process -WindowStyle Hidden -FilePath 'C:\Program Files\nodejs\node.exe' -ArgumentList @('%~dp0node_modules\vite\bin\vite.js','preview','--host','127.0.0.1','--port','4173','--strictPort') -WorkingDirectory '%~dp0'; for($i=0;$i -lt 30;$i++){Start-Sleep -Milliseconds 500;try{$null=Invoke-WebRequest $u -UseBasicParsing -TimeoutSec 2;break}catch{}}}"
start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --user-data-dir="%LOCALAPPDATA%\FinanceTracker\ChromeProfile" --no-first-run --app=http://127.0.0.1:4173

