for m in "1 0 0" "1 1 0" "1 1 1"; do for w in 1 2 3 10; do
 for s in 1 2 3 4 5 6 7 8 9 10 11 12; do ./b 16 $m 2 $w 0 $s 4; done
 for s in 1 2 3 4 5 6; do ./b 32 $m 2 $w 0 $s 4; done
 case $w in 1|3) for s in 1 2; do ./b 64 $m 2 $w 0 $s 4; done;; esac
done; done
