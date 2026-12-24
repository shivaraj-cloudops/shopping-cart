#!/usr/bin/env bash
set -euo pipefail
: "${SHOPPING_CART_ADMIN_PASSWORD:?Set SHOPPING_CART_ADMIN_PASSWORD before running}"
CONTAINER_NAME=shopping-cart-local
IMAGE_NAME=shopping-cart:dev
mvn -B clean package
if docker container inspect "$CONTAINER_NAME" >/dev/null 2>&1; then
  docker rm -f "$CONTAINER_NAME"
fi
docker build -t "$IMAGE_NAME" -f docker/Dockerfile .
docker run --rm -i -p 127.0.0.1:8070:8070 --name "$CONTAINER_NAME" \
  -e SHOPPING_CART_ADMIN_PASSWORD -e SHOPPING_CART_ADMIN_USERNAME "$IMAGE_NAME"
