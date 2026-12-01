#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")/.."
nvim --headless -u NONE -l scripts/check.lua
for test in tests/*_spec.lua; do
  printf '\n== %s ==\n' "$test"
  nvim --headless -u NONE -l "$test"
done
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
trap 'exit 1' HUP INT TERM
mkdir -p "$tmp/config/nvim" "$tmp/data" "$tmp/state" "$tmp/cache"
cp -R init.lua lua "$tmp/config/nvim/"
export XDG_CONFIG_HOME="$tmp/config" XDG_DATA_HOME="$tmp/data" XDG_STATE_HOME="$tmp/state" XDG_CACHE_HOME="$tmp/cache" NVIM_APPNAME=nvim
printf '\n== Explicit safe mode ==\n'
INVERTED_SAFE_MODE=1 nvim --headless -u "$tmp/config/nvim/init.lua" -l scripts/startup-smoke.lua safe
printf '\n== Offline bootstrap recovery ==\n'
INVERTED_SAFE_MODE=0 INVERTED_OFFLINE=1 nvim --headless -u "$tmp/config/nvim/init.lua" -l scripts/startup-smoke.lua recovery
if command -v clangd >/dev/null 2>&1; then
  printf '\n== Real clangd navigation ==\n'
  nvim --headless -u NONE -l scripts/clangd-smoke.lua
elif [ "${INVERTED_REQUIRE_CLANGD:-0}" = 1 ]; then
  echo "clangd is required but missing" >&2
  exit 1
else
  echo "SKIP real clangd integration: clangd is not installed"
fi
