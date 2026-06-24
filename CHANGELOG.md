# Changelog

## 6.0.0 - Rebrand to Rcdocker

- Rebrand aplikasi dari Rofdock menjadi **Rcdocker**.
- Rename seluruh referensi, path, dan env variable dari `rofdock` ke `rcdocker`.
- Menambahkan menu **Install/Start Tailscaled** di dalam container udocker.
- Menambahkan menu **SSH ke container** untuk akses cepat dari Termux.
- Memperbarui file `.gitignore` dengan pola yang lebih lengkap.
- Menambahkan file `install-rcdocker.sh` sebagai installer utama.
- Memperbarui workflow GitHub Actions dengan nama baru `rcdocker`.
- Memperbarui lisensi dan informasi developer.

## 5.0.0 - Rofdock Premium Reset

- Rebrand aplikasi dari Nuxdocker menjadi Rofdock.
- Menghapus Alpine dari menu dan payload.
- Menghapus seluruh modul VNC.
- Menyusun ulang payload ke folder `rofdock/`.
- Menambahkan installer baru `install-rofdock.sh`.
- Memperbaiki workflow GitHub Actions untuk build APK.
- Menambahkan auto tag dan GitHub Release setiap build.
- Menambahkan mekanisme update yang selalu mengambil installer terbaru dari repo.
- Memperbarui README, release notes, SSH examples, branding icon, dan APK mockup.
