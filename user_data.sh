#!/bin/bash

dnf update -y

dnf install docker -y

systemctl start docker
systemctl enable docker

docker pull mysql:8.0

docker run -d \
--name mysql-container \
-e MYSQL_ROOT_PASSWORD=Root123* \
-e MYSQL_DATABASE=appdb \
-e MYSQL_USER=admin \
-e MYSQL_PASSWORD=Admin123* \
-p 3306:3306 \
mysql:8.0