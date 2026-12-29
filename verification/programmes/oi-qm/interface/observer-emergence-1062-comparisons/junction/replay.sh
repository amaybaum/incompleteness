#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for x in devices history
do
  python3 -B "$x.py" > "$tmp/$x.txt"
  diff -u "$x.txt" "$tmp/$x.txt"
  echo "$x passed"
done
for x in junction alphabet
do
  g++ -O3 -std=c++17 "$x.cpp" -o "$tmp/$x"
  "$tmp/$x" > "$tmp/$x.txt"
  diff -u "$x.txt" "$tmp/$x.txt"
  echo "$x passed"
done
