G=../U1/D8_3_H
for q in "64 1e-5 1e-9" "256 1e-5 1e-8" "256 1e-5 1e-9" "256 1e-5 3e-10"; do set -- $q; ./quiet ${G}$1.bg $2 $3 1200000 0 3 24 200; done
echo "quiet noise only"; ./quiet ${G}64.bg 0 1e-7 200000 0 3 24 200
echo "M=0 lanes noisy too (length M each side)"
for M in 3 30 300; do ./life4 ${G}64.bg 1e-5 1500000 0 5 300 $M; ./life4 ${G}64.bg 1e-5 1500000 1 5 300 $M; done
