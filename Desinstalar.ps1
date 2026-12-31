$ErrorActionPreference = 'Stop'
$InstallDir = Join-Path $env:LOCALAPPDATA 'Programs\Samuel Captura'
$StartMenuDir = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'
$UninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\SamuelCaptura'
$Answer = Read-Host 'Deseja realmente desinstalar o Samuel Captura? (S/N)'
if ($Answer -notmatch '^(S|SIM)$') { Write-Host 'Desinstalação cancelada.'; exit 0 }
Get-Process -Name 'SamuelCaptura' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Milliseconds 700
Remove-Item -LiteralPath (Join-Path $StartMenuDir 'Samuel Captura.lnk') -Force -ErrorAction SilentlyContinue
Remove-Item -LiteralPath (Join-Path $StartMenuDir 'Desinstalar Samuel Captura.lnk') -Force -ErrorAction SilentlyContinue
Remove-Item -LiteralPath $UninstallKey -Recurse -Force -ErrorAction SilentlyContinue
if (Test-Path -LiteralPath $InstallDir) { Remove-Item -LiteralPath $InstallDir -Recurse -Force }
Write-Host 'Samuel Captura foi desinstalado. Suas capturas e configurações foram preservadas.' -ForegroundColor Green
