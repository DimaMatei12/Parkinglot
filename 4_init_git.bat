@echo off
title ParkingLot - Initializare Git
cd /d "%~dp0"
where git >nul 2>&1
if not %errorlevel%==0 (
    echo Git nu este instalat in PATH. Poti face commit direct din IntelliJ IDEA.
    pause
    exit /b 1
)
if not exist ".git" (
    git init
    git add .
    git commit -m "ParkingLot complete project (Labs 4-8)"
    echo [OK] Repository Git initializat si commit realizat!
) else (
    echo Repository-ul Git exista deja.
)
pause
