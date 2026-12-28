# SHEET 1 (S1), written before the run
Question: N(T) = number of cells on which the pulled-back character tau^T a is non-zero (union of both slices). Does its minimum over q^m<=T<q^(m+1) grow, including at T near q^m? (Paper theorem A says N(T)->infinity for ALL T; proved rate only log T/loglog T.)
Method: exact integer orbits on Z^d (finite support, no wrap; two paddings must agree). a = single cell, d=2: q=2,3,4,5; d=3: q=2,3.
Predictions: (P1) minimum per block grows by a factor >=1.5 per level m. (P2) N(q^m) grows like a power of T. (P3) counterexample: with the earlier slice fixed, the observable x_P - x_(P-2) depends on exactly 2d cells for P=q^m, q prime.
Controls that must FAIL to grow: d=1 basic rule (N<=2 always for the sliding character), and first-order rule x'=(1+z1+z2)x where N(q^m)=3.
Success: P1 holds in all cases and controls stay bounded. Stop: 25 s; no refit of ranges after the run.
