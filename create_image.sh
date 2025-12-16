#!/bin/sh

if [ -z $1 ]; then
	echo "$0 <image tag>"
	exit 1
fi

docker build -t $1 .
