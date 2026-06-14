#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
print_header

echo -e "${YELLOW}[*] Menyiapkan SSH server di Termux...${RESET}"
pkg install -y openssh >/dev/null 2>&1 || true

if [ ! -f "$PREFIX/etc/ssh/sshd_config" ]; then
    echo -e "${RED}[x] sshd_config tidak ditemukan.${RESET}"
    exit 1
fi

if ! grep -q '^Port 8022' "$PREFIX/etc/ssh/sshd_config"; then
    sed -i 's/^#Port.*/Port 8022/' "$PREFIX/etc/ssh/sshd_config" 2>/dev/null || true
    grep -q '^Port 8022' "$PREFIX/etc/ssh/sshd_config" || echo 'Port 8022' >> "$PREFIX/etc/ssh/sshd_config"
fi

passwd
pkill sshd >/dev/null 2>&1 || true
sshd

USER_NAME="$(whoami)"
LOCAL_IP="$(ip route get 1.1.1.1 2>/dev/null | awk '/src/ {for(i=1;i<=NF;i++) if($i=="src") {print $(i+1); exit}}')"

echo ""
echo -e "${GREEN}[✓] SSH host Termux aktif di port 8022.${RESET}"
echo ""
echo "Contoh dari device lain di jaringan yang sama:"
echo "  ssh ${USER_NAME}@${LOCAL_IP:-<ip-android>} -p 8022"
echo ""
echo "Contoh dari Termux sendiri untuk test lokal:"
echo "  ssh ${USER_NAME}@127.0.0.1 -p 8022"

echo ""
pause_screen
