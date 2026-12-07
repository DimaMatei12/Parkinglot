@echo off
setlocal enabledelayedexpansion
title ParkingLot - Pasul 1: Configurare MySQL

echo ========================================================
echo   ParkingLot - Configurare automata Baza de Date MySQL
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
    echo Poti rula manual fisierul sql\01_create_db_and_user.sql in MySQL Workbench sau phpMyAdmin.
    echo.
    pause
    exit /b 1
)

echo Am gasit MySQL: %MYSQL_EXE%
echo Introdu parola pentru utilizatorul MySQL 'root' (daca nu are parola, apasa doar Enter):
echo.
"%MYSQL_EXE%" -u root -p < "%~dp0sql\01_create_db_and_user.sql"

if %errorlevel%==0 (
    echo.
    echo [OK] Baza de date 'parkinglot' si userul 'ParkingLotUser' au fost create cu succes!
) else (
    echo.
    echo [EROARE] Nu s-a putut executa scriptul SQL. Verifica daca serverul MySQL este pornit si parola root este corecta.
)
echo.
pause
