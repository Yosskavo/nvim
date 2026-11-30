#!/usr/bin/env sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
storage=${INVERTED_PORTABLE_HOME:-"$root/.portable"}
mkdir -p "$storage/config" "$storage/data" "$storage/state" "$storage/cache"
export XDG_CONFIG_HOME="$storage/config"
export XDG_DATA_HOME="$storage/data"
export XDG_STATE_HOME="$storage/state"
export XDG_CACHE_HOME="$storage/cache"
export NVIM_APPNAME=inverted
export INVERTED_CONFIG_ROOT="$root"
# Keep a separate configuration copy, avoiding symlinks on FAT/exFAT.
config="$XDG_CONFIG_HOME/$NVIM_APPNAME"
mkdir -p "$config"
cp "$root/init.lua" "$config/init.lua"
cp -R "$root/lua" "$config/"
for file in README.md lazy-lock.json; do [ ! -f "$root/$file" ] || cp "$root/$file" "$config/$file"; done
exec "${INVERTED_NVIM:-nvim}" "$@"
