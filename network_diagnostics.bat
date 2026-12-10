@echo off
setlocal enabledelayedexpansion

for /f "delims=" %%a in ('powershell -NoProfile -Command "Get-Date -Format 'yyyy-MM-dd_HH-mm-ss'"') do set "TS=%%a"
set "LOG_FILE=%~dp0diagnostics_!TS!.log"

echo ============================================================================ >> "%LOG_FILE%"
echo INTERNET AND LOCAL NETWORK DIAGNOSTICS >> "%LOG_FILE%"
echo Date and Time: %date% %time% >> "%LOG_FILE%"
echo Computer: %COMPUTERNAME% >> "%LOG_FILE%"
echo ============================================================================ >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

set "GW="
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /i "Gateway"') do (
    for /f "tokens=1" %%b in ("%%a") do (
        set "CANDIDATE=%%b"
        echo !CANDIDATE! | findstr /r "^[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$" >nul
        if not errorlevel 1 if "!GW!"=="" set "GW=!CANDIDATE!"
    )
)

echo [1] DEFAULT GATEWAY DETECTED: !GW! >> "%LOG_FILE%"
echo ---------------------------------------------------------------------------- >> "%LOG_FILE%"
if defined GW (
    ping -n 4 !GW! >> "%LOG_FILE%" 2>&1
) else (
    echo No IPv4 gateway detected. >> "%LOG_FILE%"
)
echo. >> "%LOG_FILE%"

echo [2] PING 1.1.1.1 >> "%LOG_FILE%"
echo ---------------------------------------------------------------------------- >> "%LOG_FILE%"
ping -n 4 1.1.1.1 >> "%LOG_FILE%" 2>&1
echo. >> "%LOG_FILE%"

echo [3] PING 8.8.8.8 >> "%LOG_FILE%"
echo ---------------------------------------------------------------------------- >> "%LOG_FILE%"
ping -n 4 8.8.8.8 >> "%LOG_FILE%" 2>&1
echo. >> "%LOG_FILE%"

echo [4] NSLOOKUP AND PING mail.google.com >> "%LOG_FILE%"
echo ---------------------------------------------------------------------------- >> "%LOG_FILE%"
nslookup mail.google.com >> "%LOG_FILE%" 2>&1
ping -n 4 mail.google.com >> "%LOG_FILE%" 2>&1
echo. >> "%LOG_FILE%"

echo [5] IPCONFIG SUMMARY >> "%LOG_FILE%"
echo ---------------------------------------------------------------------------- >> "%LOG_FILE%"
ipconfig | findstr /i /c:"IPv4" /c:"Gateway" /c:"DNS" >> "%LOG_FILE%" 2>&1
echo ============================================================================ >> "%LOG_FILE%"
echo. >> "%LOG_FILE%"

echo Done. Log saved to: "%LOG_FILE%"
pause