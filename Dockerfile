FROM osrf/ros:noetic-desktop-full

RUN apt-get update && apt-get install -y \
    git \
    python3-pip \
    ros-$ROS_DISTRO-mavros \
    ros-$ROS_DISTRO-mavros-extras

RUN geographiclib-get-geoids egm96-5

RUN pip install -U pip && pip install \
    pexpect future empy pyserial pymavlink MAVProxy

# build ardupilot_gazebo
COPY ./ardupilot_gazebo /root/ardupilot_gazebo
RUN cd /root \
    && mkdir /root/ardupilot_gazebo/build && cd /root/ardupilot_gazebo/build \
    && cmake .. && make -j$(nproc) && make install
