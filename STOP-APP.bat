@echo off
title OutreachFlow - Stop
cd /d "F:\New folder\New website clone\outreachflow"

call pm2 stop outreachflow
echo.
echo Server stopped. Start it again with START-APP.bat
timeout /t 5 /nobreak >nul
