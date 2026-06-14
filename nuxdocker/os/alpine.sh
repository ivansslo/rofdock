#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$SCRIPT_DIR/lib/common.sh"

require_supported_device
ensure_container "alpine-cli" "alpine:3.20"

PORT="${PORT:-2221}"
HEADLESS="${NUXDOCKER_HEADLESS:-0}"

echo -e "${YELLOW}[*] Alpine Linux + SSH + Tailscale pada port ${PORT}${RESET}"

udocker run -p "${PORT}:22" "alpine-cli" sh -lc "
set -e
export PATH=\$PATH:/usr/sbin:/sbin
mkdir -p /opt/nuxdocker /run/sshd /var/lib/tailscale /var/run/tailscale
if [ ! -f /opt/nuxdocker/.cli-ready ]; then
  apk update >/dev/null
  apk add --no-cache bash openssh curl ca-certificates iproute2 procps nano tailscale >/dev/null
  echo 'root:alpine' | chpasswd
  grep -q '^PermitRootLogin yes' /etc/ssh/sshd_config || echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
  sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config || true
  grep -q '^PasswordAuthentication yes' /etc/ssh/sshd_config || echo 'PasswordAuthentication yes' >> /etc/ssh/sshd_config
  touch /opt/nuxdocker/.cli-ready
fi
pkill sshd >/dev/null 2>&1 || true
pkill tailscaled >/dev/null 2>&1 || true
/usr/sbin/sshd
mkdir -p /var/lib/tailscale /var/run/tailscale
tailscaled --tun=userspace-networking --state=/var/lib/tailscale/tailscaled.state --socket=/var/run/tailscale/tailscaled.sock >/tmp/tailscaled.log 2>&1 &
sleep 3
tailscale status >/tmp/tailscale-status.log 2>&1 || true
echo 'Alpine siap.'
echo 'SSH example : ssh root@127.0.0.1 -p ${PORT}'
echo 'Password    : alpine'
echo 'Tailscale   : jalankan tailscale up --ssh --accept-routes bila ingin login Tailnet'
if [ '${HEADLESS}' = '1' ]; then
  echo 'Headless mode aktif.'
  while true; do sleep 3600; done
else
  exec /bin/sh
fi
"
