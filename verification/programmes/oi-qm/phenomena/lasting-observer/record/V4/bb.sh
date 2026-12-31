for s in 1 2 3; do ./box 4 0.002 10000 0 $s 0; done
for s in 1 2; do ./box 4 0.002 10000 1 $s 0; done
echo "clean box at 3400"; for s in 1 2; do ./box 4 0.002 6800 1 $s 0 1 3400; done
echo "clean outside at 3400"; ./box 4 0.002 6800 1 1 0 2 3400
echo "outside always emptied (outflow at distance w)"; for w in 1 2 4 8 16 32 64 256; do ./box 4 0.002 6800 1 1 $w; done; ./box 4 0.002 20000 0 1 4
echo "box emptied at 3400, w"; ./box 4 0.002 6800 1 1 16 1 3400
