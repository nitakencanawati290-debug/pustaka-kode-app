# Pustaka Kode: jadi aplikasi Android lewat Termux + GitHub Actions

Web `www/index.html` dibungkus Capacitor (WebView), lalu GitHub Actions membangun APK-nya.
Anda cukup memakai HP: Termux untuk mengirim kode, GitHub untuk membangun.

## Langkah satu kali
1. Pasang Termux dari F-Droid (versi Play Store sudah usang).
2. Siapkan akun GitHub gratis.
3. Di Termux:
   ```
   pkg install -y unzip
   termux-setup-storage
   cp ~/storage/downloads/pustaka-kode-app.zip ~
   unzip pustaka-kode-app.zip && cd pustaka-kode-app
   bash termux-setup.sh pustaka-kode-app
   ```
   Skrip memasang git dan gh, meminta login GitHub, lalu membuat repo dan mengirim kode.

## Mengambil APK
- Tunggu build selesai (sekitar 5 sampai 8 menit): `gh run watch`
- Unduh ke HP: `gh run download -n pustaka-kode-apk -D ~/storage/downloads`
- Buka berkas `pustaka-kode.apk` dari aplikasi File, izinkan "pasang dari sumber ini", lalu pasang.

Atau buka repo di browser: tab Actions, pilih run terbaru, unduh artefak `pustaka-kode-apk`.

## Merilis versi bernomor
```
git tag v1.0.0 && git push origin v1.0.0
```
APK akan muncul di halaman Releases repo, bisa diunduh langsung dari HP.

## Memperbarui isi aplikasi
Ganti `www/index.html`, lalu:
```
git add -A && git commit -m "perbarui isi" && git push
```
Build berjalan otomatis.

## Mengubah nama, ikon, ID aplikasi
- Nama dan ID paket: `capacitor.config.json` (`appName`, `appId`).
- Ikon: ganti `assets/icon-only.png` (1024x1024) dan `assets/splash.png` (2732x2732).

## Catatan
- APK yang dihasilkan bertipe debug: cukup untuk dipakai sendiri, belum bisa diunggah ke Play Store (perlu tanda tangan rilis).
- Isi buku, kode, dan halaman terakhir tersimpan di perangkat dan berjalan tanpa internet.
- Font Google dan pratinjau Tailwind butuh internet. Tanpa internet, font memakai cadangan sistem dan pratinjau Tailwind tidak tampil.
- Tombol "Pasang app" di dalam aplikasi hanya relevan untuk versi web, aman diabaikan di APK.
