#!/bin/sh
# build.sh [--pgo | --atelier] [OUT]: builds out/easel by default, or out/atelier with --atelier.
# With --pgo it builds easel twice: once to count what runs while it paints easel/cases/paint, and again with the counts.
set -eu
cd "$(dirname "$0")/.."
command -v blood >/dev/null 2>&1 || PATH="$HOME/.blood/bin:$PATH"
if [ "${1:-}" = --atelier ]; then
  shift
  out=${1:-out/atelier}
  mkdir -p "$(dirname "$out")"
  exec blood build atelier.main --lto=full -o "$out"
fi
pgo=; if [ "${1:-}" = --pgo ] || [ "${1:-}" = --no-pgo ]; then [ "$1" = --no-pgo ] || pgo=1; shift; fi
out=${1:-out/easel}; mkdir -p "$(dirname "$out")"
[ "$pgo" ] || exec blood build easel.main --lto=full -o "$out"
t=$(mktemp -d); trap 'rm -rf "${t:?}"' EXIT
blood build easel.main --lto=full --pgo generate -o "$t/easel"
export T="$t"
printf '%s\0' easel/cases/paint/*.lua | xargs -0 -P 4 -n 1 sh -c 'd="$T/$(basename "$1" .lua)"; mkdir "$d"
    LLVM_PROFILE_FILE="$d.profraw" XDG_CACHE_HOME="$d" BLOOD_THREADS=2 "$T/easel" run "$1" --width 240 --out "$d/o.png" >"$d/said" 2>&1 || { tail -3 "$d/said" >&2; exit 1; }' sh
if command -v xcrun >/dev/null 2>&1; then
  xcrun llvm-profdata merge -o "$t/all.profdata" "$t"/*.profraw
else
  llvm-profdata merge -o "$t/all.profdata" "$t"/*.profraw
fi
blood build easel.main --lto=full --pgo "use=$t/all.profdata" -o "$out"
