# Stickers - Terminal Window Manager for macOS

Создаёт стикеры (Stickies.app) со списком терминалов на текущем рабочем столе.

## Возможности

- Показывает список Terminal окон на **текущем desktop**
- Создаёт новый стикер с пронумерованным списком
- Каждый рабочий стол может иметь свой отдельный стикер
- Работает с русской и английской версией macOS

## Установка

### 1. Отключите автопереключение Spaces

**Важно!** Без этой настройки Stickies будет переключаться на другой рабочий стол.

```bash
defaults write com.apple.dock workspaces-auto-swoosh -bool NO
killall Dock
```

### 2. Установите скрипт

```bash
git clone https://github.com/nglain/stickers.git
cd stickers
./install.sh
```

Или скопируйте `terminals-here.sh` на Desktop.

## Использование

Запустите скрипт - появится новый стикер со списком терминалов текущего desktop.

Для удобства можно создать .app обёртку и добавить в Dock.

## Требования

- macOS
- Python 3 с модулем Quartz (Anaconda или PyObjC)
- Права Accessibility для Terminal (System Preferences → Security → Accessibility)

## Как это работает

1. Используем Quartz API `CGWindowListCopyWindowInfo` для получения окон текущего Space
2. Фильтруем только Terminal/Терминал окна
3. Копируем список в буфер обмена
4. Через AppleScript UI Scripting создаём новую записку в Stickies и вставляем текст

## Версия

v4 - без quit Stickies (сохраняет стикеры на своих рабочих столах)

## Автор

[@nglain](https://github.com/nglain)
