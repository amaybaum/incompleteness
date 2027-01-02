#!/bin/bash
# reproduces every number and every Lean check of REPORT.md
cd "$(dirname "$0")"; T=$(mktemp -d); export PYTHONDONTWRITEBYTECODE=1
{ python3 copies.py
  python3 more.py x
  gcc -O2 -o $T/one one.c && python3 more.py matrix > $T/m && $T/one < $T/m
  for f in Copies Closure Words; do echo "== $f.lean"; lean $f.lean | grep -v '^$' | grep -E 'error|sorry|axioms'; done
  echo "sorry / native_decide / axiom declarations in the Lean files: $(grep -cE 'sorry|native_decide|^axiom' Copies.lean Closure.lean Words.lean | tr '\n' ' ')"
} 2>&1 | grep -v '^\[cpu' | tee check.log
rm -rf $T
