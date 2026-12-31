#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
sha256sum -c SHA256SUMS
python3 physical.py > "$tmp/physical.txt"
diff -u physical.txt "$tmp/physical.txt"
echo 'Direct physical tests passed'
"${CXX:-g++}" -O3 -Wall -Wextra -std=c++17 narrow.cpp -o "$tmp/narrow"
"$tmp/narrow" > "$tmp/narrow.txt"
diff -u narrow.txt "$tmp/narrow.txt"
echo '3 x 4 and 3 x 5 graph certificates passed'
python3 secondary.py > "$tmp/secondary.txt"
diff -u secondary.txt "$tmp/secondary.txt"
echo 'Alternate 3 x 4 calculation passed'
