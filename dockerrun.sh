#!/bin/bash

UID=$(id -u)
GID=$(id -g)

docker run --rm -it --user $UID:$GID -v $(pwd):/working-dir --hostname VimNix vimnix:v1
