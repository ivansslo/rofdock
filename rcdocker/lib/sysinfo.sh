#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
print_header

echo -e "${BOLD}System information${RESET}"
echo " Model         : $(getprop ro.product.model 2>/dev/null || echo unknown)"
echo " Android       : $(getprop ro.build.version.release 2>/dev/null || echo unknown)"
echo " CPU Arch      : $(uname -m)"
echo " Kernel        : $(uname -r)"
echo " RAM Free      : $(free -h 2>/dev/null | awk '/Mem:/ {print $4}' || echo unknown)"
echo " Storage Free  : $(df -h "$HOME" 2>/dev/null | awk 'END {print $4}' || echo unknown)"
echo " Battery       : $(termux-battery-status 2>/dev/null | tr '\n' ' ' || echo 'termux-api not available')"
echo " Device Check  : $(if is_supported_device; then echo PASS; else echo FAIL; fi)"
echo ""
if command -v udocker >/dev/null 2>&1; then
    echo -e "${BOLD}udocker containers${RESET}"
    udocker ps 2>/dev/null || true
fi
pause_screen
