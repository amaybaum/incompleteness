#!/bin/bash
# one.sh core|ml FILE : compile the ORIGINAL file's text with full axiom list
cd "$(dirname "$0")/.."; n=$(echo $2|tr / _); python3 LX/prep.py $2 LX/c/$n
if [ $1 = core ]; then ./lean.sh LX LX/c/$n; else EXTRA_LEAN_PATH=$PWD/LX/c/ole ./mlean.sh LX $3 $4 LX/c/$n; fi > LX/c/$n.log 2> LX/c/$n.err; r=$?
echo "exit $r"; grep -E 'error|warning|sorry' LX/c/$n.log | head; tr '\n' ' ' < LX/c/$n.log | sed 's/\x27_root_/\n\x27_root_/g' | grep -oE "depends on axioms: \[[^]]*\]|does not depend on any axioms" | sort | uniq -c; tail -1 LX/c/$n.err
