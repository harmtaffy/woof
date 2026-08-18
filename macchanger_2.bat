@echo off
title MAC Address Changer
echo Spoofing MAC addresses on all adapters...
timeout /t 2 /nobreak

:: Disable and re-enable all network adapters to apply MAC changes
for /f "tokens=*" %%a in ('wmic nic where "netenabled=true" get deviceid /format:csv ^| findstr /r "[0-9]"') do (
    set "hex=0123456789ABCDEF"
    set "newmac="
    for /l %%n in (1,1,12) do (
        set /a "r=!random! %% 16"
        for %%r in (!r!) do set "newmac=!newmac!!hex:~%%r,1!"
    )
    echo Setting MAC %%a to !newmac!
    reg add "HKLM\SYSTEM\CurrentControlSet\Control\Class\{4D36E972-E325-11CE-BFC1-08002bE10318}\%%a" /v "NetworkAddress" /t REG_SZ /d "!newmac!" /f >nul 2>&1
)

:: Reset network adapters
for /f "tokens=2 delims=, skip=2" %%n in ('"wmic nic where (netconnectionstatus=2) get netconnectionid /format:csv"') do (
    netsh interface set interface name="%%n" admin=disable >nul 2>&1
    timeout /t 1 /nobreak >nul
    netsh interface set interface name="%%n" admin=enable >nul 2>&1
)

:: Flush DNS and ARP
ipconfig /flushdns >nul 2>&1
ipconfig /release >nul 2>&1
ipconfig /renew >nul 2>&1
arp -d >nul 2>&1

echo MAC spoof complete.
timeout /t 2 /nobreak
exit /b