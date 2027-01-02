# SHEET 11 (I1) - three dimensions
(9d ran with fewer/shorter seeds than sealed: 59049 at 60 ticks, 4000 at 100 ticks. Completed here.)
## 11a cubic d=3: symmetric seeds: 40 000 random A=3, 200 ticks; 20 000 random A=6, 100 ticks. PREDICTION: no traveller.
## 11b same law form on the diamond lattice (3D, 4 neighbours, x' = S/2 - before if S even, else hold; E = 1/2 sum over bonds diff^2).
 Sites A(i,j,k) and B(i,j,k); A(i,j,k) has neighbours B(i,j,k),B(i-1,j,k),B(i,j-1,k),B(i,j,k-1). Seeds: random, 2x2x2 cells, A now, B next, values -1..1 and -2..2,
 20 000 seeds each, 200 ticks; traveller = hull >= 20 cells with <= 30 non-zero cells. PREDICTION: travellers exist (4 neighbours is what matters), 50:50.
 Extra charged: changed geometry.
