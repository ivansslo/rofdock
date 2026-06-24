#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
print_header

echo -e "${YELLOW}[*] Update Rcdocker akan menjalankan installer terbaru dari repo.${RESET}"
echo "Source: $RAW_INSTALL_URL"
read -r -p "Lanjutkan? [Y/n]: " ans
ans="${ans:-Y}"
case "$ans" in
    n|N) exit 0 ;;
    *) bash <(curl -fsSL "$RAW_INSTALL_URL") ;;
esac
