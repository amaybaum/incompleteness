for n in 1 2 4; do ./sim 3 64 1.0 100 60 1 1 0.05 21 0.15 $n c_64_1.0_${n}_1.bin; done
for s in 1 2 3 4; do for n in 1 2; do ./sim 3 32 1.0 100 60 1 1 0.05 $s 0.15 $n c_32_1.0_${n}_$s.bin; done; done
