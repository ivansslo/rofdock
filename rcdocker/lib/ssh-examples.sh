#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
print_header

echo -e "${BOLD}Rcdocker SSH examples${RESET}"
echo ""
echo "Container lokal di Android/Termux:"
echo "  Ubuntu 22.04   : ssh root@127.0.0.1 -p 2223"
echo "  NetHunter/Kali : ssh root@127.0.0.1 -p 2224"
echo ""
echo "Password default:"
echo "  Ubuntu=ubuntu | NetHunter/Kali=kali"
echo ""
echo "Host Termux:"
echo "  ssh <username-termux>@<ip-android> -p 8022"
echo ""
echo "Tailscale container:"
echo "  tailscale up --ssh --accept-routes"
echo ""
pause_screen
