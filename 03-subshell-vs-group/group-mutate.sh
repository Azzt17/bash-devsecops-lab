#!/usr/bin/env bash

echo "=== [2] Eksperimen Command Group {...} ==="
APP_STATE="INIT"
echo "State Awal: $APP_STATE"

echo "------------------------------------------------"
# Membuka command group (Current Shell)
# Ingat: Wajib ada spasi setelah '{' dan diakhiri dengan ';'
{
  echo "  -> [Group] Menjalankan pengecekan pre-flight..."
  APP_STATE="READY_TO_DEPLOY"
  echo "  -> [Group] Nilai di dalam: $APP_STATE"
}

echo "------------------------------------------------"
echo "State Akhir (Di luar group): $APP_STATE"
echo "Pelajaran: Variabel berhasil dimutasi karena proses tidak di-fork."
