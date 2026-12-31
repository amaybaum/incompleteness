#!/bin/sh
# no seed: does the box set itself on fire?  10 worlds; "on" = some layer has more than 20 % changed cells by tick 3000
for n in 64 128 256; do for r in 0.03 0.02 0.015 0.012 0.01 0.008 0.007 0.006 0.005; do k=0
for sd in 1 2 3 4 5 6 7 8 9 10; do f=$(./front $n $n $n $r 3000 $sd 0 16 3000 | tail -1 | awk '{print $4}'); [ "$f" -ge 0 ] && k=$((k+1)); done; echo "box $n rho $r on fire $k of 10"; [ $k = 0 ] && break; done; done
