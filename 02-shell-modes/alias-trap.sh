#!/usr/bin/env bash

echo "=== [1] Pengecekan Mode Shell ==="

# Mengecek apakah mode "interactive" ('i') aktif di opsi shell saat ini ($-)
if [[ $- == *i* ]]; then
  echo "STATUS: Interactive Shell (Seperti terminal lokalmu)"
else
  echo "STATUS: Non-Interactive Shell (Seperti CI/CD Runner)"
fi

echo "------------------------------------------------"
echo "=== [2] Mengeksekusi Perintah Keseharian ==="
echo "Mencoba menjalankan alias 'll' (ls -l)..."

# Perintah ini biasanya jalan mulus di terminal lokal,
# tapi bagaimana jika di dalam script?
ll

echo "------------------------------------------------"
echo "Selesai."

# gunakan ./alias-trap.sh utk pengujian run via script
# dan "bash -i ./alias-trap.sh" utk memaksa run menggunakan terminal
# ini mensimulasikan perbedaan mode shell di lingkungan production menggunakan terminal dan di pipeline CI pada umumnya
