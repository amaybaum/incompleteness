cd $(dirname $0); g++ -O3 -march=native -o four four.cpp || exit 1
for L in 3 4 5; do for e in .01 .013 .02; do timeout 9 ./four $L $e 1 0 $((L==3?3000:(L==4?1500:500))) $L & done; wait; done
