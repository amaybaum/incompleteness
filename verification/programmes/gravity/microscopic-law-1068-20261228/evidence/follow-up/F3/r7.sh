for s in 1 2 3 4; do ./sim 3 32 0.25 60 8000 4 0 0 $s 0.15 2 a_32_0.25_2_$s.bin|tail -1;./sim 3 32 0.25 60 2500 4 0 0 $s 0.15 4 a_32_0.25_4_$s.bin >/dev/null; done
