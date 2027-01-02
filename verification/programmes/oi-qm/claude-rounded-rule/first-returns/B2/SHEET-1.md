# SHEET 1: regenerate the survivor
What: same random stream as rounded.c (seed 88172645463325252, 16 draws used by its mod-3 control, then 160 starts), box 40^3, starts dropped when their box is wider than 20.
For the survivor: both slices, period, S seen by every cell and its environment; 6000 ticks; then every single-cell change (+1,-1) of every cell in the block with margin 2 (6^3 cells), both slices: result = "compact again" (box <= 8 after 200 ticks, or until box > 24).
Control: the set must hold exactly one survivor, in A=1 (record: 1 of 160). If I get 0 or 2, stream or criterion is wrong. Second control: running back 6000 ticks returns the start.
Prediction: only values -1,0,1; every cell in and around sees |S|<=1 at all times, so R(S)=0 everywhere and each cell flips sign on its own, period 4; nothing binds. A single change either stays compact (also a flipper) or, when it makes some |S|>=2, spreads.
Reading: if some cell sees |S|>=2 -> cells act on each other, level at least a candidate for M1. Otherwise M0.
