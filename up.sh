#!/bin/bash

set -e

# build the composer image from build/Dockerfile.composer, then install php dependencies in it as the current user
docker build --file build/Dockerfile.composer --tag p2-composer build
docker run --rm --interactive --user "$(id -u):$(id -g)" --volume "$PWD:/app" --workdir /app p2-composer install

# start apache webserver with php module
docker compose build --pull
docker compose up -d
