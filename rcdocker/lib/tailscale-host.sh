#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
print_header

echo -e "${YELLOW}[*] Menyiapkan Tailscale di host Termux...${RESET}"
pkg install -y tailscale >/dev/null 2>&1 || true

if ! command -v tailscaled >/dev/null 2>&1; then
    echo -e "${RED}[x] tailscaled tidak tersedia dari pkg Termux.${RESET}"
    exit 1
fi

pkill tailscaled >/dev/null 2>&1 || true
mkdir -p "$HOME/.tailscale"
nohup tailscaled --tun=userspace-networking --statedir="$HOME/.tailscale" >/dev/null 2>&1 &
sleep 3

echo ""
echo "Lanjut login Tailnet dengan command berikut:"
echo "  tailscale up --accept-routes --ssh"
echo ""
echo "Setelah login, cek IP dengan:"
echo "  tailscale ip -4"

echo ""
pause_screen
