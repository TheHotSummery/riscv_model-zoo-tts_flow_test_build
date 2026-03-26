#!/usr/bin/env bash
# 默认 CI 顺序：可按需注释或调整；单独调试可执行同目录下各脚本。
set -e
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$HERE/check_env.sh"
bash "$HERE/clean_build.sh"
bash "$HERE/configure_cmake.sh"
bash "$HERE/build.sh"
bash "$HERE/smoke_help.sh"
echo "run_all.sh: 全部步骤成功"
