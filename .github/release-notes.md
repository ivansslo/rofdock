## Highlights

- Menu Linux: **Alpine**, **Debian**, **Ubuntu**, **NetHunter**, **Parrot**
- VNC desktop untuk **Alpine**, **Debian**, **NetHunter**, dan **Parrot**
- Integrasi **Tailscale userspace** di setiap target Linux container
- Setup **SSH host Termux** + contoh koneksi
- APK wrapper khusus **Oppo F9 CPH1823**
- Splash screen dan tampilan APK yang lebih rapi

## Included in this release

- Installer utama: `install-nuxdocker.sh`
- Icon launcher Nuxdocker
- LICENSE owner `ivansslo`
- Workflow APK otomatis + auto versioning tag

## Quick install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/ivansslo/nuxdocker/main/install-nuxdocker.sh)
```

## Notes

- Runtime utama: **Termux + udocker**
- NetHunter di repo ini memakai **Kali Rolling userspace container**
- Build GitHub Actions menghasilkan APK debug siap uji dan rilis via tag
