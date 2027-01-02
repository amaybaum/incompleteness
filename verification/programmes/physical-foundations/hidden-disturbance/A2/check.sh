#!/bin/sh
# reproduces every number and re-checks the three Lean files; about 6 s
cd "$(dirname "$0")"
python3 models.py 2>&1 | grep -v '^\[cpu'
lean Knots.lean 2>&1 | grep -v '^\[cpu'
lean Joint.lean 2>&1 | grep -v '^\[cpu'
lean Measure.lean 2>&1 | grep -v '^\[cpu'
