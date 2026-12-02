#!/bin/zsh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
PROJECT="$ROOT/starship-main"
DEST="$HOME/Applications/Starship Snowflake 2026.3.app"

"$PROJECT/Scripts/build.sh"
mkdir -p "$HOME/Applications"
ditto "$PROJECT/build/Starship Snowflake 2026.3.app" "$DEST"
echo "Installed: $DEST"
echo "DMG:       $PROJECT/build/starship.dmg"
