#!/bin/bash
# 诊断：只读，不改 flash
cd "$(dirname "$0")" || exit 1
exec ./_run.sh diag
