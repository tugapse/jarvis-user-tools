#!/usr/bin/env bash
# Links every tool in tools/ into ~/Ai/user/tools/ so a git pull updates them.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="$HOME/Ai/user/tools"

mkdir -p "$dest"
ln -sf "$repo"/tools/*.py "$dest"/
ls -l "$dest"
