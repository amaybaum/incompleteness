./k 16 250 1 8 2 200 1 1 1
./k 16 20 3 3 2 200 1 1 1
./k 32 250 1 8 3 8192 0 1 0 i32.bin
./k 32 4000 1 8 3 8192 0 1 0 i32b.bin
python3 an.py i32.bin 32 250 1
python3 an.py i32b.bin 32 4000 1
