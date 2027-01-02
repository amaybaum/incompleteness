#!/bin/sh
# from the folder W:  sh B1/check.sh > B1/check.log 2>&1
python3 B1/world.py && python3 B1/fitting.py && lean B1/Hidden.lean && echo ALL CHECKS PASSED
