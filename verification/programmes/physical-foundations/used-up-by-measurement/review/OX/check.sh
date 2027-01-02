#!/bin/bash
# reproduces the numbers of REPORT.md (programs about 45 s; Lean: lean.log and bell.log, commands in REPORT.md)
cd "$(dirname "$0")"; gcc -O3 -march=native -shared -fPIC raw.c -o raw.so
for c in "t1.py" "t2.py rest" "t2.py pairs 0" "t3.py" "t4.py" "t5.py"; do echo "== $c"; python3 $c 2>/dev/null; done
