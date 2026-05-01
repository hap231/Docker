#!/bin/bash
set -e
cd $(dirname $0)

docker build --platform linux/amd64 -t hap231/raspios_lite_amd64:bookworm .
docker push hap231/raspios_lite_amd64:bookworm