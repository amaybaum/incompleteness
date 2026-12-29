P=../B2/pat
./c2 dist n1.txt 1 60;./c2 dist n1.txt 1 120
./c4 n1.txt 0 n1.txt 5000 1 60 300; ./c4 n1.txt 0 $P/diag.txt 5000 1 60 300
./c5 cens 1 2 5 2 0.5 60000 7
./c5 cens 1 3 5 2 0.35 60000 7
./c5 cens 3 3 5 2 0.12 60000 7
./c5 cens 2 2 6 2 0.2 60000 7
./c5 cens 1 5 5 2 0.22 60000 8
