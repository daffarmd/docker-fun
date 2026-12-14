docker pull mongo:latest

docker container create --name mongodata --publish 27018:27017 --mount "type=bind,source=/home/daffarmd/afun/docker-fun/mongo-data/,destination=/data/db" --env MONGO_INITDB_ROOT_USERNAME=daffa --env MONGO_INITDB_ROOT_PASSWORD=abogoboga mongo:latest
