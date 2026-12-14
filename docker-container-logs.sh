#!/bin/bash

# ==========================================
# Container Log - dari DOCKER-BASIC.md
# ==========================================

# Melihat log dari awal hingga akhir (untuk debugging)
docker container logs containerID/namacontainer

# Melihat log realtime
docker container logs -f containerID/namacontainer
