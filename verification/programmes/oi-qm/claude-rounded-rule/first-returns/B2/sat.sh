#!/bin/bash
# sat.sh name seed limit args...
nm=$1; sd=$2; lim=$3; shift 3
p=$(mktemp -d B2/tmpXXXX)
g=$(./gen $p/a.cnf "$@"); cadical -q -t $lim --seed=$sd $EXTRA $p/a.cnf > $p/sol; rc=$?
r=TIMEOUT; [ $rc = 10 ] && r=SAT; [ $rc = 20 ] && r=UNSAT
s=""; [ $rc = 10 ] && s=$(python3 -I replay.py $p/a.cnf $p/sol pat/$nm.txt)
echo "$nm s$sd | $* | $r $s"
rm -rf $p
