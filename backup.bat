@echo off
set PGPASSWORD=1
set DATE=%DATE:~-4%-%DATE:~3,2%-%DATE:~0,2%
set TIME=%TIME:~0,2%-%TIME:~3,2%
set BACKUP_DIR=backup
set CLOUD_DIR=D:\google disk\library_backup

if not exist %BACKUP_DIR% mkdir %BACKUP_DIR%
if not exist "%CLOUD_DIR%" mkdir "%CLOUD_DIR%"

"C:\Program Files\PostgreSQL\18\bin\pg_dump.exe" -U postgres -h 127.0.0.1 -d library -f "%BACKUP_DIR%\library_%DATE%_%TIME%.sql"

copy "%BACKUP_DIR%\library_%DATE%_%TIME%.sql" "%CLOUD_DIR%"

echo Backup done!