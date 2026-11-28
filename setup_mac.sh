#!/usr/bin/env bash
# One time Mac setup for the 口播 editing skills in .claude/skills/
# Safe to run again: anything already installed is skipped.
# Usage: bash setup_mac.sh
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
warn=""

if [[ "$(uname -s)" != "Darwin" || "$(uname -m)" != "arm64" ]]; then
  echo "这套 skill 只能在 Apple 芯片 (M 系列) 的 Mac 上运行。This machine is $(uname -s) $(uname -m)." >&2
  exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Install it from https://brew.sh and run this script again." >&2
  exit 1
fi

echo "==> 1/5 Command line tools (ffmpeg, uv, node)"
need=()
command -v ffmpeg >/dev/null 2>&1 || need+=(ffmpeg)
command -v uv >/dev/null 2>&1 || need+=(uv)
command -v node >/dev/null 2>&1 || need+=(node)
if [[ ${#need[@]} -gt 0 ]]; then
  echo "Installing with Homebrew: ${need[*]}"
  brew install "${need[@]}"
else
  echo "Already installed."
fi

node_major="$(node -p 'process.versions.node.split(".")[0]')"
if [[ "$node_major" -lt 18 ]]; then
  echo "Node $node_major is too old for Remotion (needs 18 or newer). Run: brew upgrade node" >&2
  exit 1
fi

echo "==> 2/5 Xcode Command Line Tools (only the 3:4 motion version needs them, for person cutout)"
if xcode-select -p >/dev/null 2>&1 && command -v swiftc >/dev/null 2>&1; then
  echo "Already installed."
else
  echo "Opening the macOS installer dialog. Finish it, then run this script again."
  xcode-select --install || true
  warn="${warn}\n  * Xcode Command Line Tools still installing: the 9:16 version works now, the 3:4 motion version needs them."
fi

echo "==> 3/5 Work folders"
mkdir -p "$REPO/footage" "$REPO/projects" "$REPO/sfx"
echo "footage/  put raw recordings here"
echo "projects/ edit projects and finished videos go here"
echo "sfx/      sound effect library (downloaded later, only if you agree)"

echo "==> 4/5 Python 3.12 environment"
if [[ ! -x "$REPO/.venv/bin/python" ]]; then
  uv venv -p 3.12 "$REPO/.venv"
fi
VIRTUAL_ENV="$REPO/.venv" uv pip install mlx-whisper numpy scipy pillow opencv-python

echo "==> 5/5 Whisper speech model (about 1.6 GB, downloaded once)"
"$REPO/.venv/bin/python" - <<'PY'
from huggingface_hub import snapshot_download
print(snapshot_download("mlx-community/whisper-large-v3-turbo"))
PY

echo
echo "All set. Open this folder in Claude Code and say, for example:"
echo "  用 cangshu-koubo-wudongxiao 剪一下这条口播：footage/口播.mp4"
echo "  用 cangshu-koubo-motion-edit 把 footage/口播.mp4 剪成 3:4 动效版"
if [[ -n "$warn" ]]; then
  printf "\nStill to do:%b\n" "$warn"
fi
