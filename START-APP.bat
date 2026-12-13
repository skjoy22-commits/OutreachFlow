@echo off
title OutreachFlow
cd /d "F:\New folder\New website clone\outreachflow"

echo Starting OutreachFlow in the background (PM2 daemon)...
call pm2 start ecosystem.config.cjs --update-env

echo Waiting for the server to come up...
timeout /t 4 /nobreak >nul

start "" http://localhost:3006
echo.
echo   Server now runs in the BACKGROUND - you can close this window.
echo   Status : pm2 status
echo   Logs   : pm2 logs outreachflow
echo   Stop   : STOP-APP.bat
echo.
timeout /t 8 /nobreak >nul
