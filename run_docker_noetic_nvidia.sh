xhost local:

docker run --gpus all --rm -it \
    --env="DISPLAY=$DISPLAY" \
    --env="NVIDIA_VISIBLE_DEVICES=all" \
    --env="NVIDIA_DRIVER_CAPABILITIES=all" \
    --env="QT_X11_NO_MITSHM=1" \
    --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
    --env="XAUTHORITY=$XAUTH" \
    --volume="$XAUTH:$XAUTH" \
    --volume="$PWD:/root" \
    --volume="/dev:/dev" \
    --cap-add=sys_nice \
    -e TZ=Asia/Tokyo \
    --net=host \
    --privileged \
    my_ardupilot_noetic \
    bash \
    -c "ln -s /usr/bin/python3 /usr/bin/python && \
        bash"