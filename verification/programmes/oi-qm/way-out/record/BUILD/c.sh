for adv in 0 1; do for n in 2 3 4; do for j in 0 1 2 3; do [ $j -le $n ] && ./reg blk $n $j $adv $([ $n = 4 ] && echo 1500 || echo 5000); done; done; done
