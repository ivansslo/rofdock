#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$SCRIPT_DIR/lib/common.sh"

require_supported_device
mkdir -p "$HOME/.termux/boot"

cat > "$HOME/.termux/boot/start-rofdock-multi" <<'EOF2'
#!/data/data/com.termux/files/usr/bin/bash
export ROFDOCK_HEADLESS=1
nohup env PORT=2223 bash "$HOME/.rofdock/os/ubuntu.sh" >/dev/null 2>&1 &
nohup env PORT=2224 bash "$HOME/.rofdock/os/nethunter.sh" >/dev/null 2>&1 &
EOF2

chmod +x "$HOME/.termux/boot/start-rofdock-multi"

echo -e "${GREEN}[✓] Multi Auto Start aktif.${RESET}"
echo "Service yang akan start saat Termux:Boot berjalan:"
echo "  - Ubuntu SSH      : 2223"
echo "  - NetHunter SSH   : 2224"
echo ""
echo "Pastikan aplikasi Termux:Boot sudah terpasang."
pause_screen
