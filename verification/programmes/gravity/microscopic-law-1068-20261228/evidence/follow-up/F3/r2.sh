for T in 0.4 0.6; do for s in 1 2 3 4 5 6; do for n in 1 2 4 8; do ./sim 2 128 $T 300 $((8000/n)) 8 0 0 $s 0.15 $n b_128_${T}_${n}_$s.bin; done; done
for s in 1 2; do for n in 4 8 16; do ./sim 2 256 $T 300 $((16000/n)) 4 0 0 $s 0.15 $n b_256_${T}_${n}_$s.bin; done; done; done
