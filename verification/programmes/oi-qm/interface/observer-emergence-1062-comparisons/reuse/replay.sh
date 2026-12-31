#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B selector.py > "$tmp/baseline"
diff -u baseline.txt "$tmp/baseline"
python3 -B check.py > "$tmp/check"
diff -u check.txt "$tmp/check"
cat "$tmp/check"
g++ -std=c++17 -O3 closure.cpp -o "$tmp/closure"
"$tmp/closure" > "$tmp/results"
diff -u closure.txt "$tmp/results"
cat "$tmp/results"
