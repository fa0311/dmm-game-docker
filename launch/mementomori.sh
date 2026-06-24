#!/bin/bash
set -euo pipefail

PRODUCT_ID="mementomori"
GAME_EXE="MementoMori.exe"
GAME_DIR="$HOME/games/mementomori"
PROFILE_DIR="$HOME/.dmmgameplayerfastlauncher"

cd /opt/dgpfl
ARGS=$(python3 cli.py "$PRODUCT_ID" --game-dir "$GAME_DIR" --browser-arg "--user-data-dir=$PROFILE_DIR")

cd "$GAME_DIR"
exec wine "$GAME_EXE" $ARGS
