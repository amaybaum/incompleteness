#!/bin/sh
# get.sh id... : fetch arXiv pdf and make text
cd "$(dirname "$0")/src"
for a in "$@"; do f=$(echo $a|tr / _); [ -s $f.txt ] || { curl -sSL -m 60 -A "Mozilla/5.0" -o $f.pdf https://arxiv.org/pdf/$a; pdftotext -layout $f.pdf $f.txt 2>/dev/null; }; printf '%s %s | ' $a "$(wc -c <$f.txt)"; grep -m1 -E '[A-Za-z]{4}' $f.txt; done
