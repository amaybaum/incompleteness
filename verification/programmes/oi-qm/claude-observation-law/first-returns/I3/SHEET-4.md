# SHEET-4 (I3)
S1 lone rings (no contact with neighbours within the window): loss 4n (d=2), 8n (d=3) per tick within 15 %.
S2 rings really removed at t=0: count returns to the product value (within 4 sigma of sqrt(count)) within 60 ticks. Control: before removal.
S3 a straight unit is lost at rate 1.5 n (d=2: head-on equal sign n/2, side opposite sign 2*n/2) and 2n (d=3) per tick, within 20 %.
S4 command test d=2, n=0.01, D=20, read at T=28 (fixed in advance): command 1 = unit sent on the ring's row with right parity, 0 = nothing.
   P(gone|0)=1-exp(-4nT)=0.67; P(gone|1)=1-(1-exp(-1.5nD))*exp(-4nT)=0.92 (rough). Same at n=0.001: 0.106 and 0.974. Band 0.05.
S5 two rings, vacuum: there is a place for ring B and a late reading unit such that B is gone at the end if command=0 and present if command=1
   (or the reverse): the record in A causally decides B. Control: without ring A, B's fate does not depend on the command.
