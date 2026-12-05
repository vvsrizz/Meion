#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="${1:-/sdcard/delta/Scripts/Meion Demo.luau}"
assets_out="${DELTA_ASSETS:-/sdcard/Delta/Workspace/Meion}"
demo="${MEION_DEMO:-$root/demo/demo.luau}"

mkdir -p "$assets_out"
mkdir -p "$(dirname "$out")"
cp -r "$root/assets/." "$assets_out/"
echo "copied assets to $assets_out"

line=$(grep -n '^local Meion = loadstring' "$demo" | cut -d: -f1)
if [ -z "$line" ]; then
	echo "$demo has no 'local Meion = loadstring' line" >&2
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
