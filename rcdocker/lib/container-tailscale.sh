#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
ensure_udocker

print_header
echo -e "${YELLOW}${BOLD}── Install / Start Tailscale di Container ──${RESET}"
echo ""

# List running containers
echo "Container yang tersedia:"
udocker ps 2>/dev/null | awk 'NR>1 {print NR-1")", $NF, "-", $(NF-1)}' || echo "Tidak ada container"
echo ""

read -r -p "Nama container (contoh: ubuntu-cli): " cname
if [ -z "$cname" ]; then
    echo -e "${RED}[x] Nama container tidak boleh kosong${RESET}"
    pause_screen
    exit 1
fi

echo ""
echo -e "${YELLOW}[*] Memeriksa container ${cname}...${RESET}"

# Check if container exists
if ! container_exists "$cname"; then
    echo -e "${RED}[x] Container ${cname} tidak ditemukan.${RESET}"
    pause_screen
    exit 1
fi

echo -e "${GREEN}[✓] Container ditemukan.${RESET}"
echo ""

echo "Pilih aksi:"
echo "  1) Install & Start Tailscale"
echo "  2) Start Tailscale saja"
echo "  3) Tailscale login (up)"
echo "  4) Status Tailscale"
echo "  0) Kembali"
echo ""
read -r -p "Pilihan [0-4]: " action

case "$action" in
    1)
        echo -e "${YELLOW}[*] Install & Start Tailscale di ${cname}...${RESET}"
        udocker run "$cname" /bin/bash -c '
set -e
export DEBIAN_FRONTEND=noninteractive

# Install Tailscale jika belum ada
if ! command -v tailscaled >/dev/null 2>&1; then
  echo "[*] Installing Tailscale..."
  curl -fsSL https://tailscale.com/install.sh | sh 2>/dev/null || {
    echo "[*] Downloading binary directly..."
    cd /tmp
    curl -fsSL -o tailscale.tgz "https://pkgs.tailscale.com/stable/tailscale_latest_arm64.tgz" 2>/dev/null && {
      tar xzf tailscale.tgz
      cp tailscale_*/tailscale tailscale_*/tailscaled /usr/local/bin/
      chmod +x /usr/local/bin/tailscale /usr/local/bin/tailscaled
    } || true
  }
fi

# Start tailscaled
mkdir -p /var/lib/tailscale /var/run/tailscale
pkill tailscaled 2>/dev/null || true
sleep 1
tailscaled --tun=userspace-networking \
  --state=/var/lib/tailscale/tailscaled.state \
  --socket=/var/run/tailscale/tailscaled.sock >/tmp/tailscaled.log 2>&1 &
sleep 2
echo "[*] tailscaled started"
echo ""
echo "Untuk login: tailscale up --ssh --accept-routes"
        '
        ;;
    2)
        echo -e "${YELLOW}[*] Start Tailscale di ${cname}...${RESET}"
        udocker run "$cname" /bin/bash -c '
set -e
mkdir -p /var/lib/tailscale /var/run/tailscale
pkill tailscaled 2>/dev/null || true
sleep 1
if command -v tailscaled >/dev/null 2>&1; then
  tailscaled --tun=userspace-networking \
    --state=/var/lib/tailscale/tailscaled.state \
    --socket=/var/run/tailscale/tailscaled.sock >/tmp/tailscaled.log 2>&1 &
  sleep 2
  echo "[*] tailscaled started"
else
  echo "[x] tailscaled tidak ditemukan. Install dulu (pilih opsi 1)."
fi
        '
        ;;
    3)
        echo -e "${YELLOW}[*] Tailscale login untuk ${cname}...${RESET}"
        echo -e "Jalankan perintah berikut di shell container:\n"
        echo "  tailscale up --ssh --accept-routes"
        echo ""
        # Try to run it
        udocker run "$cname" /bin/bash -c '
set -e
tailscale up --ssh --accept-routes 2>&1 || echo "Gagal: pastikan tailscaled sudah berjalan"
        ' || true
        ;;
    4)
        udocker run "$cname" /bin/bash -c '
set -e
echo "=== Tailscale Status ==="
tailscale status 2>&1 || echo "tailscaled belum berjalan atau belum login"
echo ""
echo "=== tailscaled process ==="
pgrep -x tailscaled && echo "tailscaled running" || echo "tailscaled not running"
        ' || true
        ;;
    0|*) exit 0 ;;
esac

echo ""
pause_screen
