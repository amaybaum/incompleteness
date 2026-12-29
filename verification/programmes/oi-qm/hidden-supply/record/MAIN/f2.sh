cd $(dirname $0)
( timeout 14 ./four 3 .01 1 0 20000 11 5; timeout 14 ./four 4 .01 1 0 30000 12 ) & ( timeout 28 ./four 5 .01 1 0 12000 13 ) & ( timeout 28 ./four 5 .013 1 0 6000 14; timeout 8 ./four 6 .013 1 0 1000 15 ) &
( for e in .001 .002 .003; do for L in 3 4 5; do timeout 9 ./four $L $e 6 1 $((L==3?6000:(L==4?2500:800))) 2$L; done; done ) & wait
