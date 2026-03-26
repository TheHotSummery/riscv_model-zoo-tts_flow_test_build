#!/usr/bin/env bash
# 勿无参数运行 tts_file_demo：会进入交互模式阻塞。仅用 -h 做烟雾测试。
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=/dev/null
source "$SCRIPT_DIR/_common.sh"
tts_cd_repo
./build/bin/tts_file_demo -h
