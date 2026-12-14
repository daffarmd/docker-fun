#!/bin/bash

# ==========================================
# Container Exec - dari DOCKER-BASIC.md
# ==========================================

# Masuk ke dalam container untuk eksekusi kode program di dalamnya
# -i : argument interaktif, menjaga input tetap aktif
# -t : argument untuk alokasi pseudo-TTY (terminal akses)
# /bin/bash : contoh kode program yang terdapat dalam container
docker container exec -i -t containerID/namacontainer /bin/bash
