#!/bin/zsh
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT="$PWD"
APP_VERSION="$(plutil -extract version raw -o - "$ROOT/../app.json")"
BUILD="$ROOT/build"
APP="$BUILD/Starship Snowflake 2026.3.app"
STARSHIP_SDK="${STARSHIP_SDK:-$(xcrun --sdk macosx --show-sdk-path)}"
rm -rf "$BUILD/Starship Snowflake.app" "$APP"
rm -f "$BUILD/Starship.zip" "$BUILD/starship.dmg"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"

swiftc -O -parse-as-library \
  -target arm64-apple-macosx13.0 \
  -sdk "$STARSHIP_SDK" \
  "$ROOT/Starship/main.swift" \
  "$ROOT/Starship/AppDelegate.swift" \
  "$ROOT/Starship/GalleryCatalog.swift" \
  "$ROOT/Starship/WallpaperEngine.swift" \
  "$ROOT/Starship/Library.swift" \
  -framework AppKit -framework AVKit -framework AVFoundation -framework VideoToolbox \
  -framework CoreMedia -framework CoreVideo -framework QuartzCore \
  -o "$APP/Contents/MacOS/Starship Snowflake"

cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Starship Snowflake</string>
<key>CFBundleDisplayName</key><string>Starship Snowflake 2026.3</string>
<key>CFBundleIdentifier</key><string>com.starship.wallpaper</string>
<key>CFBundleExecutable</key><string>Starship Snowflake</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>$APP_VERSION</string>
<key>CFBundleVersion</key><string>$APP_VERSION</string>
<key>LSMinimumSystemVersion</key><string>13.0</string>
<key>LSUIElement</key><true/>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST

codesign --force --deep --sign - "$APP"
hdiutil create -volname "Starship Snowflake $APP_VERSION" -srcfolder "$APP" -ov -format UDZO "$BUILD/starship.dmg"
echo "Built: $APP"
echo "DMG:   $BUILD/starship.dmg"
