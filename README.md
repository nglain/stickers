# 🖥 Stickers - Terminal Windows for macOS

Простая утилита для отображения списка окон терминала текущего рабочего стола в Stickies (Записки).

## Возможности

- Показывает только терминалы на **текущем desktop** (не все!)
- Создаёт стикер-записку с кликабельным списком
- Работает с русской и английской локализацией macOS

## Установка

### Как приложение (.app)

```bash
./install.sh
```

Создаст `Терминалы.app` на рабочем столе.

### Как команда

```bash
cp terminals-here.sh /usr/local/bin/terminals-here
chmod +x /usr/local/bin/terminals-here
```

## Использование

- **Приложение:** Дважды кликнуть на `Терминалы.app`
- **Команда:** `terminals-here` в терминале

## Требования

- macOS
- Python 3 (для Quartz API)
- Stickies.app (Записки)

## Как работает

1. Использует Quartz `CGWindowListCopyWindowInfo` для получения окон текущего Space
2. Фильтрует только окна Terminal/Терминал
3. Копирует список в буфер обмена
4. Создаёт новую записку в Stickies через AppleScript UI automation
5. Вставляет список через меню "Правка → Вставить"

## Автор

[@nglain](https://github.com/nglain)
