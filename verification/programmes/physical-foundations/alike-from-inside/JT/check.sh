#!/bin/sh
# reproduces every number and theorem of REPORT.md that is marked as mine
cd "$(dirname "$0")"
echo "### joint.py"; python3 joint.py
echo "### pattern.py"; python3 pattern.py
echo "### Loss.lean"; lean Loss.lean
echo "### Mirror.lean"; lean Mirror.lean
