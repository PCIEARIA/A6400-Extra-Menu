#!/bin/bash
# 安装：部署目前 package/ 内的版本到相机
cd "$(dirname "$0")" || exit 1
exec ./_run.sh install
