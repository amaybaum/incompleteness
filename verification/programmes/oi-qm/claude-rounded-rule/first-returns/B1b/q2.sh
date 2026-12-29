export QW=1; for q in 32 64 128 256; do for s in 310 311; do ./w 0 32 32 32 $q 4 1 $s 120 120 32 1; done; done
