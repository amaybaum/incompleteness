P=../B2/pat
./c2 dist $P/diag.txt 1 120
./c2 coll $P/diag.txt $P/diag.txt 40000 2 8 60 300
for f in cube flip e3_1 bs3 bs8; do ./c2 coll $P/$f.txt $P/diag.txt 4000 3 8 60 300; done
./c2 coll $P/diag.txt $P/h0_1.txt 4000 4 8 60 300
