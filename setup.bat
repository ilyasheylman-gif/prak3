@echo off
chcp 65001 >nul
cd /d "%~dp0"
call composer install
if errorlevel 1 goto fail
if not exist .env (
    copy .env.example .env >nul
    php artisan key:generate
)
php artisan app:create-databases
if errorlevel 1 goto fail
php artisan migrate:fresh --seed
if errorlevel 1 goto fail
echo.
echo OK. Now start run.bat
pause
exit /b 0
:fail
echo.
echo ERROR. Check that MySQL is running and DB_USERNAME / DB_PASSWORD in .env are correct.
pause
exit /b 1
