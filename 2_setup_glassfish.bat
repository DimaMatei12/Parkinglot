@echo off
setlocal enabledelayedexpansion
title ParkingLot - Pasul 2: Configurare GlassFish 8

echo ========================================================
echo   ParkingLot - Configurare automata GlassFish 8
echo ========================================================
echo.

set "GF_HOME="
if exist "C:\glassfish8\bin\asadmin.bat" set "GF_HOME=C:\glassfish8"
if "%GF_HOME%"=="" if exist "%USERPROFILE%\glassfish8\bin\asadmin.bat" set "GF_HOME=%USERPROFILE%\glassfish8"
if "%GF_HOME%"=="" if exist "C:\glassfish7\bin\asadmin.bat" set "GF_HOME=C:\glassfish7"

if "%GF_HOME%"=="" (
    set /p "GF_HOME=Introdu calea catre folderul glassfish8 (ex: C:\glassfish8): "
) else (
    echo Am gasit GlassFish in: %GF_HOME%
    set /p "GF_INPUT=Apasa Enter pentru a folosi aceasta cale sau scrie alta cale: "
    if not "!GF_INPUT!"=="" set "GF_HOME=!GF_INPUT!"
)

set "ASADMIN=%GF_HOME%\bin\asadmin.bat"
set "DOMAIN_LIB=%GF_HOME%\glassfish\domains\domain1\lib"

if not exist "%ASADMIN%" (
    echo [EROARE] Nu am gasit %ASADMIN%. Verifica calea catre GlassFish!
    pause
    exit /b 1
)

echo.
echo [1/6] Verificare driver MySQL Connector/J in %DOMAIN_LIB% ...
dir /b "%DOMAIN_LIB%\mysql-connector-j-*.jar" >nul 2>&1
if not %errorlevel%==0 (
    echo Driverul nu exista inca in domain1\lib. Caut automat pe PC...
    set "FOUND_JAR="
    for %%F in ("%USERPROFILE%\Downloads\mysql-connector-j-*.jar") do set "FOUND_JAR=%%~fF"
    if "!FOUND_JAR!"=="" (
        for %%F in ("C:\Program Files (x86)\MySQL\Connector J 8.0\mysql-connector-j-*.jar") do set "FOUND_JAR=%%~fF"
    )
    if not "!FOUND_JAR!"=="" (
        echo Am gasit driverul: !FOUND_JAR!
        copy /y "!FOUND_JAR!" "%DOMAIN_LIB%\" >nul
        echo [OK] Driverul a fost copiat in %DOMAIN_LIB%
    ) else (
        echo [ATENTIE] Nu am gasit mysql-connector-j-8.0.xx.jar!
        echo Descarca-l de la: https://downloads.mysql.com/archives/c-j/
        echo si copiaza fisierul .jar in: %DOMAIN_LIB%
        echo Apoi ruleaza din nou acest script.
        pause
        exit /b 1
    )
) else (
    echo [OK] Driverul MySQL exista deja in domain1\lib.
)

echo.
echo [2/6] Pornire GlassFish domain1...
call "%ASADMIN%" start-domain domain1

echo.
echo [3/6] Creare JDBC Connection Pool (ParkingLotConnectionPool)...
call "%ASADMIN%" delete-jdbc-resource jdbc/ParkingLotResource >nul 2>&1
call "%ASADMIN%" delete-jdbc-connection-pool ParkingLotConnectionPool >nul 2>&1

call "%ASADMIN%" create-jdbc-connection-pool ^
  --datasourceclassname com.mysql.cj.jdbc.MysqlDataSource ^
  --restype javax.sql.DataSource ^
  --property "serverName=localhost:portNumber=3306:databaseName=parkinglot:user=ParkingLotUser:password=ParkingLotPassword:useSSL=false:allowPublicKeyRetrieval=true" ^
  ParkingLotConnectionPool

echo.
echo [4/6] Testare conexiune MySQL (Ping)...
call "%ASADMIN%" ping-connection-pool ParkingLotConnectionPool

echo.
echo [5/6] Creare JDBC Resource (jdbc/ParkingLotResource)...
call "%ASADMIN%" create-jdbc-resource --connectionpoolid ParkingLotConnectionPool jdbc/ParkingLotResource

echo.
echo [6/6] Creare Security Realm (jdbcRealmParkingLot) si activare mapare roluri...
call "%ASADMIN%" delete-auth-realm jdbcRealmParkingLot >nul 2>&1
call "%ASADMIN%" create-auth-realm ^
  --classname com.sun.enterprise.security.ee.authentication.glassfish.jdbc.JDBCRealm ^
  --property "jaas-context=jdbcRealm:datasource-jndi=jdbc/ParkingLotResource:user-table=users:user-name-column=username:password-column=password:group-table=usergroups:group-table-user-name-column=username:group-name-column=usergroup:digestrealm-password-enc-algorithm=SHA-256:digest-algorithm=SHA-256:encoding=Hex" ^
  jdbcRealmParkingLot

call "%ASADMIN%" set configs.config.server-config.security-service.activate-default-principal-to-role-mapping=true

echo.
echo Repornire domain1 pentru aplicarea setarilor...
call "%ASADMIN%" restart-domain domain1

echo.
echo ========================================================
echo   [GATA] GlassFish 8 a fost configurat complet!
echo   Acum deschide proiectul in IntelliJ IDEA si da Run!
echo ========================================================
pause
