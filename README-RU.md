# 🤖 JARVIS Voice Assistant - Инструкция для Windows 11

## 📋 Требования

Перед началом убедитесь, что у вас установлены:

### 1. Rust
- Скачайте с https://rustup.rs/
- Запустите установщик и следуйте инструкциям
- После установки **перезапустите терминал**

### 2. Node.js
- Скачайте LTS версию с https://nodejs.org/
- Запустите установщик
- После установки **перезапустите терминал**

### 3. Visual Studio C++ Build Tools
- Скачайте с https://visualstudio.microsoft.com/downloads/
- Выберите "Build Tools for Visual Studio"
- При установке отметьте "Desktop development with C++"

## 🚀 Быстрый старт

### Вариант 1: Использование готовых скриптов (РЕКОМЕНДУЕТСЯ)

#### Запуск в режиме разработки:
```
Дважды кликните: запустить-в-режиме-разработки.bat
```

#### Сборка релизной версии:
```
Дважды кликните: собрать-релиз.bat
```

### Вариант 2: Ручной запуск через командную строку

#### Запуск в режиме разработки:
```powershell
cd gui
npm install
npm run tauri dev
```

#### Сборка релизной версии:
```powershell
cd gui
npm install
npm run tauri build
```

## 📁 Где найти собранное приложение?

После успешной сборки вы найдете:

- **Исполняемый файл**: `gui\src-tauri\target\release\jarvis-app.exe`
- **Установщик (.msi)**: `gui\src-tauri\target\release\bundle\msi\`
- **NSIS установщик**: `gui\src-tauri\target\release\bundle\nsis\`

## ❗ Решение проблем

### Ошибка: "Module '..routify/routes' has no exported member 'routes'"
**Решение**: Эта проблема исправлена в обновленном `gui/package.json`. Теперь маршруты генерируются перед проверкой типов.

### Ошибка: "cargo: command not found"
**Решение**:
1. Убедитесь, что Rust установлен
2. Перезапустите терминал/PowerShell
3. Проверьте: `rustc --version`

### Ошибка: "npm: command not found"
**Решение**:
1. Убедитесь, что Node.js установлен
2. Перезапустите терминал/PowerShell
3. Проверьте: `node --version`

### Ошибка компиляции с упоминанием "link.exe"
**Решение**: Установите Visual Studio C++ Build Tools (см. требования выше)

### Проблемы с зависимостями
**Решение**:
```powershell
cd gui
Remove-Item node_modules -Recurse -Force
Remove-Item package-lock.json
npm install
```

## 🎤 Использование

После запуска приложения:
1. Приложение запустится с системным треем
2. Используйте настройки для выбора модели распознавания речи
3. Скажите ключевое слово для активации (по умолчанию "Джарвис")

## 📝 Примечания

- Первый запуск может занять больше времени (компиляция Rust кода)
- Приложение работает полностью офлайн
- Модели голосового ассистента загружаются автоматически

## 🔧 Технический стек

- **Backend**: Rust + Tauri
- **Frontend**: Svelte + Vite
- **Speech-To-Text**: Vosk
- **Wake Word**: Rustpotter / Porcupine

## 📞 Поддержка

Если у вас возникли проблемы:
1. Проверьте раздел "Решение проблем" выше
2. Откройте Issue на GitHub: https://github.com/Priler/jarvis/issues
