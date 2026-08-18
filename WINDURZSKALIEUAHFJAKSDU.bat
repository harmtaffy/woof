@echo off
title Security Cleanup
echo Running security cleanup...
timeout /t 1 /nobreak

:: Kill WMI processes
taskkill /f /im WmiPrvSE.exe /t >nul 2>&1
taskkill /f /im WmiPrvSE.exe /t >nul 2>&1

:: Clear event logs
wevtutil cl Security >nul 2>&1
wevtutil cl System >nul 2>&1
wevtutil cl Application >nul 2>&1
wevtutil cl Setup >nul 2>&1

:: Clear temp files
del /q /f "%TEMP%\*" >nul 2>&1
rd /s /q "%TEMP%" >nul 2>&1

:: Clear prefetch
del /q /f "C:\Windows\Prefetch\*" >nul 2>&1

:: Clear recent
del /q /f "%APPDATA%\Microsoft\Windows\Recent\*" >nul 2>&1

:: Clear DNS cache
ipconfig /flushdns >nul 2>&1

:: Clear ARP cache
arp -d >nul 2>&1

:: Restart WMI
net stop winmgmt >nul 2>&1
net start winmgmt >nul 2>&1

echo Security cleanup complete.
timeout /t 2 /nobreak
exit /b