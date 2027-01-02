for N in 4 6 8; do ./plan G1 CA2 $N 0 40 0.5; ./plan G1 LIN $N 0 40 0.3; ./plan G1 RAND $N 1 40 0.5; done
