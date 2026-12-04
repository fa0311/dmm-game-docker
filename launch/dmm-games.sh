#!/bin/bash
# Make the installed games match ~/games.yml, then put a launcher of each game on the desktop.
set -euo pipefail

dgp apply "$HOME/games.yml"

for product_id in $(dgp list); do
  launcher="$HOME/Desktop/$product_id.desktop"
  cat > "$launcher" <<DESKTOP
[Desktop Entry]
Version=1.0
Type=Application
Name=$product_id
Comment=Launch $product_id via DMMGamePlayerFastLauncher
Exec=dgp launch $product_id
Terminal=true
Categories=Game;
DESKTOP
  chmod +x "$launcher"
done

read -rp "Done. Press Enter to close."
