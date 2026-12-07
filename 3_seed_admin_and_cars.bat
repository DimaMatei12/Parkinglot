@echo off
setlocal enabledelayedexpansion
title ParkingLot - Pasul 3: Inserare admin, roluri si masini de test

echo ========================================================
echo   ParkingLot - Inserare date initiale (admin / admin)
echo   RULEAZA ACEST SCRIPT DUPA PRIMUL RUN IN INTELLIJ!
echo ========================================================
echo.

set "MYSQL_EXE="
where mysql >nul 2>&1
if %errorlevel%==0 (
    set "MYSQL_EXE=mysql"
) else if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" (
    set "MYSQL_EXE=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
) else if exist "C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe" (
    set "MYSQL_EXE=C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe"
) else if exist "C:\Program Files\MySQL\MySQL Server 9.0\bin\mysql.exe" (
    set "MYSQL_EXE=C:\Program Files\MySQL\MySQL Server 9.0\bin\mysql.exe"
) else if exist "C:\xampp\mysql\bin\mysql.exe" (
    set "MYSQL_EXE=C:\xampp\mysql\bin\mysql.exe"
) else (
    for /d %%D in ("C:\wamp64\bin\mysql\mysql*") do (
        if exist "%%D\bin\mysql.exe" set "MYSQL_EXE=%%D\bin\mysql.exe"
    )
)

if "%MYSQL_EXE%"=="" (
    echo [ATENTIE] Nu am gasit mysql.exe automat.
    echo Ruleaza manual fisierul sql\02_insert_initial_data.sql in MySQL Workbench sau phpMyAdmin.
    echo.
    pause
    exit /b 1
)

"%MYSQL_EXE%" -u ParkingLotUser -pParkingLotPassword parkinglot < "%~dp0sql\02_insert_initial_data.sql"

if %errorlevel%==0 (
    echo.
    echo [OK] Datele initiale au fost inserate cu succes!
    echo Te poti loga acum in aplicatie cu:
    echo   Username: admin
    echo   Password: admin
) else (
    echo.
    echo [EROARE] Verifica sa fi rulat mai intai aplicatia in IntelliJ (ca JPA sa creeze tabelele).
)
echo.
pause
