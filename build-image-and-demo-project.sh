#!/bin/sh

set -o nounset  # (set -u) No unset variables
set -o errexit  # (set -e) Exit if any statement returns non-true value

DOCKER_IMAGE_NAME="rpi-pico-builder"

cd "$(dirname -- "$0")"

docker build -t $DOCKER_IMAGE_NAME .

cd demo-project
docker run -it --rm -v "$(pwd):/project" -t $DOCKER_IMAGE_NAME
cd ..
