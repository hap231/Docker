#!/bin/bash

set -e
cd $(dirname $0)

if [ ! -f root.tar.xz ]; then
    wget https://downloads.raspberrypi.org/raspios_lite_arm64/root.tar.xz
fi

if ! docker image ls | grep -q 'raspios_lite_arm64'; then
    docker image import root.tar.xz raspios_lite_arm64
else
    echo "raspios_lite_arm64 image already exists."
fi

if [ -f root.tar.xz ]; then
    rm root.tar.xz
fi

docker image ls