./life4 ../U1/D8_3_H256.bg 1e-5 4000000 0 1 200
./life4 ../U1/D8_3_H384.bg 3e-6 9000000 0 1 200
./life4 ../U1/D8_3_H512.bg 1e-6 25000000 0 1 200
for h in 64 128 256 384 512; do for d in 1e-4 3e-5 1e-5; do t=$(python3 -c "print(int(40/$d))"); ./life4 ../U1/D8_3_H$h.bg $d $t 0 7 4000; ./life4 ../U1/D8_3_H$h.bg $d $t 1 7 1000; done; done
