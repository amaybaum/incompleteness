cd $(dirname $0)
for e in .0001 .0002 .0003 .0005; do ( for L in 3 4 5; do timeout 15 ./four $L $e 6 1 $((L==3?20000:(L==4?8000:3000))) 3$L; done ) & done; wait
