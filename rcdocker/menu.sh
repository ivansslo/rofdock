#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/lib/common.sh"

require_supported_device

launch() {
    local script="$1" default_port="$2" port
    port="$(ask_port "$default_port")"
    echo ""
    echo -e "${GREEN}[*] Menjalankan $(basename "$script") di port ${port}...${RESET}"
    echo ""
    PORT="$port" bash "$script"
}

while true; do
    print_header

    echo -e "${YELLOW}${BOLD}── Linux CLI + SSH + Tailscale + Docker ──${RESET}"
    print_item 01 "Ubuntu 22.04 LTS" "SSH 2223"
    print_item 02 "NetHunter (Kali Rolling)" "SSH 2224"
    echo ""

    echo -e "${YELLOW}${BOLD}── Remote Access ──${RESET}"
    print_item 10 "Setup SSH host Termux" "Port 8022"
    print_item 11 "Contoh koneksi SSH" "Termux + container"
    print_item 12 "Tailscale host Termux" "Opsional"
    echo ""

    echo -e "${YELLOW}${BOLD}── Container ──${RESET}"
    print_item 15 "Install/Start Tailscale" "Di dalam container"
    print_item 16 "SSH ke container" "Akses cepat dari menu"
    echo ""

    echo -e "${YELLOW}${BOLD}── Auto Start ──${RESET}"
    print_item 13 "Multi Auto Start" "Ubuntu + NetHunter"
    print_item 14 "Auto Start specific service" "1 pilihan"
    echo ""

    echo -e "${YELLOW}${BOLD}── Management ──${RESET}"
    print_item 20 "Container manager" "List / shell / remove"
    print_item 21 "System info" "CPH1823 optimized"
    print_item 22 "Update Rcdocker" "Ambil versi terbaru"
    print_item 23 "About / License" "Owner ivansslo"
    print_item 00 "Exit" ""
    echo ""

    read -r -p "Select [00-23]: " choice
    case "$choice" in
        1|01) launch "$SCRIPT_DIR/os/ubuntu.sh" 2223 ;;
        2|02) launch "$SCRIPT_DIR/os/nethunter.sh" 2224 ;;
        10) bash "$SCRIPT_DIR/lib/setup-termux-ssh.sh" ;;
        11) bash "$SCRIPT_DIR/lib/ssh-examples.sh" ;;
        12) bash "$SCRIPT_DIR/lib/tailscale-host.sh" ;;
        13) bash "$SCRIPT_DIR/auto/multi-autostart.sh" ;;
        14) bash "$SCRIPT_DIR/auto/specific-autostart.sh" ;;
        15) bash "$SCRIPT_DIR/lib/container-tailscale.sh" ;;
        16) bash "$SCRIPT_DIR/lib/container-ssh.sh" ;;
        20) bash "$SCRIPT_DIR/lib/manager.sh" ;;
        21) bash "$SCRIPT_DIR/lib/sysinfo.sh" ;;
        22) bash "$SCRIPT_DIR/lib/update.sh" ;;
        23)
            print_header
            echo -e "${BOLD}Rcdocker${RESET}"
            echo "Owner  : ivansslo"
            echo "Device : Oppo F9 CPH1823 only"
            echo "Repo   : $REPO_URL"
            echo "License: lihat file LICENSE"
            echo ""
            echo "Fitur baru v6.0.0:"
            echo "  - Install/Start Tailscale di container"
            echo "  - SSH ke container dari menu"
            echo ""
            echo "Catatan: Alpine dan VNC sudah dihapus untuk build yang lebih ringan."
            pause_screen
            ;;
        0|00|q|Q) echo -e "\nBye.\n"; exit 0 ;;
        *) echo -e "${RED}Pilihan tidak valid.${RESET}"; sleep 1 ;;
    esac
done
