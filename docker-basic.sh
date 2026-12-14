#!/bin/bash

# ==========================================
# Docker Basic - script dari DOCKER-BASIC.md
# ==========================================

# --- Docker Install ---
# Cek versi docker, jika muncul Client dan Server maka install berhasil
docker version

# --- Docker Image ---
# Melihat docker image yang ada di docker daemon
docker image ls

# Download docker image (tag = versi image-nya)
docker image pull namaimage:tag
# contoh:
docker image pull redis:latest

# Hapus docker image
docker image rm namaimage:tag

# --- Docker Container ---
# Melihat semua container (yang berjalan dan tidak berjalan)
docker container ls -a

# Melihat container yang sedang berjalan saja
docker container ls

# Membuat container (secara default container tidak langsung berjalan)
docker container create --name namacontainer namaimage:tag

# Menjalankan container
docker container start containerID/namacontainer

# Stop container
docker container stop containerID/namacontainer

# Hapus container
docker container rm containerID/namacontainer

# --- Container Log ---
# Melihat log dari awal hingga akhir (untuk debugging)
docker container logs containerID/namacontainer

# Melihat log realtime
docker container logs -f containerID/namacontainer

# --- Container Exec ---
# Masuk ke dalam container untuk eksekusi kode program di dalamnya
# -i : argument interaktif, menjaga input tetap aktif
# -t : argument untuk alokasi pseudo-TTY (terminal akses)
# /bin/bash : contoh kode program yang terdapat dalam container
docker container exec -i -t containerID/namacontainer /bin/bash
