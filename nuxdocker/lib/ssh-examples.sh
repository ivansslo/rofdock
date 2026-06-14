#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/common.sh"

require_supported_device
print_header

USER_NAME="$(whoami)"
LOCAL_IP="$(ip route get 1.1.1.1 2>/dev/null | awk '/src/ {for(i=1;i<=NF;i++) if($i=="src") {print $(i+1); exit}}')"
TAIL_IP="$(tailscale ip -4 2>/dev/null | head -n 1 || true)"

cat <<EOF
Contoh koneksi SSH dari Termux ke container:

  Alpine     : ssh root@127.0.0.1 -p 2221
  Debian     : ssh root@127.0.0.1 -p 2222
  Ubuntu     : ssh root@127.0.0.1 -p 2223
  NetHunter  : ssh root@127.0.0.1 -p 2224
  Parrot     : ssh root@127.0.0.1 -p 2225

Password default:
  Alpine=alpine | Debian=debian | Ubuntu=ubuntu | NetHunter=kali | Parrot=parrot

Contoh koneksi SSH dari laptop / device lain ke host Termux:

  ssh ${USER_NAME}@${LOCAL_IP:-<ip-android>} -p 8022

Jika host Termux sudah login Tailscale:

  ssh ${USER_NAME}@${TAIL_IP:-<tailscale-ip>} -p 8022

Tips:
  1. Jalankan menu 10 untuk setup SSH host Termux.
  2. Jalankan menu 12 bila ingin host Termux masuk Tailnet.
  3. Di dalam container, cek Tailscale dengan: tailscale status
EOF

pause_screen
