# Rofdock

[![Build APK](https://img.shields.io/github/actions/workflow/status/ivansslo/rofdock/build-apk.yml?branch=main&label=build%20apk)](https://github.com/ivansslo/rofdock/actions/workflows/build-apk.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-0F766E.svg)](LICENSE)
[![Device: Oppo F9 CPH1823](https://img.shields.io/badge/device-Oppo%20F9%20CPH1823-F59E0B.svg)](#device-support)
[![Runtime](https://img.shields.io/badge/runtime-Termux%20%2B%20udocker-111827.svg)](#install)

![Rofdock icon](branding/rofdock-icon.png)

**Rofdock** adalah versi premium dan lebih rapi dari project container Termux berbasis **udocker** untuk **Oppo F9 CPH1823**. Fokus utama: Linux CLI, SSH, Tailscale userspace, Docker experimental, auto-start, update mudah, dan APK wrapper.

## Yang berubah

- Nama aplikasi/release diganti menjadi **Rofdock**.
- **Alpine dihapus**.
- **Semua VNC dihapus**.
- Struktur payload dipindah ke folder `rofdock/`.
- Installer utama menjadi `install-rofdock.sh`.
- Workflow build diperbaiki agar otomatis membuat **tag + release** pada setiap build.
- Update menu selalu mengambil installer terbaru dari repo.

## Fitur utama

- Ubuntu 22.04 LTS + SSH + Tailscale + Docker experimental
- NetHunter userspace (Kali Rolling) + SSH + Tailscale + Docker experimental
- SSH host Termux + contoh koneksi
- Tailscale host Termux opsional
- Auto start via Termux:Boot
- Container manager sederhana
- System info khusus CPH1823
- APK wrapper Android dengan tombol copy installer dan open Termux

## Device support

Default hanya untuk:

- **Oppo F9**
- **CPH1823**

Bypass sementara untuk testing:

```bash
export ROFDOCK_SKIP_DEVICE_CHECK=1
```

## Install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/ivansslo/rofdock/main/install-rofdock.sh)
```

Jika repo baru berbeda, jalankan:

```bash
export ROFDOCK_REPO_URL="https://github.com/<owner>/<repo>.git"
export ROFDOCK_RAW_INSTALL_URL="https://raw.githubusercontent.com/<owner>/<repo>/main/install-rofdock.sh"
bash <(curl -fsSL "$ROFDOCK_RAW_INSTALL_URL")
```

## Menjalankan menu

```bash
bash ~/.rofdock/menu.sh
```

atau:

```bash
~/rofdock
```

## SSH quick examples

```bash
ssh root@127.0.0.1 -p 2223   # Ubuntu, password: ubuntu
ssh root@127.0.0.1 -p 2224   # NetHunter/Kali, password: kali
```

Host Termux:

```bash
ssh <username-termux>@<ip-android> -p 8022
```

Lihat juga `docs/ssh-examples.txt`.

## Update aplikasi

Dari menu Rofdock pilih:

```text
22) Update Rofdock
```

Updater menjalankan `install-rofdock.sh` terbaru dari `ROFDOCK_RAW_INSTALL_URL`, sehingga aplikasi dapat selalu mengambil perubahan terakhir dari repo.

## APK workflow

Workflow ada di `.github/workflows/build-apk.yml`.

Fungsinya:

- build APK debug otomatis saat push ke `main` / `master`
- membuat tag otomatis untuk build branch, contoh `rofdock-2026.06.14-25`
- membuat GitHub Release setiap build
- build dari tag manual seperti `v5.0.1`
- upload APK sebagai artifact dan release asset

Contoh release manual:

```bash
git tag v5.0.1
git push origin v5.0.1
```

## Struktur project

```text
.github/workflows/build-apk.yml   # CI build, tag, release
branding/                         # icon/mockup
_docs/                            # reserved optional docs jika diperlukan
docs/ssh-examples.txt             # contoh SSH
rofdock/                          # payload Termux
  auto/                           # Termux:Boot scripts
  lib/                            # helper/menu modules
  os/                             # Ubuntu + NetHunter launchers
install-rofdock.sh                # installer utama
README.md
LICENSE
```

## License

MIT License — Copyright (c) 2026 **ivansslo**
# rofdock
