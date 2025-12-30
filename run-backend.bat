@echo off
REM Скрипт для запуска Backend проекта "Система учета книг"

echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║                                                               ║
echo ║     Система учета книг - Backend запуск                      ║
echo ║     Status: READY TO RUN                                     ║
echo ║                                                               ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.

REM Проверка .NET
dotnet --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] .NET не найден. Установите .NET 10 SDK
    echo Скачайте с: https://dotnet.microsoft.com/download
    pause
    exit /b 1
)
echo [OK] .NET найден

echo.
echo ╔═══════════════════════════════════════════════════════════════╗
echo ║               ЗАПУСК BACKEND СЕРВЕРА                         ║
echo ╚═══════════════════════════════════════════════════════════════╝
echo.
echo Адрес сервера: https://localhost:5000
echo API доступен на: https://localhost:5000/api/books
echo                  https://localhost:5000/api/authors
echo.
echo ⚠️  ДЛЯ ФРОНТЕНДА ОТКРОЙТЕ НОВЫЙ ТЕРМИНАЛ И ВЫПОЛНИТЕ:
echo.
echo    cd frontend
echo    npm install
echo    npm run dev
echo.
echo Фронтенд будет доступен на: http://localhost:3000
echo.
echo Нажмите Ctrl+C для остановки сервера
echo.

cd backend
dotnet run

pause
