#!/usr/bin/env bash

echo "[PARENT] Memulai skrip utama"
echo "[PARENT] PID Skrip Utama: $$"

export DB_PASSWORD="SuperSecretPassword123!"
echo "[PARENT] Secret telah di export ke environtment"

echo "[PARENT] Memanggil eksternal tool (Child Process)..."

bash -c '
  echo " -> [CHILD] Sedang berjalan di Child Process"
  echo " -> [CHILD] PID Child: $$"
  echo " -> [CHILD] PPID (Parent PID): $PPID"
  echo " -> [CHILD] Mengekstrak secret dari memori /proc:"
  cat /proc/$$/environ | tr "\0" "\n" | grep "DB_PASSWORD"
'

echo "[PARENT] Selesai"
