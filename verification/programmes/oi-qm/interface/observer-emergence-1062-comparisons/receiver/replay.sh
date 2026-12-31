#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for check in receiver live fault rigidity
do
    python3 -B "$check.py" > "$tmp/$check.txt"
    diff -u "$check.txt" "$tmp/$check.txt"
done
"${CXX:-c++}" -std=c++17 -O3 wider.cpp -o "$tmp/wider"
"$tmp/wider" > "$tmp/wider.txt"
diff -u wider.txt "$tmp/wider.txt"
echo 'All receiver checks passed.'
