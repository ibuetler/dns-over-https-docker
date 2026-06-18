#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 <version>" >&2
  exit 1
fi

version="$1"
platforms="${PLATFORMS:-linux/arm64,linux/amd64}"

docker buildx build -f Dockerfile.client \
  --platform "$platforms" \
  -t hackinglab/dns-over-https-client:latest \
  -t "hackinglab/dns-over-https-client:${version}" \
  -t "hackinglab/dns-over-https-client:${version}.0" \
  . --push

docker buildx build -f Dockerfile.server \
  --platform "$platforms" \
  -t hackinglab/dns-over-https-server:latest \
  -t "hackinglab/dns-over-https-server:${version}" \
  -t "hackinglab/dns-over-https-server:${version}.0" \
  . --push
