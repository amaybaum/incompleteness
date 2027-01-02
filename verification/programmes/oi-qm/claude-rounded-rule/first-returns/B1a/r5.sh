for s in 1 2 3 4 5 6; do ./b1 1 4096 8 8 8 1 1 $s 400 0;done
for s in 1 2 3 4 5 6; do ./b1 1 4096 16 16 16 1 1 $s 400 0;done
for s in 1 2; do ./b1 1 4096 32 32 32 1 1 $s 300 1;done
for s in $(seq 201 248); do ./b1 0 10000 32 32 32 1 1 $s 200 0;done
