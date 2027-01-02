#!/bin/bash
# local paths replaced by $ROUND and $BASE in this copy
# usage: run.sh <who> <max_seconds<=60> <command...>   meters processor time against caps.txt
Q=$ROUND; L=$Q/ledger.txt; who=$1; m=$2; shift 2; S0=$BASE
export LEAN_PATH="$(for d in $S0/ml/.lake/packages/*/; do echo -n "${d}.lake/build/lib/lean:"; done)$ROUND/none:$ROUND/none"
export PATH=$S0/tools/lean/lean-4.33.0-linux/bin:$PATH OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 PYTHONHASHSEED=0
[ "$m" -le 60 ] || { echo "max 60 s per command"; exit 9; }
cap=$(awk -v w=$who '$1==w{print $2}' $Q/caps.txt); [ -n "$cap" ] || { echo "unknown name $who"; exit 9; }
tot=$(awk '$1=="TOTAL"{print $2}' $Q/caps.txt)
exec 9>>$Q/.lock; flock 9
u=$(awk -v w=$who '$2==w{s+=$3}END{print s+0}' $L); t=$(awk '{s+=$3}END{print s+0}' $L)
awk -v u=$u -v m=$m -v c=$cap -v t=$t -v T=$tot 'BEGIN{exit !(u+m>c||t+m>T)}' && { echo "REFUSED: used $u of $cap; all $t of $tot. Ask for fewer seconds"; exit 9; }
echo "$(date -u +%T) $who $m RESERVED $$" >> $L; flock -u 9
f=$(mktemp); TIMEFORMAT='%U %S'
{ time ( ulimit -t $m; [ "$1" = lean ] || ulimit -v 4000000; timeout $((m*2)) "$@" 2>&1 ) ; } 2>$f; rc=$?
c=$(tail -1 $f | awk '{print $1+$2}'); rm -f $f
flock 9; sed -i "s/^\(.*\) $who $m RESERVED $$\$/\1 $who ${c:-$m} rc=$rc $(basename -- "${@: -1}" | tr -cd 'A-Za-z0-9._-' | cut -c1-40)/" $L; flock -u 9
echo "[cpu ${c}s rc=$rc; $who used $(awk -v w=$who '$2==w{s+=$3}END{print s+0}' $L) of $cap]"; exit $rc
