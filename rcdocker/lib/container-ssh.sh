#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
ensure_udocker

print_header
echo -e "${YELLOW}${BOLD}── SSH ke Container ──${RESET}"
echo ""

# List containers and their ports
echo "Container yang tersedia:"
echo ""
udocker ps 2>/dev/null | awk 'NR>1 {print "  " NR-1".", $NF, "(" $(NF-1) ")"}' || echo "  Tidak ada container"
echo ""

# Known default ports
echo "Port default:"
echo "  Ubuntu 22.04   : 2223"
echo "  NetHunter/Kali : 2224"
echo ""

read -r -p "Nama container (atau kosong untuk keluar): " cname
if [ -z "$cname" ]; then
    exit 0
fi

# Check if container exists
if ! container_exists "$cname"; then
    echo -e "${RED}[x] Container ${cname} tidak ditemukan.${RESET}"
    pause_screen
    exit 1
fi

echo ""
echo "Pilih metode koneksi:"
echo "  1) SSH (jika container sudah running dengan SSH server)"
echo "  2) Shell langsung (udocker run)"
echo "  0) Kembali"
echo ""
read -r -p "Pilihan [0-2]: " conn_method

case "$conn_method" in
    1)
        # SSH method
        default_port=2223
        [[ "$cname" == *"kali"* || "$cname" == *"nethunter"* ]] && default_port=2224
        
        read -r -p "Port SSH [${default_port}]: " port
        port="${port:-$default_port}"
        
        default_user="root"
        [[ "$cname" == *"kali"* || "$cname" == *"nethunter"* ]] && default_pass="kali" || default_pass="ubuntu"
        
        echo ""
        echo -e "${YELLOW}[*] Mencoba SSH ke ${cname} di port ${port}...${RESET}"
        echo -e "Password default: ${BOLD}${default_pass}${RESET}"
        echo ""
        
        # Check if port is open
        if timeout 2 bash -c "echo >/dev/tcp/127.0.0.1/${port}" 2>/dev/null; then
            echo -e "${GREEN}[✓] Port ${port} terbuka.${RESET}"
            echo "Menjalankan SSH... (password: ${default_pass})"
            echo ""
            sleep 1
            ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null "root@127.0.0.1" -p "$port"
        else
            echo -e "${RED}[x] Port ${port} tidak terbuka.${RESET}"
            echo "Pastikan container sudah dijalankan dengan port mapping."
            echo "Gunakan menu 01/02 untuk menjalankan container."
        fi
        ;;
    2)
        # Direct shell
        echo ""
        echo -e "${YELLOW}[*] Membuka shell di container ${cname}...${RESET}"
        echo "(Ctrl+D untuk keluar)"
        echo ""
        udocker run --user=root "$cname" /bin/bash 2>/dev/null || udocker run "$cname" /bin/sh
        ;;
    0|*) exit 0 ;;
esac

echo ""
pause_screen
