#!/bin/bash

. "/opt/ros/$ROS_DISTRO/setup.bash" --
ricohdev=`v4l2-ctl --list-devices |grep -A1 ^Dummy |awk ' /\/dev/ {print $1}'`
ros2 run v4l2_camera v4l2_camera_node --ros-args -p video_device:=$ricohdev &
ros2 launch realsense2_camera rs_launch.py align_depth.enable:=true pointcloud.enable:=true &
cd /external-drive/
ros2 bag record --all
