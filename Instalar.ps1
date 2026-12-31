$ErrorActionPreference = 'Stop'
$InstallDir = Join-Path $env:LOCALAPPDATA 'Programs\Samuel Captura'
$StartMenuDir = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'
$UninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\SamuelCaptura'
$SourceExe = Join-Path $PSScriptRoot 'SamuelCaptura.exe'
$SourceUninstaller = Join-Path $PSScriptRoot 'Desinstalar.ps1'
if (-not (Test-Path -LiteralPath $SourceExe)) { throw 'SamuelCaptura.exe não foi encontrado. Extraia o pacote completo.' }
if (-not (Test-Path -LiteralPath $SourceUninstaller)) { throw 'Desinstalar.ps1 não foi encontrado no pacote.' }
New-Item -ItemType Directory -Force -Path $InstallDir,$StartMenuDir | Out-Null
Copy-Item -LiteralPath $SourceExe -Destination (Join-Path $InstallDir 'SamuelCaptura.exe') -Force
Copy-Item -LiteralPath $SourceUninstaller -Destination (Join-Path $InstallDir 'Desinstalar.ps1') -Force
$WshShell = New-Object -ComObject WScript.Shell
$Lnk = $WshShell.CreateShortcut((Join-Path $StartMenuDir 'Samuel Captura.lnk'))
$Lnk.TargetPath = Join-Path $InstallDir 'SamuelCaptura.exe'
$Lnk.WorkingDirectory = $InstallDir
$Lnk.Description = 'Captura de tela e anotações'
$Lnk.Save()
$UnLnk = $WshShell.CreateShortcut((Join-Path $StartMenuDir 'Desinstalar Samuel Captura.lnk'))
$UnLnk.TargetPath = 'powershell.exe'
$UnLnk.Arguments = '-NoProfile -ExecutionPolicy Bypass -File "' + (Join-Path $InstallDir 'Desinstalar.ps1') + '"'
$UnLnk.WorkingDirectory = $InstallDir
$UnLnk.Description = 'Desinstalar Samuel Captura'
$UnLnk.Save()
New-Item -Path $UninstallKey -Force | Out-Null
Set-ItemProperty -Path $UninstallKey -Name DisplayName -Value 'Samuel Captura'
Set-ItemProperty -Path $UninstallKey -Name DisplayVersion -Value '1.0.0'
Set-ItemProperty -Path $UninstallKey -Name Publisher -Value 'Samuel Marvila'
Set-ItemProperty -Path $UninstallKey -Name InstallLocation -Value $InstallDir
Set-ItemProperty -Path $UninstallKey -Name DisplayIcon -Value (Join-Path $InstallDir 'SamuelCaptura.exe')
Set-ItemProperty -Path $UninstallKey -Name UninstallString -Value ('powershell.exe -NoProfile -ExecutionPolicy Bypass -File "' + (Join-Path $InstallDir 'Desinstalar.ps1') + '"')
New-ItemProperty -Path $UninstallKey -Name NoModify -Value 1 -PropertyType DWord -Force | Out-Null
New-ItemProperty -Path $UninstallKey -Name NoRepair -Value 1 -PropertyType DWord -Force | Out-Null
Write-Host 'Samuel Captura instalado com sucesso.' -ForegroundColor Green
