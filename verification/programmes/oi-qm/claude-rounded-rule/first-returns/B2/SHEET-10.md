# SHEET 10
(a) more one-colour movers: enumerate (blocking, up to 25 each, 5 s per solve) in 4^3: d=(1,0,0) T=5 sg+; d=(1,1,1) T=5 sg-; |u|<=2 and |u|<=4 (3^3). M2 test (own colour, margin 1) for each. Control: h0_1/diag shapes must reappear.
Prediction: none reaches 90 %; best about 65 % (diag).
(b) the c=1 mover found at q=5: replay with the plain rule (no wrap). If it repeats too, it needs no wrap and holds for all q; else it is a wrap mover. Movers diag, h0_1, h0_2 raw at q=5, c=2 and c=1, c=0. Prediction: c=2 yes, c=1 and c=0 no.
(c) lumps with the background at the end of the alphabet: q=5,7,16,64,256, c=0 (control c=q/2), random values 0..A (A = 1, 3, q-1) in blocks W=2,4,7, 20 starts each, 40 ticks: width, share with width <= W+4 (compact or slow), speed of the edge. Prediction: none compact at c=0; edge moves at about 0.5-1 cell per tick.
