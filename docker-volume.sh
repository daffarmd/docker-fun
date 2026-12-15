docker pull mongo:latest

docker container create --name mongovolume --publish 27019:27017 --mount "type=volume,source=mongovolume,destination=/data/db" --env MONGO_INITDB_ROOT_USERNAME=daffa --env MONGO_INITDB_ROOT_PASSWORD=abogoboga mongo:latest

docker stop mongovolume

docker rm mongovolume
