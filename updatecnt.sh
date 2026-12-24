#!/bin/bash

echo "Обновление образа и контейнера"

docker stop test-container
docker rm test-container
docker rmi test:latest

docker build --tag test:latest .

docker run -dp 3000:1234 -e PORT=1234 --name test-container test


