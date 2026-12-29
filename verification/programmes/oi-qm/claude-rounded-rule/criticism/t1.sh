for L in 16 32 64; do for B in 1 4 16; do ./b $L 1 1 1 $B 0 0 1 10; done; done
for L in 16 32; do ./b $L 1 0 0 4 0 0 1 10;./b $L 1 0 0 16 0 0 1 10; done
for m in "1 1 0" "2 2 1" "3 3 2" "1 1 2"; do for L in 32 64; do ./b $L $m 16 0 0 1 10;done; done
