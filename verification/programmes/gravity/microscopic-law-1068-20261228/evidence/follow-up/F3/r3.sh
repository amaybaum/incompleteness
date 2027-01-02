for T in 1.0 1.5; do for s in 1 2 3 4 5 6; do ./sim 3 32 $T 100 2000 4 0 0 $s 0.15 1 a_32_${T}_1_$s.bin; ./sim 3 32 $T 100 1000 4 0 0 $s 0.15 2 a_32_${T}_2_$s.bin; done; done
