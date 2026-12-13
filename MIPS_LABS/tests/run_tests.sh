#!/usr/bin/env bash
# Usage: tests/run_tests.sh <impl_dir> [test_name ...]
#   Function tests are tests/<name>.asm drivers. Each one .include's funcs.asm
#   from <impl_dir> (src or solution). Program tests are tests/prog/<name>.in
#   files of stdin for <impl_dir>/<program>.asm, where <program> is the part of
#   <name> before the first underscore (tests/prog/bytes.in runs bytes.asm).
#   Stdout is diffed against tests/expected/<name>.txt.
#   Set UPDATE_EXPECTED=1 to overwrite tests/expected/ instead of comparing.
set -u
root=$(cd "$(dirname "$0")/.." && pwd)
impl=${1:?usage: run_tests.sh <impl_dir> [test_name ...]}
shift
case $impl in /*) ;; *) impl="$root/$impl" ;; esac
mars="$root/tools/MarsFall2020.jar"
command -v java >/dev/null || { echo "java not found; install a JRE (e.g. apt install default-jre-headless)"; exit 2; }

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp "$root"/tests/*.asm "$work"/
cp "$impl"/*.asm "$work"/

if [ $# -eq 0 ]; then
    set -- $(
        { ls "$root"/tests/*_test*.asm 2>/dev/null | xargs -n1 basename | sed 's/\.asm$//'
          ls "$root"/tests/prog/*.in 2>/dev/null | xargs -n1 basename | sed 's/\.in$//'
        } | sort -V
    )
fi

pass=0
fail=0
for name in "$@"; do
    name=${name%.asm}
    name=${name%.in}
    expected="$root/tests/expected/$name.txt"
    actual="$work/$name.out"
    if [ -f "$root/tests/$name.asm" ]; then
        (cd "$work" && timeout 30 java -Djava.awt.headless=true -jar "$mars" --noGui "$name.asm" > "$actual" 2>/dev/null)
    elif [ -f "$root/tests/prog/$name.in" ]; then
        prog=${name%%_*}
        (cd "$work" && timeout 30 java -Djava.awt.headless=true -jar "$mars" --noGui "$prog.asm" < "$root/tests/prog/$name.in" > "$actual" 2>/dev/null)
    else
        echo "FAIL $name"
        echo "    no tests/$name.asm or tests/prog/$name.in"
        fail=$((fail + 1))
        continue
    fi
    if [ "${UPDATE_EXPECTED:-0}" = 1 ]; then
        cp "$actual" "$expected"
        echo "UPDATED $name"
    elif diff -u --label expected --label actual "$expected" "$actual" > "$work/diff"; then
        echo "PASS $name"
        pass=$((pass + 1))
    else
        echo "FAIL $name"
        sed 's/^/    /' "$work/diff"
        fail=$((fail + 1))
    fi
done
[ "${UPDATE_EXPECTED:-0}" = 1 ] && exit 0
echo "$pass passed, $fail failed"
[ $fail -eq 0 ]
