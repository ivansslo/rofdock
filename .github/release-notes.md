## Rcdocker Release Highlights

- Rebrand aplikasi dari Rofdock menjadi **Rcdocker**.
- Alpine dan seluruh modul VNC dihapus agar build lebih ringan dan fokus.
- Menu Linux dipadatkan: **Ubuntu 22.04 LTS** dan **NetHunter userspace (Kali Rolling)**.
- Integrasi SSH, Tailscale userspace, Docker experimental, auto-start, manager, dan update installer.
- **Baru**: Install/Start Tailscale langsung di dalam container udocker.
- **Baru**: SSH langsung ke container dari menu Rcdocker.
- Installer baru: `install-rcdocker.sh` dengan dukungan env override untuk repo baru.
- GitHub Actions otomatis build APK, membuat tag, upload artifact, dan membuat GitHub Release setiap build.

## Quick install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/ivansslo/rcdocker/main/install-rcdocker.sh)
```

> Jika repo baru memakai owner/name berbeda, set `RCDOCKER_REPO_URL` dan `RCDOCKER_RAW_INSTALL_URL` sebelum menjalankan installer.
