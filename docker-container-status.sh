#!/bin/bash

# ==========================================
# Status Container - dari DOCKER-BASIC.md
# ==========================================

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
