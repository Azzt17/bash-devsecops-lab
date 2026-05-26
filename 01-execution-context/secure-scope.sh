#!/usr/bin/env bash

echo "[PARENT] Memulai Skrip Utama"
echo "[PARENT] PID Skrip Utama: $$"

LOCAL_SECRET="SecurePass456!"
echo "[PARENT] Secret disimpan secara lokal, tidak di-export"

echo "[PARENT] Memanggil Tool A (Tidak butuh secret)..."

bash -c '
    echo "  -> [CHILD A] Berjalan dengan PID: $$"
    echo "  -> [CHILD A] Mencari secret di environment:"
    cat /proc/$$/environ | tr "\0" "\n" | grep "LOCAL_SECRET" || echo "  -> [CHILD A] Aman: Secret tidak ditemukan!"
'

echo "[PARENT] Memanggil Tool B (Butuh secret)..."

INJECTED_SECRET=$LOCAL_SECRET bash -c '
    echo "  -> [CHILD B] Berjalan dengan PID: $$"
    echo "  -> [CHILD B] Mencari secret di environment:"
    cat /proc/$$/environ | tr "\0" "\n" | grep "INJECTED_SECRET"
'

echo "[PARENT] Selesai"
