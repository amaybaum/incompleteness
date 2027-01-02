for B in 16 32; do for d in 0 1; do for s in 1 2 3 4 5 6; do ./b1 0 10000 16 16 16 $B 0 $s 100 0 1 1 $d;done;done;done
for B in 16 64; do for d in 0 1; do for s in 1 2 3 4; do ./b1 0 10000 32 32 32 $B 0 $s 100 0 1 1 $d;done;done;done
