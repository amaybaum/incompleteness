for s in $(seq 1 12); do ./b1 0 10000 16 16 16 3 1 $s 1000 0;done
for s in $(seq 1 6); do ./b1 0 10000 32 32 32 3 1 $s 1000 0;done
for s in 1 2 3 4 5; do ./b1 0 10000 64 64 64 2 1 $s 300 0;done
for s in 1 2 3; do ./b1 0 10000 128 128 128 2 1 $s 6 0;done
