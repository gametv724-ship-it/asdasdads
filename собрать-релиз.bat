@echo off
chcp 65001 >nul
echo ========================================
echo   JARVIS - Сборка релиза
echo ========================================
echo.

cd gui

echo [1/3] Установка зависимостей...
call npm install
if errorlevel 1 (
    echo.
    echo ❌ Ошибка при установке зависимостей!
    pause
    exit /b 1
)

echo.
echo [2/3] Генерация маршрутов Routify...
call npm run dev:routify
if errorlevel 1 (
    echo.
    echo ❌ Ошибка при генерации маршрутов!
    pause
    exit /b 1
)

echo.
echo [3/3] Сборка приложения...
call npm run tauri build
if errorlevel 1 (
    echo.
    echo ❌ Ошибка при сборке!
    pause
    exit /b 1
)

echo.
echo ========================================
echo ✅ Сборка завершена успешно!
echo ========================================
echo.
echo Готовое приложение находится в:
echo   gui\src-tauri\target\release\jarvis-app.exe
echo.
echo Установщик находится в:
echo   gui\src-tauri\target\release\bundle\
echo.
pause
