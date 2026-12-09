#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
log_dir=$(mktemp -d)
trap 'rm -rf "$log_dir"' EXIT
ran=0
if command -v nvim >/dev/null 2>&1; then
  NVIM_LOG_FILE="$log_dir/nvim.log" nvim --headless -u NONE -i NONE -n -S tests/editor.vim
  printf 'Neovim editor tests passed\n'
  ran=1
fi
if command -v vim >/dev/null 2>&1; then
  vim -Nu NONE -i NONE -n -es -V1 -S tests/editor.vim
  vim -Nu NONE -i NONE -n -es -V1 -S tests/cscope.vim
  printf 'Vim editor and conditional cscope tests passed\n'
  ran=1
fi
if [[ $ran -eq 0 ]]; then
  echo 'Vim or Neovim is required' >&2
  exit 1
fi
