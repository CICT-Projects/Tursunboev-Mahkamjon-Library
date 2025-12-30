@echo off
REM Скрипт для запуска Frontend проекта "Система учета книг"

echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║                                                               ║
echo ║     Система учета книг - Frontend запуск                     ║
echo ║     Status: READY TO RUN                                     ║
echo ║                                                               ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.

REM Проверка Node.js
node --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Node.js не найден. Установите Node.js 18+
    echo Скачайте с: https://nodejs.org/
    pause
    exit /b 1
)
echo [OK] Node.js найден

REM Проверка npm
npm --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] npm не найден
    pause
    exit /b 1
)
echo [OK] npm найден

echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║               УСТАНОВКА ЗАВИСИМОСТЕЙ                         ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.

cd frontend

REM Проверка package-lock.json
if exist "package-lock.json" (
    echo Зависимости уже установлены, переходим к запуску...
) else (
    echo Установливаю зависимости npm...
    call npm install
    if errorlevel 1 (
        echo [ERROR] Ошибка при установке зависимостей
        pause
        exit /b 1
    )
)

echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║               ЗАПУСК FRONTEND СЕРВЕРА                         ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.
echo Адрес фронтенда: http://localhost:3000
echo.
echo ⚠️  УБЕДИТЕСЬ ЧТО BACKEND ЗАПУЩЕН:
echo.
echo    ЗАПУСТИТЕ В ДРУГОМ ТЕРМИНАЛЕ: run-backend.bat
echo    или выполните: cd backend && dotnet run
echo.
echo    Backend должен быть на: https://localhost:5000
echo.
echo Нажмите Ctrl+C для остановки
echo.

npm run dev

pause
