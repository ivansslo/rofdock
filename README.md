# Rcdocker

[![Build APK](https://img.shields.io/github/actions/workflow/status/ivansslo/rcdocker/build-apk.yml?branch=main&label=build%20apk)](https://github.com/ivansslo/rcdocker/actions/workflows/build-apk.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-0F766E.svg)](LICENSE)
[![Device: Oppo F9 CPH1823](https://img.shields.io/badge/device-Oppo%20F9%20CPH1823-F59E0B.svg)](#device-support)
[![Runtime](https://img.shields.io/badge/runtime-Termux%20%2B%20udocker-111827.svg)](#install)

![Rcdocker icon](branding/rcdocker-icon.png)

**Rcdocker** adalah versi premium dan lebih rapi dari project container Termux berbasis **udocker** untuk **Oppo F9 CPH1823**. Fokus utama: Linux CLI, SSH, Tailscale userspace, Docker experimental, auto-start, update mudah, dan APK wrapper.

## Yang berubah

- Nama aplikasi/release diganti menjadi **Rcdocker**.
- **Alpine dihapus**.
- **Semua VNC dihapus**.
- Struktur payload dipindah ke folder `rcdocker/`.
- Installer utama menjadi `install-rcdocker.sh`.
- Workflow build diperbaiki agar otomatis membuat **tag + release** pada setiap build.
- Update menu selalu mengambil installer terbaru dari repo.

## Fitur utama

- Ubuntu 22.04 LTS + SSH + Tailscale + Docker experimental
- NetHunter userspace (Kali Rolling) + SSH + Tailscale + Docker experimental
- SSH host Termux + contoh koneksi
- Tailscale host Termux opsional
- SSH langsung ke container dari menu
- Install/Start Tailscale di dalam container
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
export RCDOCKER_SKIP_DEVICE_CHECK=1
```

## Install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/ivansslo/rcdocker/main/install-rcdocker.sh)
```

Jika repo baru berbeda, jalankan:

```bash
export RCDOCKER_REPO_URL="https://github.com/<owner>/<repo>.git"
export RCDOCKER_RAW_INSTALL_URL="https://raw.githubusercontent.com/<owner>/<repo>/main/install-rcdocker.sh"
bash <(curl -fsSL "$RCDOCKER_RAW_INSTALL_URL")
```

## Menjalankan menu

```bash
bash ~/.rcdocker/menu.sh
```

atau:

```bash
~/rcdocker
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

## Menu baru di v6.0.0

- **Install/Start Tailscale** di dalam container udocker (menu 15)
- **SSH ke container** langsung dari menu (menu 16)

## Update aplikasi

Dari menu Rcdocker pilih:

```text
22) Update Rcdocker
```

Updater menjalankan `install-rcdocker.sh` terbaru dari `RCDOCKER_RAW_INSTALL_URL`, sehingga aplikasi dapat selalu mengambil perubahan terakhir dari repo.

## APK workflow

Workflow ada di `.github/workflows/build-apk.yml`.

Fungsinya:

- build APK debug otomatis saat push ke `main` / `master`
- membuat tag otomatis untuk build branch, contoh `rcdocker-2026.06.14-25`
- membuat GitHub Release setiap build
- build dari tag manual seperti `v6.0.1`
- upload APK sebagai artifact dan release asset

Contoh release manual:

```bash
git tag v6.0.1
git push origin v6.0.1
```

## Struktur project

```text
.github/workflows/build-apk.yml   # CI build, tag, release
branding/                         # icon/mockup
docs/ssh-examples.txt             # contoh SSH
rcdocker/                         # payload Termux
  auto/                           # Termux:Boot scripts
  lib/                            # helper/menu modules
  os/                             # Ubuntu + NetHunter launchers
install-rcdocker.sh               # installer utama
README.md
LICENSE
```

## License

MIT License — Copyright (c) 2026 **ivansslo**
# rcdocker
