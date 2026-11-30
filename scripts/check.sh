#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")/.."
nvim --headless -u NONE -l scripts/check.lua
for test in tests/*_spec.lua; do
  printf '\n== %s ==\n' "$test"
  nvim --headless -u NONE -l "$test"
done
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT HUP INT TERM
mkdir -p "$tmp/config/nvim" "$tmp/data" "$tmp/state" "$tmp/cache"
cp -R init.lua lua "$tmp/config/nvim/"
XDG_CONFIG_HOME="$tmp/config" XDG_DATA_HOME="$tmp/data" XDG_STATE_HOME="$tmp/state" XDG_CACHE_HOME="$tmp/cache" NVIM_APPNAME=nvim INVERTED_SAFE_MODE=1 nvim --headless '+lua assert(vim.g.inverted_safe_mode == 1 and vim.fn.exists(":InvertedRecovery") == 2); assert(#require("core.startup").errors == 0)' +qa
