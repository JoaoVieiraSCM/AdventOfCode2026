#!/usr/bin/env bash

set -euo pipefail

YEAR=2026
CONTACT="github.com/JoaoVieiraSCM/AdventOfCode2026"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ $# -ne 2 || ! $1 =~ ^[0-9]+$ || ! $2 =~ ^[ab]$ ]]; then
    echo "usage: $0 <day> <a|b>" >&2
    exit 1
fi
day=$((10#$1))
part=$2
dir="$ROOT/$(printf 'day%02d' "$day")"
pdir="$dir/$part"
input="$dir/input.in"

if [[ ! -s $input ]]; then
    session_file="$HOME/.config/aoc/session"
    [[ -r $session_file ]] || { echo "missing $session_file" >&2; exit 1; }
    if ! curl --fail --silent --show-error --user-agent "$CONTACT" \
            --cookie "session=$(<"$session_file")" \
            --output "$input.tmp" "https://adventofcode.com/$YEAR/day/$day/input"; then
        rm -f "$input.tmp"
        echo "download failed: puzzle still locked or session expired?" >&2
        exit 1
    fi
    mv "$input.tmp" "$input"
fi

src=""
for ext in hs c cpp rs go py; do
    if [[ -f $pdir/solve.$ext ]]; then src="$pdir/solve.$ext"; break; fi
done
[[ -n $src ]] || { echo "no solution yet: $pdir/solve.<ext>" >&2; exit 1; }

bin="$ROOT/.bin/$(basename "$dir")-$part"
mkdir -p "$ROOT/.bin"
if [[ ! $bin -nt $src ]]; then
    case $src in
        *.c)   gcc -O2 -Wall -o "$bin" "$src" -lm ;;
        *.cpp) g++ -O2 -Wall -std=c++20 -o "$bin" "$src" ;;
        *.rs)  rustc -O -o "$bin" "$src" ;;
        *.go)  go build -o "$bin" "$src" ;;
	*.hs)  ghc -O2 -v0 -outputdir "$ROOT/.bin/obj-$(basename "$dir")-$part" -o "$bin" "$src" ;;
    esac
fi
if [[ $src == *.py ]]; then cmd=(python3 "$src"); else cmd=("$bin"); fi

if [[ -s $pdir/example.in && -s $pdir/example.out ]]; then
    got=$("${cmd[@]}" < "$pdir/example.in")
    want=$(<"$pdir/example.out")
    if [[ $got != "$want" ]]; then
        echo "example: FAIL (got '$got', want '$want')" >&2
        exit 1
    fi
    echo "example: ok" >&2
fi

start=$(date +%s%N)
answer=$("${cmd[@]}" < "$input")
ms=$(( ($(date +%s%N) - start) / 1000000 ))
echo "$answer"
echo "time: $ms ms" >&2
if [[ -s $pdir/answer.out && $(<"$pdir/answer.out") != "$answer" ]]; then
    echo "note: answer changed (was $(<"$pdir/answer.out"))" >&2
fi
printf '%s\n' "$answer" > "$pdir/answer.out"
