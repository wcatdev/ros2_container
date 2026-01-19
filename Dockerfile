FROM ros:kilted-ros-base-noble

RUN apt update && apt install -y apt-file bind9-host file \
iproute2 iputils-ping libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev \
libogre1.12.10t64 libusb-1.0-0-dev mesa-utils nano ros-kilted-librealsense2 \
ros-kilted-realsense2-camera ros-kilted-rviz2 ros-kilted-v4l2-camera strace \
usbutils v4l-utils x11-apps tree libprotobuf-c-dev protobuf-c-compiler \
protobuf-compiler ros-kilted-rclc

COPY *_recording.sh  /root/
