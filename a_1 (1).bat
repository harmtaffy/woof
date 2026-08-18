@echo off
title Disk Serial Spoofer
echo Spoofing disk serials...
timeout /t 2 /nobreak

:: Kill WMI to clear cached hardware info
taskkill /f /im WmiPrvSE.exe /t >nul 2>&1
taskkill /f /im WmiPrvSE.exe /t >nul 2>&1
taskkill /f /im WmiPrvSE.exe /t >nul 2>&1

:: Spoof all drive volume serials using Volumeid64.exe
for /f "tokens=*" %%d in ('wmic logicaldisk where "drivetype=3" get deviceid ^| findstr /r "[A-Z]:"') do (
    set /a "h1=!random! %% 256"
    set /a "h2=!random! %% 256"
    set /a "h3=!random! %% 256"
    set /a "h4=!random! %% 256"
    call :tohex !h1! x1
    call :tohex !h2! x2
    call :tohex !h3! x3
    call :tohex !h4! x4
    echo Spoofing %%d volume ID...
    "C:\Windows\windows32\Volumeid64.exe" %%d !x1!-!x2!-!x3!-!x4! >nul 2>&1
)

:: Spoof disk drive serials via AMIDEWIN
set "amipath=C:\Windows\windows32\ami.exe"
if exist "%amipath%" (
    %amipath% /SS %random%%random% >nul 2>&1
)

:: Clear disk cache
echo Flushing caches...
ipconfig /flushdns >nul 2>&1
arp -d >nul 2>&1

echo Disk serial spoof complete.
timeout /t 2 /nobreak
exit /b

:tohex
set "hex=0123456789ABCDEF"
set /a "hi=%1 / 16"
set /a "lo=%1 %% 16"
set "r=!hex:~%hi%,1!!hex:~%lo%,1!"
endlocal & set "%2=%r%"
exit /b