#!/usr/bin/env bash
# 由同目录其它脚本 source。解析「本仓库根目录」（含 CMakeLists.txt 与 project(tts)）。
#
# 典型布局（riscv-action-runner）：
#   .../workspace/build/              ← 构建脚本部署目录（仅脚本，可无 CMakeLists.txt）
#   .../workspace/riscv_model-zoo-tts_flow_test/  ← 克隆的仓库根
#
# 也可覆盖：
#   MODEL_ZOO_TTS_ROOT=/path/to/repo
#   MODEL_ZOO_TTS_REPO_NAME=my-repo-dir   （与 build 同级的目录名，默认 riscv_model-zoo-tts_flow_test）

_tts_is_project_root() {
  [[ -f "$1/CMakeLists.txt" ]] && grep -q 'project(tts' "$1/CMakeLists.txt" 2>/dev/null
}

# 解析并设置 TTS_REPO_ROOT（绝对路径）
tts_resolve_repo_root() {
  local here="$1"

  if [[ -n "${MODEL_ZOO_TTS_ROOT:-}" ]]; then
    if _tts_is_project_root "$MODEL_ZOO_TTS_ROOT"; then
      TTS_REPO_ROOT="$(cd "$MODEL_ZOO_TTS_ROOT" && pwd)"
      return 0
    fi
    echo "tts: MODEL_ZOO_TTS_ROOT 无效或不是本仓库: $MODEL_ZOO_TTS_ROOT" >&2
    return 1
  fi

  local repo_name="${MODEL_ZOO_TTS_REPO_NAME:-riscv_model-zoo-tts_flow_test}"
  local d="$here"

  for _ in $(seq 1 12); do
    if _tts_is_project_root "$d"; then
      TTS_REPO_ROOT="$d"
      return 0
    fi
    # 自动化：脚本在 .../workspace/build[/...] 下，仓库在 .../workspace/<repo_name>
    if [[ "$(basename "$d")" == "build" ]]; then
      local candidate="$d/../$repo_name"
      if _tts_is_project_root "$candidate"; then
        TTS_REPO_ROOT="$(cd "$candidate" && pwd)"
        return 0
      fi
    fi
    [[ "$d" == "/" ]] && break
    d="$(dirname "$d")"
  done

  echo "tts: 无法解析仓库根目录。脚本所在目录: $here" >&2
  echo "  请设置 MODEL_ZOO_TTS_ROOT，或确认与 build 同级存在 $repo_name/ 且含 CMakeLists.txt（project(tts)）。" >&2
  return 1
}

# 由其它脚本 source 后调用：进入仓库根目录
tts_cd_repo() {
  local caller_dir
  caller_dir="$(cd "$(dirname "${BASH_SOURCE[1]}")" && pwd)"
  tts_resolve_repo_root "$caller_dir" || exit 1
  cd "$TTS_REPO_ROOT"
}
