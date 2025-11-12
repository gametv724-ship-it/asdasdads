@echo off
chcp 65001 >nul
echo ========================================
echo   JARVIS - Запуск в режиме разработки
echo ========================================
echo.

cd gui

echo [1/2] Установка зависимостей...
call npm install
if errorlevel 1 (
    echo.
    echo ❌ Ошибка при установке зависимостей!
    pause
    exit /b 1
)

echo.
echo [2/2] Запуск приложения в режиме разработки...
echo.
call npm run tauri dev

pause
