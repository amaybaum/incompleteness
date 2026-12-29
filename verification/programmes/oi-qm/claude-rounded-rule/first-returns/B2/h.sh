n=300
for t in "flip 1.5 1 1" "ring 2.5 2 2" "cube 2.5 2 2" "bs3 4 4 2" "bs8 5 5 2" "diag 2.5 2 1" "h0_1 3 3 1"; do set -- $t
 for p in diag h0_1; do ./hits hits pat/$1.txt pat/$p.txt $n $2 $3 $4; done; done
