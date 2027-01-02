gcc -O3 -march=native -o b b.c -lm 2>/dev/null
for m in "1 1 1" "1 0 0"; do for p in 0.0003 0.003 0.01 0.03 0.1; do for s in 1 2 3; do ./b 32 $m 4 0 $p $s 20; done; done; done
./b 32 1 1 1 4 -1 0 1 20
for p in 0.0003 0.003 0.01; do ./b 64 1 1 1 4 0 $p 1 20; done
