#!/bin/bash
# reproduces every number of the report
cd "$(dirname "$0")"
python3 sx_tables.py; echo "exit $?"
python3 plans.py 3; echo "exit $?"
python3 plans.py 4 pair tape; echo "exit $?"
python3 key.py; echo "exit $?"
lean SX.lean; echo "exit $?"
python3 pP.py; echo "exit $?"
lean PP.lean; echo "exit $?"
python3 reverse.py; echo "exit $?"
lean AgeAll.lean; echo "exit $?"
python3 fh.py; echo "exit $?"
