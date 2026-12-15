@echo off
title خادم تطبيق أهل الحق
if exist "%~dp0server\bin\livekit-server.exe" (
    echo جاري تشغيل خادم LiveKit المحلي...
    start "LiveKit Server" cmd /k "cd /d "%~dp0server\bin" && livekit-server.exe --dev --bind 0.0.0.0"
    timeout /t 2 /nobreak >nul
)
echo جاري تشغيل خادم التوكنات (LiveKit Cloud / Local)...
cd /d "%~dp0server"
node src/index.js
pause
