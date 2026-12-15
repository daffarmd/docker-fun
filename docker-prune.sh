#!/bin/bash

# ==========================================
# Prune - dari DOCKER-BASIC.md
# ==========================================
#
# PENTING: prune menghapus data secara PERMANEN.
# Semua perintah penghapusan di script ini sengaja di-COMMENT,
# supaya tidak ada yang terhapus kalau script dijalankan tanpa sengaja.
# Mau eksekusi? Uncomment satu per satu dan pastikan paham apa yang dihapus.
# Semua perintah prune aslinya meminta konfirmasi (y/N) sebelum menghapus.

# Cek dulu berapa banyak "sampah" docker (read-only, aman, tidak menghapus)
docker system df

# Hapus semua container yang sudah stop (container running aman)
# docker container prune

# Hapus dangling image (yang tag nya <none>, sisa rebuild)
# docker image prune
# Bahaya: -a menghapus SEMUA image yang tidak dipakai container,
# akibatnya harus download ulang image
# docker image prune -a

# Hapus network yang tidak dipakai container mana pun
# docker network prune

# Hapus volume yang tidak terpakai -- PALING BERBAHAYA!
# Volume "tidak terpakai" bisa jadi berisi data penting,
# misal volume database yang containernya cuma sedang stop.
# Sejak Docker 23: default hanya anonymous volume,
# named volume baru dihapus kalau pakai -a
# docker volume prune
# docker volume prune -a

# Hapus build cache
# docker builder prune

# Hapus sekaligus: stopped container + unused network + dangling image + build cache
# (volume TIDAK ikut kecuali pakai --volumes)
# docker system prune
# Sangat berbahaya, volume juga ikut dihapus:
# docker system prune --volumes
