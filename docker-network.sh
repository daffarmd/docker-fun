docker network ls

docker network create --driver namadriver namanetwork

docker network rm namanetwork

docker network create --driver bridge mongonetwork

docker container create --name mongodb --network mongonetwork --env MONGO_INITDB_ROOT_USERNAME=daffa --env MONGO_INITDB_ROOT_PASSWORD=abogoboga mongo:latest

docker pull mongo-express:latest

docker container create --name mongodbexpress --network mongonetwork --publish 8081:8081 --env ME_CONFIG_MONGODB_URL="mongodb://daffa:abogoboga@mongodb:27017/" --env ME_CONFIG_BASICAUTH_USERNAME="admin-daffa" --env ME_CONFIG_BASICAUTH_PASSWORD="abogoboga" mongo-express:latest

docker container start mongodb

docker container start mongodbexpress

docker network disconnect mongonetwork mongodb

docker network connect mongonetwork mongodb
