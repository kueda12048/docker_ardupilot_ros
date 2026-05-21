# docker_ardupilot_ros

## git clone
```bash
# ardupilot
git submodule update -i -r ardupilot
# ardupilot_gazebo
git submodule update -i ardupilot_gazebo
```

## dockerビルド
```bash
docker build -t my_ardupilot_noetic -f Dockerfile .
```

## dockerコンテナ起動
```bash
./run_docker_noetic_nvidia.sh
```

## シミュレータ実行
コンテナ内で以下を実行
```bash
cd ~/ardupilot/Tools/autotest/ && sim_vehicle.py -v ArduCopter -f gazebo-iris --console --map
gazebo --verbose ~/ardupilot_gazebo/worlds/iris_arducopter_runway.world
roslaunch mavros apm.launch fcu_url:=udp://:14550@
```

![GazeboScreenshot](/images/GazeboScreenshot.png)

![QGCScreenshot](/images/QGCScreenshot.png)
