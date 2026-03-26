#!/usr/bin/env bash
# 勿无参数运行 tts_file_demo：会进入交互模式阻塞。仅用 -h 做烟雾测试。
set -e
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"
./build/bin/tts_file_demo -h
