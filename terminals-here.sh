#!/bin/bash
# Показать терминалы ТОЛЬКО на текущем desktop в Stickies

# Получаем окна текущего desktop через Quartz API (Python)
python3 << 'PYEOF' | pbcopy
import Quartz

# Получаем окна только текущего Space (OnScreenOnly)
windows = Quartz.CGWindowListCopyWindowInfo(
    Quartz.kCGWindowListOptionOnScreenOnly | Quartz.kCGWindowListExcludeDesktopElements,
    Quartz.kCGNullWindowID
)

terminals = []
for w in windows:
    owner = w.get('kCGWindowOwnerName', '')
    name = w.get('kCGWindowName', '')

    # Только Terminal окна с именем
    if owner in ('Terminal', 'Терминал') and name:
        # Обрезаем длинные имена
        if len(name) > 55:
            name = name[:55] + "..."
        terminals.append(name)

# Формируем список
output = f"🖥 ТЕРМИНАЛЫ ({len(terminals)}):\n\n"
for i, name in enumerate(terminals, 1):
    output += f"{i}. {name}\n"

if not terminals:
    output += "(нет окон терминала на этом desktop)"

print(output)
PYEOF

# Открываем Stickies и вставляем через меню
osascript << 'EOF'
tell application "Stickies" to quit
delay 0.5
tell application "Stickies" to activate
delay 0.5

tell application "System Events"
    tell process "Stickies"
        set frontmost to true
        delay 0.3
        click menu item "Новая записка" of menu "Файл" of menu bar 1
        delay 0.3
        click menu item "Вставить" of menu "Правка" of menu bar 1
    end tell
end tell
EOF

echo "✅ Терминалы текущего desktop в Stickies"
