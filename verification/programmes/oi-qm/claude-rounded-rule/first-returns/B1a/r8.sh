for q in 32 64 128 256; do for s in $(seq 1 12); do ./b1 0 $q 16 16 16 2 1 $s 200 0;done; for s in 1 2 3 4 5 6; do ./b1 0 $q 32 32 32 2 1 $s 200 0;done;for s in 1 2 3; do ./b1 0 $q 64 64 64 2 1 $s 60 0;done;done
for q in 32 64 128; do ./b1 0 $q 128 128 128 2 1 1 $((q/6)) 0;done
