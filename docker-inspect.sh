#!/bin/bash

# ==========================================
# Inspect - dari DOCKER-BASIC.md
# ==========================================
# Semua perintah di sini read-only, aman dijalankan langsung.

# Melihat detail image (perintah apa yang dipakai, env variable, port, dll)
docker image inspect mongo:latest

# Melihat detail container (volume, env variable, port forwarding, dll)
docker container inspect mongodb

# Melihat detail volume
docker volume inspect mongovolume

# Melihat detail network (container apa saja yang terkoneksi)
docker network inspect mongonetwork

# Output inspect berupa JSON yang panjang,
# kalau cuma butuh bagian tertentu pakai --format (Go template) :

# Contoh: melihat mount yang dipakai sebuah container
docker container inspect mongodb --format '{{json .Mounts}}'

# Contoh: melihat IP address container di network nya
docker container inspect mongodb --format '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}'

# Contoh: melihat Entrypoint dan Cmd sebuah image
docker image inspect mongo:latest --format 'Entrypoint: {{.Config.Entrypoint}} | Cmd: {{.Config.Cmd}}'

# Contoh: melihat status container (running atau tidak)
docker container inspect mongodb --format '{{.State.Status}}'

# Kalau tetap mau baca JSON lengkapnya, biar rapi pipe ke python :
docker container inspect mongodb | python3 -m json.tool
