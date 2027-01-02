for s in $(seq 1 48); do ./b1 0 10000 16 16 16 1 1 $s 150 0; done
for s in $(seq 1 24); do ./b1 0 10000 16 16 16 2 1 $s 600 0; done
for s in $(seq 1 16); do ./b1 0 10000 32 32 32 1 1 $s 150 0; done
