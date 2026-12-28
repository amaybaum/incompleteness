for n in 1 2 4; do ./sim 2 64 0.5 300 6000 4 0 0 1 0.15 $n p2_0_$n.bin; ./sim 2 64 0.5 300 3000 4 1 0.05 1 0.15 $n p2_1_$n.bin; done
for n in 1 2; do ./sim 3 32 1.2 100 1500 2 0 0 1 0.15 $n p3_0_$n.bin; done
