#!/bin/bash
set -e

WS_PATH=$(cd $(dirname $0);cd ../..;pwd)

# docker run --rm --privileged multiarch/qemu-user-static --reset -p yes
xhost +
docker run \
    --rm \
    -it \
    --net=host \
    --name="test" \
    --runtime=nvidia \
    --ipc=host \
    --gpus=all \
    --privileged \
    -e DISPLAY=$DISPLAY \
    -v /tmp/.X11-unix/:/tmp/.X11-unix \
    -v ${WS_PATH}:/apps \
    -v /opt/raytol:/opt/raytol \
    -v /dev:/dev \
    dustynv/ros:humble-desktop-l4t-r35.3.1
