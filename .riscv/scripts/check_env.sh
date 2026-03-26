#!/usr/bin/env bash
# 检测工具链与 ONNX 相关文件
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=/dev/null
source "$SCRIPT_DIR/_common.sh"
tts_cd_repo

echo "工作区（仓库根）：$PWD"
git log --oneline -3
uname -a
echo "--- 工具链 ---"
command -v cmake && cmake --version | head -1
command -v ninja && ninja --version
command -v c++ && c++ --version | head -1
echo "--- ONNX（本仓库配置需要）---"
test -f /usr/include/onnxruntime_cxx_api.h && echo "onnxruntime 头文件: ok" || { echo "缺少 onnxruntime 头文件"; exit 1; }
test -f /usr/lib/libonnxruntime.so && echo "libonnxruntime.so: ok" || { echo "缺少 libonnxruntime.so"; exit 1; }
test -f /usr/lib/libspacemit_ep.so && echo "libspacemit_ep.so: ok" || { echo "缺少 libspacemit_ep.so"; exit 1; }
