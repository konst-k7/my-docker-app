#!/bin/bash

echo "Обновление образа и контейнера с сохранением старой версии образа"

docker stop test-container
docker rm test-container

docker rmi test:pre
docker tag test:latest test:pre
docker rmi test:latest

docker build --tag test:latest .

docker run -dp 3000:1234 -e PORT=1234 --name test-container test
