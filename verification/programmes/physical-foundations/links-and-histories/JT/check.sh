#!/bin/sh
# reproduces every number of REPORT.md that is marked as recounted by JT
cd "$(dirname "$0")"
python3 joint.py
lean Ceiling.lean
(cd .. && sha256sum -c JT/ACCOUNT0.sha)
