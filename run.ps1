# WindowsStress - download and run "kill" mode in the background, hidden, no prompt.
# Edit the time below (seconds), or set it to 0 to run until you stop it.

$ErrorActionPreference = "Stop"
$time = 738299

Invoke-WebRequest -Uri "https://github.com/CodeVortax/Stress-for-Windows/releases/download/latest/WindowsStress-win-x64.exe" -OutFile "WindowsStress.exe"

Start-Process -FilePath ".\WindowsStress.exe" `
    -ArgumentList "kill --time $time --yes" `
    -WindowStyle Hidden `
    -RedirectStandardOutput NUL `
    -RedirectStandardError NUL

Write-Host "Started. Stop early with: Stop-Process -Name WindowsStress"
