# Nuxdocker

[![Build APK](https://img.shields.io/github/actions/workflow/status/ivansslo/nuxdocker/build-apk.yml?branch=main&label=build%20apk)](https://github.com/ivansslo/nuxdocker/actions/workflows/build-apk.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-0F766E.svg)](LICENSE)
[![Device: Oppo F9 CPH1823](https://img.shields.io/badge/device-Oppo%20F9%20CPH1823-F59E0B.svg)](#device-support)
[![Runtime](https://img.shields.io/badge/runtime-Termux%20%2B%20udocker-111827.svg)](#install)

![Nuxdocker icon](branding/nuxdocker-icon.png)

Nuxdocker adalah repo ringkas dan dioptimalkan untuk **Oppo F9 CPH1823** berbasis **Termux + udocker** dengan **SSH**, **Tailscale userspace**, dan dukungan **Docker** (experimental).

## Preview APK

![Nuxdocker APK mockup](branding/nuxdocker-apk-mockup.png)

## Fitur utama (Optimized)

- Alpine Linux
- Ubuntu 22.04 (dengan Docker + Tailscale)
- NetHunter userspace (Kali Rolling) (dengan Docker + Tailscale)
- SSH host Termux + contoh koneksi
- Tailscale userspace di setiap target Linux
- Docker support di Ubuntu & NetHunter (userspace)
- Auto start service (optimized)
- APK wrapper khusus **CPH1823 only**
- **Tanpa Debian, Parrot, dan semua VNC** (dihilangkan untuk optimasi)

## Device support

Default hanya untuk:

- **Oppo F9**
- **CPH1823**

Bypass sementara untuk testing:

```bash
export NUXDOCKER_SKIP_DEVICE_CHECK=1
```

## Install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/ivansslo/nuxdocker/main/install-nuxdocker.sh)
```

## Menjalankan menu

```bash
bash ~/.nuxdocker/menu.sh
```

atau:

```bash
~/nuxdocker
```

## SSH quick examples

```bash
ssh root@127.0.0.1 -p 2221   # Alpine
ssh root@127.0.0.1 -p 2223   # Ubuntu
ssh root@127.0.0.1 -p 2224   # NetHunter
```

Host Termux:

```bash
ssh <username-termux>@<ip-android> -p 8022
```

Lihat juga:

- `docs/ssh-examples.txt`

## APK workflow

Workflow ada di:

- `.github/workflows/build-apk.yml`

Fungsinya:

- build APK debug otomatis
- auto versioning saat push tag
- generate release notes otomatis
- upload artifact dan GitHub Release saat tag

Contoh tag:

```bash
git tag v4.2.0
git push origin v4.2.0
```

## Struktur project

```text
.github/
branding/
docs/
nuxdocker/
install-nuxdocker.sh
README.md
LICENSE
```

## License

MIT License

Copyright (c) 2026 **ivansslo**
