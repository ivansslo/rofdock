#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
ensure_udocker

while true; do
    print_header
    echo -e "${BOLD}Container manager${RESET}"
    echo ""
    udocker ps 2>/dev/null || true
    echo ""
    echo "1) Refresh list"
    echo "2) Shell ke container"
    echo "3) Hapus container"
    echo "0) Kembali"
    echo ""
    read -r -p "Pilih: " act
    case "$act" in
        1) ;;
        2)
            read -r -p "Nama container: " cname
            read -r -p "Shell [/bin/bash atau /bin/sh]: " cshell
            cshell="${cshell:-/bin/bash}"
            udocker run "$cname" "$cshell" || udocker run "$cname" /bin/sh || true
            ;;
        3)
            read -r -p "Nama container yang dihapus: " cname
            udocker rm "$cname" || true
            echo "[✓] Selesai"
            sleep 1
            ;;
        0) exit 0 ;;
        *) echo "Pilihan tidak valid"; sleep 1 ;;
    esac
done
