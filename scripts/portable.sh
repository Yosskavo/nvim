#!/usr/bin/env sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
storage=${INVERTED_PORTABLE_HOME:-"$root/.portable"}
mkdir -p "$storage/data" "$storage/state" "$storage/cache"
export XDG_CONFIG_HOME="$(dirname "$root")"
export NVIM_APPNAME="$(basename "$root")"
export XDG_DATA_HOME="$storage/data"
export XDG_STATE_HOME="$storage/state"
export XDG_CACHE_HOME="$storage/cache"
exec "${INVERTED_NVIM:-nvim}" "$@"
