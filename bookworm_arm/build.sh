#!/bin/bash
set -e
cd $(dirname $0)

docker build --platform linux/arm64 -t hap231/raspios_lite_arm64:bookworm .
docker push hap231/raspios_lite_arm64:bookworm
