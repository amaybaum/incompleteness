#!/bin/sh
while pgrep -f "^./big 1344" >/dev/null; do sleep 2; done
{ for r in 0.006 0.005 0.0045 0.004; do k=0; for sd in 1 2 3 4 5 6 7 8 9 10; do f=$(./front 256 256 256 $r 3000 $sd 0 16 3000 | tail -1 | awk '{print $4}'); [ "$f" -ge 0 ] && k=$((k+1)); done; echo "box 256 rho $r on fire $k of 10"; done; } >> ignite.log
# periodic sides 128 x 128, way 625 at rho = 0.002 (T = 5000), way 1250 at 0.001 (T = 13500)
{ for kind in 1 0; do for sd in 1 2 3 4 5 6 7 8 9 10; do echo "rho 0.002 bit $kind world $sd: $(./front 128 128 672 0.002 9000 $sd $kind 16 250 | awk '$4>=641&&!h{h=$2} END{print "front beyond way 625 at tick",h+0,"; run to",$2}')"; done; done
for kind in 1 0; do for sd in 1 2 3; do echo "rho 0.001 bit $kind world $sd: $(./front 128 128 1296 0.001 24000 $sd $kind 16 500 | awk '$4>=1266&&!h{h=$2} END{print "front beyond way 1250 at tick",h+0,"; run to",$2}')"; done; done; } > tube.log
./big 1344 0.002 0 625 4500 1500 2 > big0.log
