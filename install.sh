#!/bin/bash
# Установка Терминалы.app на рабочий стол

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
COMMAND_PATH="$HOME/Desktop/Терминалы.command"
APP_PATH="$HOME/Desktop/Терминалы.app"

# 1. Отключаем автопереключение Spaces
echo "📝 Настройка Spaces..."
defaults write com.apple.dock workspaces-auto-swoosh -bool NO
killall Dock 2>/dev/null

# 2. Копируем основной скрипт как .command
cp "$SCRIPT_DIR/terminals-here.sh" "$COMMAND_PATH"
chmod +x "$COMMAND_PATH"

# 3. Создаём .app обёртку для Dock
mkdir -p "$APP_PATH/Contents/MacOS"

cat > "$APP_PATH/Contents/MacOS/Терминалы" << 'EOF'
#!/bin/bash
open -a Terminal "/Users/larry/Desktop/Терминалы.command"
EOF
chmod +x "$APP_PATH/Contents/MacOS/Терминалы"

cat > "$APP_PATH/Contents/Info.plist" << 'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>Терминалы</string>
    <key>CFBundleIdentifier</key>
    <string>com.nglain.terminals</string>
    <key>CFBundleName</key>
    <string>Терминалы</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
PLIST

# 4. Устанавливаем иконку Stickies
osascript << 'EOF'
use framework "AppKit"
set stickiesPath to "/System/Applications/Stickies.app"
set appPath to (POSIX path of (path to home folder)) & "Desktop/Терминалы.app"

set ws to current application's NSWorkspace's sharedWorkspace()
set stickiesIcon to ws's iconForFile:stickiesPath
ws's setIcon:stickiesIcon forFile:appPath options:0
EOF

echo "✅ Установлено:"
echo "   - $COMMAND_PATH (основной скрипт)"
echo "   - $APP_PATH (для Dock)"
echo ""
echo "💡 Теперь можно перетащить Терминалы.app в Dock"
