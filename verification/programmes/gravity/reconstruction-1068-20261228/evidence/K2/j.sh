cd ../K2
case $1 in
a) gcc -O3 -march=native -o j1 j1.c -lm && ./j1 1 1 32 32 32 40 .05 0 ../K2/j_t.raw;;
b) for r in 1 2 3 4;do ./j1 $((r%2+1)) $r 128 32 32 260 $2 0 jb$r.raw >/dev/null;done; python3 -I j2.py 128 32 jb?.raw;;
c) for r in 1 2 3;do ./j1 1 $((r+10)) 64 64 64 110 .05 $2 jc$r.raw|tail -1;done; python3 -I j2.py 64 64 jc?.raw;;
esac
