#!/bin/bash
# reproduces every number and theorem of LOCKS.md (about 35 CPU seconds)
cd "$(dirname "$0")"; T=$(mktemp -d); g++ -O2 -std=c++17 -o $T/locks locks.cpp
for a in "inj" "all 2 4" "all 3 4" "deep 3 1" "deep 3 2" "deep 4 1" "deep 4 2" "twin 4"; do echo "== locks $a"; $T/locks $a; echo "exit $?"; done
echo "== counter.py"; python3 counter.py; echo "exit $?"
echo "== Locks.lean"; lean Locks.lean | grep axioms
echo "== Bell.lean"; lean Bell.lean; echo "exit $?"
rm -rf $T
echo "== keys.py"; python3 keys.py; echo "exit $?"
