#!/bin/bash
# update-site.sh
# Script otomatis untuk update website Rangkiang Advisory.
# Cara pakai: setiap kali Claude kirim file baru di chat, download filenya,
# lalu jalankan: ./update-site.sh
# Script ini otomatis mencari file rangkiang-advisory-website*.html paling baru
# di folder Downloads, menyalinnya ke project, lalu commit + push ke GitHub.

set -e

DOWNLOADS="$HOME/Downloads"
PROJECT="$HOME/Downloads/rangkiang-advisory"

echo "🔍 Mencari file terbaru di Downloads..."

LATEST=$(ls -t "$DOWNLOADS"/rangkiang-advisory-website*.html 2>/dev/null | head -1)

if [ -z "$LATEST" ]; then
  echo "❌ Tidak ditemukan file 'rangkiang-advisory-website*.html' di $DOWNLOADS"
  echo "   Pastikan sudah download file dari chat terlebih dahulu."
  exit 1
fi

FILE_AGE_SEC=$(( $(date +%s) - $(stat -f %m "$LATEST" 2>/dev/null || stat -c %Y "$LATEST") ))
if [ "$FILE_AGE_SEC" -gt 900 ]; then
  echo "⚠️  Peringatan: file ini didownload $(( FILE_AGE_SEC / 60 )) menit yang lalu."
  echo "   File: $LATEST"
  read -p "   Lanjutkan pakai file ini? (y/n) " CONFIRM
  if [ "$CONFIRM" != "y" ]; then
    echo "Dibatalkan. Download file baru dari chat dulu, lalu jalankan ulang script ini."
    exit 1
  fi
fi

echo "✅ File terbaru: $LATEST"

if [ ! -d "$PROJECT" ]; then
  echo "❌ Folder project tidak ditemukan: $PROJECT"
  exit 1
fi

cp "$LATEST" "$PROJECT/index.html"
cd "$PROJECT"

git add .

if git diff --cached --quiet; then
  echo "ℹ️  Tidak ada perubahan dibanding versi terakhir yang sudah di-push."
  echo "   (File yang didownload isinya sama persis dengan yang sudah live)"
  exit 0
fi

TIMESTAMP=$(date '+%Y-%m-%d %H:%M')
git commit -m "Update website - $TIMESTAMP"
git push

echo ""
echo "🚀 Selesai! Perubahan sudah dikirim ke GitHub."
echo "   Cloudflare akan build ulang otomatis dalam 10-30 detik."
echo "   Cek: https://rangkiangadvisory.faruqmhd.
./update-site.sh
cat > update-site.sh << 'EOF'
#!/bin/bash
# update-site.sh
# Script otomatis untuk update website Rangkiang Advisory.
# Cara pakai: setiap kali Claude kirim file baru di chat, download filenya,
# lalu jalankan: ./update-site.sh
# Script ini otomatis mencari file rangkiang-advisory-website*.html paling baru
# di folder Downloads, menyalinnya ke project, lalu commit + push ke GitHub.

set -e

DOWNLOADS="$HOME/Downloads"
PROJECT="$HOME/Downloads/rangkiang-advisory"

echo "🔍 Mencari file terbaru di Downloads..."

LATEST=$(ls -t "$DOWNLOADS"/rangkiang-advisory-website*.html 2>/dev/null | head -1)

if [ -z "$LATEST" ]; then
  echo "❌ Tidak ditemukan file 'rangkiang-advisory-website*.html' di $DOWNLOADS"
  echo "   Pastikan sudah download file dari chat terlebih dahulu."
  exit 1
fi

FILE_AGE_SEC=$(( $(date +%s) - $(stat -f %m "$LATEST" 2>/dev/null || stat -c %Y "$LATEST") ))
if [ "$FILE_AGE_SEC" -gt 900 ]; then
  echo "⚠️  Peringatan: file ini didownload $(( FILE_AGE_SEC / 60 )) menit yang lalu."
  echo "   File: $LATEST"
  read -p "   Lanjutkan pakai file ini? (y/n) " CONFIRM
  if [ "$CONFIRM" != "y" ]; then
    echo "Dibatalkan. Download file baru dari chat dulu, lalu jalankan ulang script ini."
    exit 1
  fi
fi

echo "✅ File terbaru: $LATEST"

if [ ! -d "$PROJECT" ]; then
  echo "❌ Folder project tidak ditemukan: $PROJECT"
  exit 1
fi

cp "$LATEST" "$PROJECT/index.html"
cd "$PROJECT"

git add .

if git diff --cached --quiet; then
  echo "ℹ️  Tidak ada perubahan dibanding versi terakhir yang sudah di-push."
  echo "   (File yang didownload isinya sama persis dengan yang sudah live)"
  exit 0
fi

TIMESTAMP=$(date '+%Y-%m-%d %H:%M')
git commit -m "Update website - $TIMESTAMP"
git push

echo ""
echo "🚀 Selesai! Perubahan sudah dikirim ke GitHub."
echo "   Cloudflare akan build ulang otomatis dalam 10-30 detik."
echo "   Cek: https://rangkiangadvisory.faruqmhd.workers.dev"
