#!/bin/sh
# from the folder W:  sh BX/check.sh > BX/check.log 2>&1
python3 BX/attack.py && python3 BX/attack2.py && echo ALL CHECKS PASSED
