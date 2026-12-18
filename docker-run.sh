#!/bin/bash

# ==========================================
# Docker Run - Flag -d, -e, -p, -v
# ==========================================

# --- Pull image terlebih dahulu ---
docker image pull mysql:latest

# --- Menjalankan MySQL container dengan docker run ---
# -d             : Jalankan di background (detach), terminal tidak terkunci
# --name         : Beri nama container
# -e             : Set environment variable (bisa multiple)
# -p             : Port forwarding host:container (127.0.0.1 = hanya localhost)
# -v             : Mount named volume untuk data persisten
docker run -d \
    --name mysql-dev \
    -e MYSQL_ROOT_PASSWORD=rootpass \
    -e MYSQL_DATABASE=app_dev \
    -p 127.0.0.1:3306:3306 \
    -v mysql_dev_data:/var/lib/mysql \
    mysql:latest

# --- Cek container berjalan ---
docker container ls

# --- Cek log container ---
docker container logs mysql-dev

# --- Test koneksi ke MySQL dari host ---
# (pastikan mysql client terinstall di host)
# mysql -h 127.0.0.1 -P 3306 -u root -prootpass

# --- Stop dan hapus container (data di volume tetap aman) ---
# docker container stop mysql-dev
# docker container rm mysql-dev

# --- Hapus volume jika ingin menghapus data juga ---
# docker volume rm mysql_dev_data
