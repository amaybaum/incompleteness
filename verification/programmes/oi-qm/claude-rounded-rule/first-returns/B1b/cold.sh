for B in 1 2 4 8; do for L in 16 32 64 128 256 512 1024 2048; do for s in $(seq 100 115); do ./w 0 $L 1 1 4096 $B 0 $s 8 400 32 1; done; done; done
for L in 16 32; do ./w 0 $L $L $L 4096 2 0 100 8 400 32 1;./w 0 $L 1 1 4096 2 0 100 8 400 32 1; done
