#!/data/data/com.termux/files/usr/bin/bash
# Jalankan di dalam folder proyek:  bash termux-setup.sh nama-repo
set -e
REPO="${1:-pustaka-kode-app}"
pkg update -y
pkg install -y git gh
if ! gh auth status >/dev/null 2>&1; then
  echo "Login GitHub: pilih GitHub.com, HTTPS, lalu Login with a web browser"
  gh auth login
fi
git config --global user.name  >/dev/null || git config --global user.name  "Pustaka Kode"
git config --global user.email >/dev/null || git config --global user.email "kode@example.com"
[ -d .git ] || git init -b main
git add -A
git commit -m "Pustaka Kode: proyek awal" || true
gh repo create "$REPO" --public --source=. --remote=origin --push
echo ""
echo "Selesai. Build berjalan di tab Actions repo $REPO."
echo "Pantau:  gh run watch"
echo "Unduh :  gh run download -n pustaka-kode-apk -D ~/storage/downloads"
