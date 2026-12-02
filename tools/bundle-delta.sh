#!/usr/bin/env bash
# Builds a local test run for the Delta executor on Android:
#   1. copies assets/ to Delta's Workspace/Meion folder (where the demo reads them);
#   2. writes demo/demo.luau with src/Meion.luau inlined in place of its
#      loadstring line, so it runs offline from Delta's Scripts folder.
#
# Usage: tools/bundle-delta.sh [output-path]
# DELTA_ASSETS overrides the asset folder.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="${1:-/sdcard/delta/Scripts/Meion Demo.luau}"
assets_out="${DELTA_ASSETS:-/sdcard/Delta/Workspace/Meion}"
demo="$root/demo/demo.luau"

mkdir -p "$assets_out"
cp -r "$root/assets/." "$assets_out/"
echo "copied assets to $assets_out"

line=$(grep -n '^local Meion = loadstring' "$demo" | cut -d: -f1)
if [ -z "$line" ]; then
	echo "demo/demo.luau has no 'local Meion = loadstring' line" >&2
	exit 1
fi

{
	head -n "$((line - 1))" "$demo"
	echo "local Meion = (function()"
	cat "$root/src/Meion.luau"
	printf '\nend)()\n'
	tail -n "+$((line + 1))" "$demo"
} >"$out"

echo "wrote $out"
