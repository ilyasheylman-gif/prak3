@echo off
chcp 65001 >nul
cd /d "%~dp0"
php artisan migrate:fresh --seed
if errorlevel 1 goto fail
echo Enter MySQL root password (just press Enter if empty)
mysqldump -h 127.0.0.1 -u root -p --default-character-set=utf8mb4 --no-tablespaces --result-file=database\DB_DUMP.sql geek_flea
if errorlevel 1 goto fail
echo OK: database\DB_DUMP.sql
pause
exit /b 0
:fail
echo ERROR. Make sure mysql\bin folder is in PATH.
pause
exit /b 1
