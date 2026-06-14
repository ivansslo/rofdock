#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$SCRIPT_DIR/lib/common.sh"

require_supported_device
print_header

echo "Pilih service autostart:"
echo "  1) Alpine SSH      (2221)"
echo "  2) Ubuntu SSH      (2223)"
echo "  3) NetHunter SSH   (2224)"
echo ""

read -r -p "Pilihan [1-3]: " choice

mkdir -p "$HOME/.termux/boot"

case "$choice" in
    1) CMD='nohup env PORT=2221 NUXDOCKER_HEADLESS=1 bash "$HOME/.nuxdocker/os/alpine.sh" >/dev/null 2>&1 &' ; DESC='Alpine SSH (2221)' ;;
    2) CMD='nohup env PORT=2223 NUXDOCKER_HEADLESS=1 bash "$HOME/.nuxdocker/os/ubuntu.sh" >/dev/null 2>&1 &' ; DESC='Ubuntu SSH (2223)' ;;
    3) CMD='nohup env PORT=2224 NUXDOCKER_HEADLESS=1 bash "$HOME/.nuxdocker/os/nethunter.sh" >/dev/null 2>&1 &' ; DESC='NetHunter SSH (2224)' ;;
    *) echo "Pilihan tidak valid"; exit 1 ;;
esac

cat > "$HOME/.termux/boot/start-nuxdocker-specific" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
${CMD}
EOF

chmod +x "$HOME/.termux/boot/start-nuxdocker-specific"

echo -e "${GREEN}[✓] Auto start tersimpan untuk ${DESC}.${RESET}"
echo "Pastikan aplikasi Termux:Boot sudah terpasang."
pause_screen
