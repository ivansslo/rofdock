#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

APP_NAME="Nuxdocker"
VERSION="4.1.0"
INSTALL_DIR="$HOME/.nuxdocker"
REPO_URL="https://github.com/ivansslo/nuxdocker.git"
RAW_INSTALL_URL="https://raw.githubusercontent.com/ivansslo/nuxdocker/main/install-nuxdocker.sh"
SUPPORTED_MODEL="CPH1823"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

print_header() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║                    Nuxdocker v4.1.0                    ║"
    echo "║   Oppo F9 CPH1823 • NetHunter • Parrot • VNC • SSH     ║"
    echo "╚══════════════════════════════════════════════════════════╝"
    echo -e "${RESET}"
}

is_supported_device() {
    if [ "${NUXDOCKER_SKIP_DEVICE_CHECK:-0}" = "1" ]; then
        return 0
    fi
    local fingerprint
    fingerprint="$(getprop ro.product.model 2>/dev/null || true) $(getprop ro.product.device 2>/dev/null || true) $(getprop ro.build.product 2>/dev/null || true)"
    case "$fingerprint" in
        *CPH1823*) return 0 ;;
        *) return 1 ;;
    esac
}

require_supported_device() {
    if is_supported_device; then
        return 0
    fi
    echo -e "${RED}${BOLD}[x] Device tidak didukung.${RESET}"
    echo -e "${YELLOW}Installer ini hanya untuk Oppo F9 CPH1823.${RESET}"
    echo "Gunakan export NUXDOCKER_SKIP_DEVICE_CHECK=1 hanya untuk testing."
    exit 1
}

install_deps() {
    echo -e "${YELLOW}[*] Installing dependencies...${RESET}"
    pkg update -y >/dev/null 2>&1 || true
    pkg install -y git curl wget openssh python python-pip proot termux-api >/dev/null 2>&1 || true
}

resolve_source_dir() {
    if [ -d "$SCRIPT_DIR/nuxdocker" ]; then
        echo "$SCRIPT_DIR"
        return 0
    fi

    local tmp_dir
    tmp_dir="$(mktemp -d)"
    echo -e "${YELLOW}[*] Cloning repository source...${RESET}" >&2
    git clone --depth 1 "$REPO_URL" "$tmp_dir/repo" >/dev/null 2>&1
    echo "$tmp_dir/repo"
}

copy_payload() {
    local src_root="$1"
    mkdir -p "$INSTALL_DIR"
    rm -rf "$INSTALL_DIR/os" "$INSTALL_DIR/vnc" "$INSTALL_DIR/lib" "$INSTALL_DIR/auto"
    cp -R "$src_root/nuxdocker/"* "$INSTALL_DIR/"
    mkdir -p "$INSTALL_DIR/docs"
    [ -f "$src_root/README.md" ] && cp "$src_root/README.md" "$INSTALL_DIR/README.md"
    [ -f "$src_root/LICENSE" ] && cp "$src_root/LICENSE" "$INSTALL_DIR/LICENSE"
    [ -f "$src_root/docs/ssh-examples.txt" ] && cp "$src_root/docs/ssh-examples.txt" "$INSTALL_DIR/docs/ssh-examples.txt"
    chmod +x "$INSTALL_DIR/menu.sh" "$INSTALL_DIR/install-udocker.sh"
    find "$INSTALL_DIR/os" "$INSTALL_DIR/vnc" "$INSTALL_DIR/lib" "$INSTALL_DIR/auto" -type f -name '*.sh' -exec chmod +x {} +
}

install_udocker_runtime() {
    echo -e "${YELLOW}[*] Preparing udocker...${RESET}"
    bash "$INSTALL_DIR/install-udocker.sh"
}

create_shortcut() {
    cat > "$HOME/nuxdocker" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
bash "$INSTALL_DIR/menu.sh"
EOF
    chmod +x "$HOME/nuxdocker"
}

finish() {
    print_header
    echo -e "${GREEN}[✓] Instalasi selesai.${RESET}"
    echo ""
    echo "Jalankan menu:"
    echo -e "  ${CYAN}bash $INSTALL_DIR/menu.sh${RESET}"
    echo -e "  ${CYAN}~/nuxdocker${RESET}"
    echo ""
    echo "Fitur utama:"
    echo "  • Alpine / Debian / Ubuntu / NetHunter / Parrot"
    echo "  • Semua pilihan Linux terintegrasi Tailscale userspace"
    echo "  • VNC menu untuk Alpine / Debian / NetHunter / Parrot"
    echo "  • SSH examples untuk Termux host dan container"
    echo "  • Device lock khusus Oppo F9 CPH1823"
    echo ""
    echo "Owner / License: ivansslo"
}

main() {
    print_header
    require_supported_device
    install_deps
    local src_root
    src_root="$(resolve_source_dir)"
    copy_payload "$src_root"
    install_udocker_runtime
    create_shortcut
    finish
}

main "$@"
