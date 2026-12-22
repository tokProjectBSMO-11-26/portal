#!/usr/bin/env bash
# Развёртывание образа по digest в задании GitHub Actions (раннер ubuntu-latest). Порты внутри задания: Dev 8081, Test 8082, Stage 8083, Prod 8084.
# Запуск фиксируется в истории среды GitHub (Environments); своих серверов не нужно.
set -euo pipefail
envname="${1:?среда}"; port="${2:?порт}"; image="${3:?образ@digest}"; version="${4:?версия}"
echo "$GHCR_TOKEN" | docker login ghcr.io -u "$GHCR_USER" --password-stdin >/dev/null
docker pull "$image"
docker rm -f "portal-$envname" >/dev/null 2>&1 || true
docker run -d --name "portal-$envname" --restart unless-stopped -p "$port:8080" \
  -e APP_VERSION="$version" -e ASPNETCORE_ENVIRONMENT="$envname" "$image"
for i in $(seq 1 30); do
  if curl -fsS "http://localhost:$port/health" >/dev/null; then echo "$envname: $version работает на порту $port"; exit 0; fi
  sleep 1
done
echo "::error::$envname не отвечает на /health"; docker logs "portal-$envname" | tail -50; exit 1
