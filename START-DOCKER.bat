@echo off
title OutreachFlow - Docker
cd /d "F:\New folder\New website clone\outreachflow"

where docker >nul 2>&1
if errorlevel 1 (
    echo Docker is not installed or not in PATH.
    echo Install Docker Desktop first, open it once, then run this file again.
    pause
    exit /b 1
)

echo Building and starting OutreachFlow container on http://localhost:7777 ...
docker compose up -d --build
echo.
echo Done. The container now restarts automatically with Docker Desktop.
echo Open:  http://localhost:7777
pause