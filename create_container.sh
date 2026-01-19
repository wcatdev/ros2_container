#!/bin/sh

usage()
{
	printf "Usage: %s: [-d device] [-t imgtag] [-h] [-v]\n" $0
    exit 1
}

verbose=
extdrv=
imgtag=

while getopts d:t:hv name
do
    case $name in
    d)    extdrv="$OPTARG";;
    t)    imgtag="$OPTARG";;
    h)    usage;;
    v)    verbose=1;;
    ?)    usage;;
    esac
done

if [ -z $imgtag ]; then
	echo "No image tag given (-t)"
	exit 1
fi

if [ ! -z $extdrv ]; then
	if [ ! -b $extdrv ]; then
		echo "'$extdrv' is not a device file"
		exit 1
	fi

	opts="--mount=type=volume,dst=/external-drive,volume-driver=local,volume-opt=device=$extdrv,volume-opt=type=exfat"
fi

opts="$opts -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix --device=/dev/dri"
opts="$opts -p 1234:1234 --restart always"

for dev in /dev/video* /dev/media* ; do
	opts="$opts --device=$dev:$dev"
done

xhost +local:docker

cmdline="docker run -it $opts $imgtag"
if [ $verbose ]; then
	echo $cmdline
fi
echo "Creating and starting a docker container from image '$imgtag'...."
${cmdline}

