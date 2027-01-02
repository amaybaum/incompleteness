#!/bin/bash
# reproduces every number of the report
cd "$(dirname "$0")"
python3 switch.py; echo "exit $?"
python3 arms.py; echo "exit $?"
lean Switch.lean; echo "exit $?"
