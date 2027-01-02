for L in 16 32 64 128; do for s in $(seq 1 $((384/L>24?24:384/L))); do ./b1 0 10000 $L $L $L 0.0001 1 $s 1 4;done; ./b1 1 4096 $L $L $L 0.0001 1 1 1 4;done
