#!/bin/sh

#. "/opt/ros/$ROS_DISTRO/setup.bash" --
pkill --signal SIGINT -f "ros2 bag record"
pkill --signal SIGINT -f "realsense"
pkill --signal SIGINT -f "v4l2_camera"

