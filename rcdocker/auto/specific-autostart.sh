#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$SCRIPT_DIR/lib/common.sh"

require_supported_device
print_header

echo "Pilih service autostart:"
echo "  1) Ubuntu SSH      (2223)"
echo "  2) NetHunter SSH   (2224)"
echo ""

read -r -p "Pilihan [1-2]: " choice
mkdir -p "$HOME/.termux/boot"

case "$choice" in
    1) CMD='nohup env PORT=2223 RCDOCKER_HEADLESS=1 bash "$HOME/.rcdocker/os/ubuntu.sh" >/dev/null 2>&1 &' ; DESC='Ubuntu SSH (2223)' ;;
    2) CMD='nohup env PORT=2224 RCDOCKER_HEADLESS=1 bash "$HOME/.rcdocker/os/nethunter.sh" >/dev/null 2>&1 &' ; DESC='NetHunter SSH (2224)' ;;
    *) echo "Pilihan tidak valid"; exit 1 ;;
esac

cat > "$HOME/.termux/boot/start-rcdocker-specific" <<EOF2
#!/data/data/com.termux/files/usr/bin/bash
${CMD}
EOF2

chmod +x "$HOME/.termux/boot/start-rcdocker-specific"

echo -e "${GREEN}[✓] Auto start tersimpan untuk ${DESC}.${RESET}"
echo "Pastikan aplikasi Termux:Boot sudah terpasang."
pause_screen
