#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for name in paths recorder live physical
do
 python3 -B "$name.py" > "$tmp/$name.txt"
 diff -u "$name.txt" "$tmp/$name.txt"
 echo "$name passed"
done
