#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$SCRIPT_DIR/lib/common.sh"

require_supported_device
ensure_container "nethunter-cli" "kalilinux/kali-rolling:latest"

PORT="${PORT:-2224}"
HEADLESS="${NUXDOCKER_HEADLESS:-0}"

echo -e "${YELLOW}[*] NetHunter userspace (Kali Rolling) + SSH + Tailscale + Docker pada port ${PORT}${RESET}"

udocker run -p "${PORT}:22" "nethunter-cli" /bin/bash -lc "
set -e
export DEBIAN_FRONTEND=noninteractive
mkdir -p /opt/nuxdocker /run/sshd /var/lib/tailscale /var/run/tailscale
if [ ! -f /opt/nuxdocker/.cli-ready ]; then
  apt update -qq
  apt install -y -qq curl ca-certificates openssh-server iproute2 procps nano gnupg docker.io || true
  curl -fsSL https://tailscale.com/install.sh | sh >/tmp/tailscale-install.log 2>&1 || true
  echo 'root:kali' | chpasswd
  sed -i 's/^#\\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config || true
  grep -q '^PermitRootLogin yes' /etc/ssh/sshd_config || echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
  sed -i 's/^#\\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config || true
  grep -q '^PasswordAuthentication yes' /etc/ssh/sshd_config || echo 'PasswordAuthentication yes' >> /etc/ssh/sshd_config
  touch /opt/nuxdocker/.cli-ready
fi
command -v tailscaled >/dev/null 2>&1 || (curl -fsSL https://tailscale.com/install.sh | sh >/tmp/tailscale-install.log 2>&1 || true)
command -v docker >/dev/null 2>&1 || apt install -y -qq docker.io || true
pkill sshd >/dev/null 2>&1 || true
pkill tailscaled >/dev/null 2>&1 || true
mkdir -p /run/sshd /var/lib/tailscale /var/run/tailscale
/usr/sbin/sshd
tailscaled --tun=userspace-networking --state=/var/lib/tailscale/tailscaled.state --socket=/var/run/tailscale/tailscaled.sock >/tmp/tailscaled.log 2>&1 &
sleep 3
tailscale status >/tmp/tailscale-status.log 2>&1 || true
echo 'NetHunter userspace siap.'
echo 'SSH example : ssh root@127.0.0.1 -p ${PORT}'
echo 'Password    : kali'
echo 'Tailscale   : jalankan tailscale up --ssh --accept-routes bila ingin login Tailnet'
echo 'Docker      : docker --version (experimental di userspace)'
if [ '${HEADLESS}' = '1' ]; then
  echo 'Headless mode aktif.'
  while true; do sleep 3600; done
else
  exec /bin/bash
fi
"
