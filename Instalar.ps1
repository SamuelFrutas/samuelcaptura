$ErrorActionPreference = 'Stop'
$InstallDir = Join-Path $env:LOCALAPPDATA 'Programs\Samuel Captura'
$StartMenuDir = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'
$UninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\SamuelCaptura'
$SourceExe = Join-Path $PSScriptRoot 'SamuelCaptura.exe'
$SourceUninstaller = Join-Path $PSScriptRoot 'Desinstalar.ps1'
if (-not (Test-Path -LiteralPath $SourceExe)) { throw 'SamuelCaptura.exe nao encontrado. Extraia o pacote completo.' }
if (-not (Test-Path -LiteralPath $SourceUninstaller)) { throw 'Desinstalar.ps1 nao encontrado no pacote.' }
New-Item -ItemType Directory -Force -Path $InstallDir,$StartMenuDir | Out-Null
Copy-Item -LiteralPath $SourceExe -Destination (Join-Path $InstallDir 'SamuelCaptura.exe') -Force
Copy-Item -LiteralPath $SourceUninstaller -Destination (Join-Path $InstallDir 'Desinstalar.ps1') -Force
$WshShell = New-Object -ComObject WScript.Shell
$Lnk = $WshShell.CreateShortcut((Join-Path $StartMenuDir 'Samuel Captura.lnk'))
$Lnk.TargetPath = Join-Path $InstallDir 'SamuelCaptura.exe'
$Lnk.WorkingDirectory = $InstallDir
$Lnk.Description = 'Captura de tela e anotacoes'
$Lnk.Save()
$UnLnk = $WshShell.CreateShortcut((Join-Path $StartMenuDir 'Desinstalar Samuel Captura.lnk'))
$UnLnk.TargetPath = 'powershell.exe'
$UnLnk.Arguments = '-NoProfile -ExecutionPolicy Bypass -File "' + (Join-Path $InstallDir 'Desinstalar.ps1') + '"'
$UnLnk.WorkingDirectory = $InstallDir
$UnLnk.Description = 'Desinstalar Samuel Captura'
$UnLnk.Save()
New-Item -Path $UninstallKey -Force | Out-Null
@{DisplayName='Samuel Captura';DisplayVersion='1.0.0';Publisher='Samuel Marvila';InstallLocation=$InstallDir;DisplayIcon=(Join-Path $InstallDir 'SamuelCaptura.exe');UninstallString=('powershell.exe -NoProfile -ExecutionPolicy Bypass -File "' + (Join-Path $InstallDir 'Desinstalar.ps1') + '"');NoModify=1;NoRepair=1}.GetEnumerator() | ForEach-Object { Set-ItemProperty -Path $UninstallKey -Name $_.Key -Value $_.Value }
Write-Host 'Samuel Captura instalado com sucesso.' -ForegroundColor Green
