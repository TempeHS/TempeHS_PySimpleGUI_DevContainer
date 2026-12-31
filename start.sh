#!/usr/bin/env bash
# Start the virtual desktop (if needed) and run a GUI program on it.
# View it at port 6080 in VS Code's Ports tab ("noVNC GUI Desktop").
#
#   bash start.sh                  # the starter program, src/main.py
#   bash start.sh src/my_app.py    # any Python file in the repo
set -euo pipefail

cd "$(dirname "$0")"
bash .devcontainer/desktop.sh
export DISPLAY=:99

target="${1:-src/main.py}"
[[ -f "$target" ]] || { echo "File not found: $target"; exit 1; }

# Run from the program's own folder, so it finds files next to it, such as images.
cd "$(dirname "$target")"
echo "Running $target on the desktop (port 6080). Press Ctrl+C here to stop it."
exec python "$(basename "$target")"
