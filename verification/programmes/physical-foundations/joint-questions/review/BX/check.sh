#!/bin/sh
cd "$(dirname "$0")"
(for a in "overlap.py" "paired.py" "closure.py" "split.py" "device.py 6000"; do python3 $a; done; lean BX.lean) 2>&1 | grep -v '^\[cpu' | tee check.log
