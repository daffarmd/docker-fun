#!/bin/bash

# ==========================================
# Docker Image - dari DOCKER-BASIC.md
# ==========================================

# Melihat docker image yang ada di docker daemon
docker image ls

# Download docker image (tag = versi image-nya)
docker image pull namaimage:tag
# contoh:
docker image pull redis:latest

# Hapus docker image
docker image rm namaimage:tag
