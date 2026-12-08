#!/bin/bash

docker run --rm -it -v $(pwd):/working-dir --hostname VimNix vimnix:v1
