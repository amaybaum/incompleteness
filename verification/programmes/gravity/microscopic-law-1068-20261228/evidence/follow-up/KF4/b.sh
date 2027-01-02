./k 32 250 1 8 3 8192 0 1 0 i32.bin
./k 32 4000 1 8 3 8192 0 1 0 i32b.bin
./k 64 250 1 8 3 8192 0 1 0 i64.bin
python3 an.py i32.bin 32 250 1
python3 an.py i32b.bin 32 4000 1
python3 an.py i64.bin 64 250 1
