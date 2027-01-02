#!/bin/sh
# IC part 1. Reproduces every number of REPORT-1.md that isn't marked [proof].
cd "$(dirname "$0")"; { python3 worlds.py; lean Coin.lean; } 2>&1 | grep -v '^\[cpu' | tee check.log
