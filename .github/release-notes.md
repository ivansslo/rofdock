## Rofdock Release Highlights

- Rebrand aplikasi dari Nuxdocker menjadi **Rofdock**.
- Alpine dan seluruh modul VNC dihapus agar build lebih ringan dan fokus.
- Menu Linux dipadatkan: **Ubuntu 22.04 LTS** dan **NetHunter userspace (Kali Rolling)**.
- Integrasi SSH, Tailscale userspace, Docker experimental, auto-start, manager, dan update installer.
- Installer baru: `install-rofdock.sh` dengan dukungan env override untuk repo baru.
- GitHub Actions otomatis build APK, membuat tag, upload artifact, dan membuat GitHub Release setiap build.

## Quick install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/ivansslo/rofdock/main/install-rofdock.sh)
```

> Jika repo baru memakai owner/name berbeda, set `ROFDOCK_REPO_URL` dan `ROFDOCK_RAW_INSTALL_URL` sebelum menjalankan installer.
