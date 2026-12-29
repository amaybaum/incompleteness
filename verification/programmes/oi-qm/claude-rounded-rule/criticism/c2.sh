P=../B2/pat
./c2 dist $P/diag.txt 1 60; ./c2 dist $P/diag.txt 0 60;./c2 dist $P/h0_1.txt 1 60
./c2 coll $P/diag.txt $P/diag.txt 3000 1 8 60 150
