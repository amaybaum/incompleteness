for sd in 1 2 3 4; do ./life4 ../U1/D8_3_H128.bg 1e-5 1200000 1 $sd 300; ./life4 ../U1/D8_3_H256.bg 1e-5 2000000 1 $sd 400; done
for sd in 1 2 3; do ./life4 ../U1/D8_3_H384.bg 3e-6 8000000 1 $sd 400; done
./life4 ../U1/D8_3_H512.bg 1e-6 28000000 1 1 400
