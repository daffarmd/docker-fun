docker pull mysql:latest

docker container create --name contohmysql --publish 3306:3306 --env MYSQL_ROOT_PASSWORD="abogoboga" mysql:latest
