@echo off
setlocal
cd /d "%~dp0"

REM Na novo pripravi bazo eshop: po vrsti zazene vse *.sql skripte v tej mapi (1_structure, 2_data, ...).
REM POZOR: 1_structure.sql bazo pobrise in ustvari na novo, vsi obstojeci podatki se izgubijo.

REM Configuration
set "DB_NAME=eshop"
set "DB_USER=sa"
set "DB_PASSWORD=Test1234"
set "CONTAINER=sqlserver"
set "SQLCMD=/opt/mssql-tools18/bin/sqlcmd"
set "TMP_DIR=/tmp/sql"

REM Prekini obstojece povezave (npr. zagnan backend), da se baza lahko pobrise
docker exec %CONTAINER% %SQLCMD% -S localhost -U "%DB_USER%" -P "%DB_PASSWORD%" -C -b -Q "IF DB_ID('%DB_NAME%') IS NOT NULL ALTER DATABASE [%DB_NAME%] SET SINGLE_USER WITH ROLLBACK IMMEDIATE"

if errorlevel 1 exit /b 1

REM Kopiraj skripte v kontejner in jih zazeni po vrsti
docker exec %CONTAINER% mkdir -p %TMP_DIR%

for %%f in (*.sql) do (
    echo Running %%f
    docker cp "%%f" %CONTAINER%:%TMP_DIR%/%%f
    if errorlevel 1 exit /b 1
    docker exec %CONTAINER% %SQLCMD% -S localhost -U "%DB_USER%" -P "%DB_PASSWORD%" -C -b -r1 -i %TMP_DIR%/%%f > nul
    if errorlevel 1 exit /b 1
)

docker exec %CONTAINER% rm -rf %TMP_DIR%

echo Database %DB_NAME% migrated successfully!

endlocal
