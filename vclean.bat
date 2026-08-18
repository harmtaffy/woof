@echo off
title Volume Cleaner
echo Cleaning volume traces...
timeout /t 2 /nobreak

:: Kill WMI
taskkill /f /im WmiPrvSE.exe /t >nul 2>&1
taskkill /f /im WmiPrvSE.exe /t >nul 2>&1

:: Clear event logs
wevtutil cl Security >nul 2>&1
wevtutil cl System >nul 2>&1
wevtutil cl Application >nul 2>&1
wevtutil cl Setup >nul 2>&1
wevtutil cl "Windows PowerShell" >nul 2>&1
wevtutil cl "Microsoft-Windows-PowerShell/Operational" >nul 2>&1

:: Clear temp and prefetch
del /q /f "%TEMP%\*" >nul 2>&1
del /q /f "C:\Windows\Prefetch\*" >nul 2>&1

:: Clear recycle bin
rd /s /q "%SystemDrive%\$Recycle.Bin" >nul 2>&1

:: Clear DNS and network cache
ipconfig /flushdns >nul 2>&1
arp -d >nul 2>&1
nbtstat -R >nul 2>&1

:: Clear recent files
del /q /f "%APPDATA%\Microsoft\Windows\Recent\*" >nul 2>&1
del /q /f "%USERPROFILE%\Desktop\*.log" >nul 2>&1

:: Restart WMI service
net stop winmgmt >nul 2>&1
net start winmgmt >nul 2>&1

echo Volume cleanup complete.
timeout /t 3 /nobreak
exit /b