#!/bin/bash
# reproduces every number of the report; ../SX/SX.lean holds the opponent's theorems cited there
cd "$(dirname "$0")"
python3 switch3.py; echo "exit $?"
lean Switch3.lean; echo "exit $?"
lean ../SX/SX.lean; echo "exit $?"
