cd $(dirname $0)
echo "A: everything noisy at rate r per contact time, 40 contact times of waiting per sweep: face .. = 40r, sign 6r, spread r"
for r in .00005 .0001 .00015 .0002; do ( E=$(awk "BEGIN{print 40*$r}"); for L in 3 4 5; do timeout 14 ./four $L $E .15 .025 $((L==3?30000:(L==4?12000:5000))) 4$L; done | sed "s/^/r=$r /" ) & done; wait
echo "B: unclean stream: r=.00005 as in A, signs wrong with chance s"
for s in .02 .05 .1 .2; do ( for L in 3 4 5; do timeout 12 ./four $L .002 $(awk "BEGIN{print $s/.002}") .025 $((L==3?30000:(L==4?10000:4000))) 5$L; done | sed "s/^/s=$s /" ) & done; wait
echo "C: better statistics"
( timeout 25 ./four 5 .0003 6 1 40000 61 20 ) & ( timeout 25 ./four 6 .0005 6 1 1500 62; timeout 15 ./four 4 .0004 6 1 20000 63 ) & ( timeout 25 ./four 5 .0004 6 1 15000 64 ) & ( timeout 25 ./four 3 .0004 6 1 20000 65; timeout 20 ./four 6 .0004 6 1 4000 66 ) & wait
