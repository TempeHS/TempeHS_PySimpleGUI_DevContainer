#!/usr/bin/env bash
# Runs once when the Codespace is created.
# Installs the virtual desktop (Xvfb + fluxbox + x11vnc + noVNC) and the Python
# packages in requirements.txt.
set -euo pipefail

cd "$(dirname "$0")/.."

bash .devcontainer/desktop.sh --install-only

python -m pip install --upgrade pip
python -m pip install -r requirements.txt \
	|| { echo "ERROR: could not install requirements.txt. Try again with: python -m pip install -r requirements.txt"; exit 1; }

chmod +x start.sh .devcontainer/*.sh

echo "Codespace setup complete. Open port 6080 (Ports tab) to see the desktop, then run: bash start.sh"
