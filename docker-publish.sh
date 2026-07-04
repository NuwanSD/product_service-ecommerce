#!/bin/bash
set -e

DOCKERHUB_USERNAME=sagaradnuwan
IMAGE_NAME=product-service
TAG=1.0

docker build -t $IMAGE_NAME:$TAG .
docker images | grep $IMAGE_NAME
docker tag $IMAGE_NAME:$TAG $DOCKERHUB_USERNAME/$IMAGE_NAME:$TAG
docker login
docker push $DOCKERHUB_USERNAME/$IMAGE_NAME:$TAG
