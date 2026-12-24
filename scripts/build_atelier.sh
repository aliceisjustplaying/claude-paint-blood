#!/bin/sh
# build_atelier.sh [OUT]: builds the Blood atelier CLI at out/atelier unless told otherwise.
set -eu
cd "$(dirname "$0")/.."
command -v blood >/dev/null 2>&1 || PATH="$HOME/.blood/bin:$PATH"
out=${1:-out/atelier}
mkdir -p "$(dirname "$out")"
exec blood build atelier.main --lto=full -o "$out"
