for s in 1 2 3 4 5 6 7 8 9 10 11 12; do ./b1 0 10000 64 64 64 1 1 $s 200 0;done
for s in $(seq 1 24); do ./b1 0 10000 32 32 32 2 1 $s 400 0;done
