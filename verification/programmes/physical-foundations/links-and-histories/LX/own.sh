#!/bin/bash
# LX: compile one of my own files against the compiled clean copies in tmp/.  usage: own.sh File
cd "$(dirname "$0")"; H=$(cd ..; pwd); ulimit -t ${CAP:-60}; E=$H/LX/tmp/own:; mkdir -p tmp/own; for d in UN FX E1 EX LF F1 F2 D2 D1; do E=$E$H/LX/tmp/$d:; done
echo "== LX/$1.lean [Mathlib 4.33] sha $(sha256sum < $1.lean | cut -c1-16)"; EXTRA_LEAN_PATH=$E lean -o tmp/own/$1.olean $1.lean 2>&1; echo "exit $?"
