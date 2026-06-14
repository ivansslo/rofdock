#!/data/data/com.termux/files/usr/bin/bash

APP_NAME="Nuxdocker"
VERSION="4.1.0"
INSTALL_DIR="$HOME/.nuxdocker"
SUPPORTED_MODEL="CPH1823"
REPO_URL="https://github.com/ivansslo/nuxdocker.git"
RAW_INSTALL_URL="https://raw.githubusercontent.com/ivansslo/nuxdocker/main/install-nuxdocker.sh"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
DIM='\033[2m'
RESET='\033[0m'

get_device_summary() {
    local model device product android
    model="$(getprop ro.product.model 2>/dev/null || true)"
    device="$(getprop ro.product.device 2>/dev/null || true)"
    product="$(getprop ro.build.product 2>/dev/null || true)"
    android="$(getprop ro.build.version.release 2>/dev/null || true)"
    echo "Model=${model:-unknown} | Device=${device:-unknown} | Product=${product:-unknown} | Android=${android:-unknown}"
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

    clear
    echo -e "${RED}${BOLD}[x] Device tidak didukung.${RESET}"
    echo -e "${YELLOW}Nuxdocker dikunci hanya untuk Oppo F9 CPH1823.${RESET}"
    echo -e "${DIM}$(get_device_summary)${RESET}"
    echo ""
    echo "Jika Anda sedang testing di device lain, gunakan override sementara:"
    echo "  export NUXDOCKER_SKIP_DEVICE_CHECK=1"
    exit 1
}

print_header() {
    local count model
    model="$(getprop ro.product.model 2>/dev/null || echo unknown)"
    if command -v udocker >/dev/null 2>&1; then
        count="$(udocker ps 2>/dev/null | awk 'NR>1 {c++} END {print c+0}')"
    else
        count="0"
    fi

    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║                    Nuxdocker v4.1.0                    ║"
    echo "║     Oppo F9 CPH1823 • SSH • VNC • Tailscale Ready      ║"
    echo "╚══════════════════════════════════════════════════════════╝"
    echo -e "${RESET}"
    echo -e " Device     : ${BOLD}${model}${RESET}"
    echo -e " Owner      : ${BOLD}ivansslo${RESET}"
    echo -e " Containers : ${BOLD}${count}${RESET}"
    echo -e " Install    : ${BOLD}${INSTALL_DIR}${RESET}"
    echo ""
}

print_item() {
    printf " ${CYAN}${BOLD}[%2s]${RESET} %-30s ${DIM}%s${RESET}\n" "$1" "$2" "$3"
}

pause_screen() {
    echo ""
    read -r -p "Press Enter to continue..." _
}

ask_port() {
    local def="$1" val
    read -r -p "Port [default ${def}]: " val
    if [[ "$val" =~ ^[0-9]+$ ]] && [ "$val" -gt 1023 ] && [ "$val" -lt 65535 ]; then
        echo "$val"
    else
        echo "$def"
    fi
}

ensure_udocker() {
    if command -v udocker >/dev/null 2>&1; then
        return 0
    fi

    if [ -x "$INSTALL_DIR/install-udocker.sh" ]; then
        bash "$INSTALL_DIR/install-udocker.sh"
    else
        echo -e "${RED}[x] udocker installer tidak ditemukan.${RESET}"
        exit 1
    fi
}

container_exists() {
    udocker inspect "$1" >/dev/null 2>&1 || \
    udocker ps 2>/dev/null | awk 'NR>1 {print $1}' | grep -qx "$1"
}

ensure_container() {
    local name="$1" image="$2"
    ensure_udocker
    if container_exists "$name"; then
        return 0
    fi

    echo -e "${YELLOW}[*] Pulling image ${image}...${RESET}"
    udocker pull "$image"
    echo -e "${YELLOW}[*] Creating container ${name}...${RESET}"
    udocker create --name="$name" "$image"
}

open_shell_hint() {
    local shell_path="$1"
    echo -e "${DIM}Masuk ulang ke container:${RESET} udocker run <nama-container> ${shell_path}"
}
