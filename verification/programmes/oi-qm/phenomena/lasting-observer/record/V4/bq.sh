for r in 0 0.001 0.003 0.01 0.03 0.1 1; do e=$(python3 -c "print(1e-5*$r)"); for bit in 0 1; do ./quiet ../U1/D8_3_H64.bg 1e-5 $e 400000 $bit 1 24 200; done; done
./quiet ../U1/D8_3_H64.bg 1e-5 1e-7 400000 0 1 48 200
