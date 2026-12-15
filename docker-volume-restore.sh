docker volume create mongorestore

docker container run --rm --name ubuntu --mount "type=bind,source=/home/daffarmd/afun/docker-fun/backup/,destination=/backup" --mount "type=volume,source=mongorestore,destination=/data" ubuntu:latest bash -c "cd /data && tar xvf /backup/backup.tar.gz --strip 1"

docker container create --name mongovolume --publish 27020:27017 --mount "type=volume,source=mongorestore,destination=/data/db" --env MONGO_INITDB_ROOT_USERNAME=daffa --env MONGO_INITDB_ROOT_PASSWORD=abogoboga mongo:latest
