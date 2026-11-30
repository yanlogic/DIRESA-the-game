#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

python3 -m venv .venv-build
source .venv-build/bin/activate
python -m pip install --upgrade pip
python -m pip install pygame-ce pyinstaller

python -m PyInstaller \
  --noconfirm \
  --clean \
  --onefile \
  --windowed \
  --name "DIRESA-the-game" \
  --add-data "assets:assets" \
  --add-data "diagramas:diagramas" \
  main.py

ditto -c -k --keepParent \
  "dist/DIRESA-the-game.app" \
  "dist/DIRESA-the-game-macOS.zip"

echo
echo "Compilacion terminada: dist/DIRESA-the-game-macOS.zip"
