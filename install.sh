#!/bin/bash
# Установка Терминалы.app на рабочий стол

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_PATH="$HOME/Desktop/Терминалы.app"

mkdir -p "$APP_PATH/Contents/MacOS"
mkdir -p "$APP_PATH/Contents/Resources"

cp "$SCRIPT_DIR/terminals-here.sh" "$APP_PATH/Contents/MacOS/Терминалы"
chmod +x "$APP_PATH/Contents/MacOS/Терминалы"

cat > "$APP_PATH/Contents/Info.plist" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>Терминалы</string>
    <key>CFBundleIdentifier</key>
    <string>com.nglain.terminals-here</string>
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
EOF

echo "✅ Установлено: $APP_PATH"
