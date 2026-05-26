#!/usr/bin/env bash

echo "=== [1] Eksperimen Subshell (...) ==="
SECRET_TOKEN="NILAI_AWAL"
echo "State Awal: $SECRET_TOKEN"

echo "------------------------------------------------"
# Membuka subshell (Child Process baru)
(
  echo "  -> [Subshell] Mengambil kredensial sementara dari Vault..."
  SECRET_TOKEN="TOKEN_RAHASIA_123"
  echo "  -> [Subshell] Nilai di dalam: $SECRET_TOKEN"
  # Lakukan operasi rahasia di sini...
)

echo "------------------------------------------------"
echo "State Akhir (Di luar subshell): $SECRET_TOKEN"
echo "Pelajaran: Jika kamu mengharapkan variabel berubah di sini, kamu terkena Silent Bug."
