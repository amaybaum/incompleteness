./real 0 16 1 1 1 100|tail -2; ./real 0 32 1 1 1 50|tail -2; ./real 0 64 1 1 1 10|tail -2
for s in $(seq 1 32); do ./realf 1 16 1 1 $s 150; done >c2.txt
for s in $(seq 1 16); do ./realf 1 32 1 1 $s 150; done >>c2.txt
for s in $(seq 1 3); do ./realf 1 64 1 1 $s 100; done >>c2.txt
