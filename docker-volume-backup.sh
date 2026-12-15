docker container stop mongovolume

docker container create --name redisbackup --mount "type=bind,source=/home/daffarmd/afun/docker-fun/backup/,destination=/backup" --mount "type=volume,source=mongovolume,destination=/data" redis:latest

docker container start redisbackup

docker container exec -i -t redisbackup /bin/bash

tar cvf /backup/backup.tar.gz /data

docker container stop redisbackup

docker container rm redisbackup

docker container start mongovolume

docker image pull ubuntu:latest

docker container run --rm --name ubuntu --mount "type=bind,source=/home/daffarmd/afun/docker-fun/backup/,destination=/backup" --mount "type=volume,source=mongovolume,destination=/data" ubuntu:latest tar cvf /backup/backup-lagi.tar.gz /data
