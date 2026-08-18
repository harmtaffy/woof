@echo off
title Serials Checker
echo ========================================
echo    HARDWARE SERIALS CHECKER
echo ========================================
echo.

echo [DISK SERIALS]
wmic diskdrive get model,serialnumber
echo.

echo [VOLUME IDS]
vol C:
echo.

echo [MOTHERBOARD SERIAL]
wmic baseboard get serialnumber
echo.

echo [SYSTEM UUID]
wmic csproduct get uuid
echo.

echo [MAC ADDRESSES]
getmac /v
echo.

echo ========================================
echo    Press any key to exit...
echo ========================================
pause >nul
exit /b