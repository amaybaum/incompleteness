# SHEET 2 (I1) - kick-drift law K(R), d=1 line, and long rounded run
LAW K: a cell x holds one bit n(x,v) per velocity v in Z/m (representatives -(m-1)/2..(m-1)/2). One tick, everywhere the same:
 kick: all contents of cell x change v -> v+F(x), F(x) = sum over cells y with 1<=|y-x|<=R of sgn(y-x)*rho(y), rho = number of bits set;
 drift: bit with velocity v moves to x+v. Both are bijections of finite-alphabet configurations. Empty = vacuum. No clock, no walls.
Particle picture is exact while |v|<(m-1)/2. Pair: relative r, w: w -> w-2 sgn(r) [|r|<=R], r -> r+w. BOUND = |r|<=R at every tick for ever.
## Run 2a (exact enumeration, integers): all bound pair states for R=1..8; orbits, periods, largest |w|.
## Run 2b (exact enumeration): third identical particle, speed u=1..8 relative to the pair lattice frame, against each bound pair state
 (total momentum P=0 and P=1), all start offsets 0..(u*period-1). R=3. Outcomes at separation > 3R and receding:
 same orbit / other bound orbit / exchange (projectile stays, a former member leaves) / three free / undecided at 5000 ticks.
 Controls: (i) F=0: nothing changes, and a pair with w!=0 separates; (ii) momentum exact; (iii) direct cell law on bits (ring, m=31) agrees
 with the particle calculation and inverts exactly; (iv) external kick delta on one member: held iff the new state is in the bound list.
 PREDICTIONS: pair survives in >50% for fast projectiles (u>=5), <50% for u=1,2; unchanged orbit 10-40%;
 undecided 0 (theorem T3 forbids eternal capture, long resonances possible).
 Decision rule: "survives impact" is claimed for u only if survival (same+other+exchange) >50% of all offsets AND at least one offset gives same orbit
 with changed centre velocity OR excited orbit (i.e. there was a real interaction).
## Run 2c: three incoming free particles (x1=0,v1=0; x2,x3 in -8..8, v2,v3 in -6..6, all 48841 states), followed both ways in time <=3000 ticks.
 Two-way table past type x future type (free / bound pair + one / three together). PREDICTIONS: two particles alone never bind (exact, 2a);
 three free -> pair + one: 5-25%; table roughly symmetric (time reversal; window not exactly closed).
## Run 2d: N=2..8 particles, random x in 0..R, v in {-1,0,1}, distinct; R=3; 200 seeds each; time to first escape (gap >4R), cap 100000 ticks.
 PREDICTIONS: lifetime falls with N because kicks grow with N; some eternal (periodic) at N=3.
## Run 2e: rounded rule, A=1 and A=3, 3 seeds each, box 120, 100 steps: PREDICTION: width keeps growing linearly (no arrest), sum|u| grows.
