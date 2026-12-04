#!/bin/bash
# 回滚：清除 hook 与 /etc/ld.so.preload，还原原厂
cd "$(dirname "$0")" || exit 1
exec ./_run.sh rollback
