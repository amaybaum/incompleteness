for s in 1 2 3 4 5 6 7 8; do ./b 32 2 0 0 2 1 0 $s 4; done
for s in 1 2; do ./b 64 2 0 0 2 1 0 $s 4; done
for p in 0.01 0.1; do
for s in 1 2 3 4; do ./b 16 1 0 0 16 0 $p $s 3; ./b 32 1 0 0 16 0 $p $s 3;done
for s in 1 2; do ./b 64 1 0 0 16 0 $p $s 3; done
./b 128 1 0 0 16 0 $p 1 1; done
