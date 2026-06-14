#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

echo "[*] Installing / updating udocker..."
pkg install -y python python-pip proot >/dev/null 2>&1 || true
python -m pip install --upgrade pip >/dev/null 2>&1 || true
python -m pip install --upgrade udocker >/dev/null 2>&1
udocker --debug install --force >/dev/null 2>&1 || true
export UDOCKER_USE_PROOT_EXECUTABLE="$(command -v proot || true)"
echo "[✓] udocker ready"
