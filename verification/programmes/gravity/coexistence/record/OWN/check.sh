#!/bin/bash
# Own test of the 8x8 background, written separately from record/O2 (raw rule, 64 runs at once). About 30 s on two cores; needs g++.
# Every pair with second error at most 2 cells away in each direction and at most 2 ticks later. Control: the same program on stripes.
cd "$(dirname "$0")"; d=$(mktemp -d); g++ -O3 -march=native own8.cpp -o $d/a && g++ -O3 -march=native stripes8.cpp -o $d/s
($d/a 0 32 > $d/1) & ($d/a 32 64 > $d/2) & wait; cat $d/1 $d/2; echo "stripes:"; $d/s 0 2; rm -r $d
