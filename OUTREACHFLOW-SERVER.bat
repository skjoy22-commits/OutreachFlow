@echo off
title OutreachFlow Server
REM -- auto-start production server (no browser open) --
cd /d "F:\New folder\New website clone\outreachflow"
set NEXT_DIST_DIR=.next-prod

for /f "tokens=5" %%p in ('netstat -ano ^| findstr :3006 ^| findstr LISTENING') do taskkill /F /PID %%p >nul 2>&1

if not exist ".next-prod\BUILD_ID" (
    echo Building production bundle...
    call npx.cmd next build
)

call npx.cmd next start -p 3006