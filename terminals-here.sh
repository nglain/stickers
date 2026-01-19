#!/bin/bash
# Показать терминалы текущего desktop в Stickies
# v4 - без quit, чтобы не переносить все записки

# Запоминаем ID этого окна терминала
MY_WINDOW_ID=$(osascript -e 'tell application "Terminal" to get id of front window' 2>/dev/null)

# Получаем список терминалов текущего desktop
LIST=$(/opt/anaconda3/bin/python3 << 'PYEOF'
import Quartz

windows = Quartz.CGWindowListCopyWindowInfo(
    Quartz.kCGWindowListOptionOnScreenOnly | Quartz.kCGWindowListExcludeDesktopElements,
    Quartz.kCGNullWindowID
)

terminals = []
for w in windows:
    owner = w.get('kCGWindowOwnerName', '')
    name = w.get('kCGWindowName', '')
    if owner in ('Terminal', 'Терминал') and name:
        if 'Терминалы.command' in name or 'terminals-here' in name:
            continue
        if len(name) > 55:
            name = name[:55] + "..."
        terminals.append(name)

output = f"🖥 ТЕРМИНАЛЫ ({len(terminals)}):\n\n"
for i, name in enumerate(terminals, 1):
    output += f"{i}. {name}\n"

if not terminals:
    output += "(нет окон терминала)"

print(output)
PYEOF
)

# Копируем в буфер
echo "$LIST" | pbcopy

# Создаём стикер БЕЗ quit (чтобы не переносить старые записки)
osascript << 'EOF'
-- Запоминаем текущее приложение
tell application "System Events"
    set frontApp to name of first process whose frontmost is true
end tell

-- Быстро активируем Stickies, создаём записку, возвращаемся
tell application "Stickies" to activate
delay 0.5

tell application "System Events"
    tell process "Stickies"
        click menu item "Новая записка" of menu "Файл" of menu bar 1
        delay 0.3
        click menu item "Вставить" of menu "Правка" of menu bar 1
    end tell
end tell

delay 0.2

-- Возвращаем фокус
tell application "Terminal" to activate
EOF

# Закрываем своё окно по ID
if [ -n "$MY_WINDOW_ID" ]; then
    sleep 0.3
    osascript -e "tell application \"Terminal\" to close (first window whose id is $MY_WINDOW_ID)" 2>/dev/null &
fi
