#!/bin/bash
# LX: recompile each author's file once from a clean copy (kept in tmp/), axioms as printed by the kernel; at most 60 s per file
cd "$(dirname "$0")"; H=$(cd ..; pwd); ulimit -t 60
for a in "$@"; do k=${a%%:*}; f=${a#*:}; w=${f%%/*}; n=${f##*/}; mkdir -p tmp/$w; cp -p ../$w/$n.lean tmp/$w/$n.lean
 echo "== $w/$n.lean [$k] sha $(sha256sum < tmp/$w/$n.lean | cut -c1-16)"
 if [ $k = core ]; then (cd tmp/$w; lean -o $n.olean $n.lean 2>&1); else (cd tmp/$w; EXTRA_LEAN_PATH=$PWD:$H/LX/tmp/E1:$H/LX/tmp/EX:$H/LX/tmp/F2:$H/LX/tmp/D1:$H/LX/tmp/D2:$H/LX/tmp/DX lean -o $n.olean $n.lean 2>&1); fi
 echo "exit $?"; done
