#!/bin/sh
# build.sh [--pgo] [OUT]: the easel, at out/easel unless told otherwise.
# With --pgo it is built twice, about three minutes: once to count what runs while it paints easel/cases/paint, and again
# with the counts. That paints about 10% faster, and the same pictures.
set -eu
cd "$(dirname "$0")/.."
PATH="$HOME/.blood/bin:$PATH"
pgo=; if [ "${1:-}" = --pgo ] || [ "${1:-}" = --no-pgo ]; then [ "$1" = --no-pgo ] || pgo=1; shift; fi
out=${1:-out/easel}; mkdir -p "$(dirname "$out")"
[ "$pgo" ] || exec blood build easel.main --lto=full -o "$out"
t=$(mktemp -d); trap 'rm -rf "${t:?}"' EXIT
blood build easel.main --lto=full --pgo generate -o "$t/easel"
# A script that is meant to fail still counts.
ls easel/cases/paint/*.lua | T="$t" xargs -P 4 -I{} sh -c 'd="$T/$(basename {} .lua)"; mkdir "$d"
    LLVM_PROFILE_FILE="$d.profraw" XDG_CACHE_HOME="$d" BLOOD_THREADS=2 "$T/easel" run {} --width 240 --out "$d/o.png" >/dev/null 2>&1 || true'
xcrun llvm-profdata merge -o "$t/all.profdata" "$t"/*.profraw
blood build easel.main --lto=full --pgo "use=$t/all.profdata" -o "$out"
