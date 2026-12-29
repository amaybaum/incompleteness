P=../B2/pat
./c2 dist n2.txt 1 60; ./c2 dist n2.txt 0 60
./c4 n2.txt 0 n2.txt 4000 1 60 300;./c4 n2.txt 0 $P/diag.txt 4000 1 60 300; ./c4 n1.txt 1 n2.txt 4000 1 60 300; ./c4 $P/flip.txt 0 n2.txt 4000 1 60 300 
