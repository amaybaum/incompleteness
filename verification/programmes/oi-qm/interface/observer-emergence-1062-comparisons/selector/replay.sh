#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B selector.py > "$tmp/checks"
diff -u checks.txt "$tmp/checks"
cat "$tmp/checks"
g++ -std=c++17 -O3 census.cpp -o "$tmp/count"
"$tmp/count" > "$tmp/census"
diff -u census.txt "$tmp/census"
cat "$tmp/census"
