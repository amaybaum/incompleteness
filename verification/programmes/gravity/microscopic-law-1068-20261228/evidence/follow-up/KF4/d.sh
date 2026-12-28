./k 32 250 4 8 2 4096 0 2 0 r2.bin
./k 32 1000 4 8 2 4096 0 3 0 r3.bin
python3 an.py r2.bin 32 250 4
python3 an.py r3.bin 32 1000 4
./k 32 250 1 8 2 3000 4 1 0 s1.bin
python3 an.py s1.bin 32 250 1 s
./k 64 250 1 8 2 1500 4 1 0 s2.bin
python3 an.py s2.bin 64 250 1 s
./k 32 250 1 8 1 1000 4 1 0 s3.bin
python3 an.py s3.bin 32 250 1 c | tail -4
