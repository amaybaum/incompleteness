#!/bin/sh
set -eu
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
check() {
    (cd "$1" && python3 -B "$2.py") > "$tmp/actual"
    diff -u "$1/$3.txt" "$tmp/actual"
    echo "Matched $1/$2.py"
}
check law-study check results
check transmission checks results
check emergence verify v
check emergence physical p
check emergence scalar s
check emergence controls c
check emergence travel t
echo "All seven outputs matched."
