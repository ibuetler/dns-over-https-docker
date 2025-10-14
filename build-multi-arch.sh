#!/bin/bash

docker buildx build -f Dockerfile.client --platform linux/arm64,linux/amd64 -t hackinglab/dns-over-https-client:latest . --push
docker buildx build -f Dockerfile.client --platform linux/arm64,linux/amd64 -t hackinglab/dns-over-https-client:$1  . --push
docker buildx build -f Dockerfile.client --platform linux/arm64,linux/amd64 -t hackinglab/dns-over-https-client:$1.0 . --push

docker buildx build -f Dockerfile.server --platform linux/arm64,linux/amd64 -t hackinglab/dns-over-https-server:latest . --push
docker buildx build -f Dockerfile.server --platform linux/arm64,linux/amd64 -t hackinglab/dns-over-https-server:$1  . --push
docker buildx build -f Dockerfile.server --platform linux/arm64,linux/amd64 -t hackinglab/dns-over-https-server:$1.0 . --push

