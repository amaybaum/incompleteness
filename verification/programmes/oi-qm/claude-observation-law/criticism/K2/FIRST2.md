# FIRST2.md - from STATEMENTS2.md only. Programs my2/w.py, a.py, b.py, c.py (own dictionary code)
F1 TRUE. E=d(|u|^2+|v|^2)-u.S(v), an integer; change = (w-u)(d(w+u)-S)=0 in both branches. Reversal: swap the two slices. Checked on 200 random states. E>=0, zero only for constants.
F2 TRUE in substance, wording off: after 4 ticks the pattern is shifted by one diagonal cell with the OPPOSITE sign; it recurs exactly after 8 ticks, 2 cells. Own search (4x4 box, <=4 cells, E<=8, 19604 states): exactly one mover per diagonal direction
 (8 phases); no mover with E<8 in that class. Speed sqrt2/4. Minimality in general not shown.
F3 First sentence TRUE: own enumeration, one incoming carrier, all lines, phases, directions: single cell 112 of 112 contact cases, pair 128 of 128: object back, one carrier leaves. But the object can be displaced by 2 cells (32 of 112; pair 8 of 128).
 224/256 must include equally many no-contact cases (the two parity halves never interact).
 "Hence any number of successive impacts" needs: each carrier arrives alone, after the previous one is gone and in clean vacuum. FALSE otherwise: two carriers at nearly the same time: in 69 of 500 random starts no standing cell is left.
 Trains of 3 on one line, spacing 10 cells: 3 of 24 destroy it (most hits send the carrier back along the line into the next one).
F4 TRUE under: finite range nearest neighbour, g(0)=0, "suffices" meant for every excited value and every direction; box = common box of both slices; g not depending on the cell. Freeze: a cell outside a box has at most one neighbour in it.
 Spread: once the later slice is at least as far out as the earlier one, the front advances one cell per tick; the opposite ordering cannot last. "Two values: no third case" needs g symmetric in direction. W is NOT in the class (else branch is +before),
 so F4 does not cover W; W is the mixed case (+-1 alone does not excite, +-2 does).
F5 OVERCLAIM: reversibility alone excludes only: everything ends in a bounded region with finitely many reachable states and nothing leaves. The arriving body may be absorbed if anything else leaves; with infinitely many cell states even that is not excluded without an energy bound.
F6 FALSE. If x=f(n1+n2), S=2(f(s+1)+f(s-1)) is always divisible (any d: d*(...)), so EVERY diagonal profile moves exactly, undamped, speed 1/sqrt2 (checked: random profile, 500 ticks). Also a pulse of values 2^T*integers obeys the wave rule exactly for T ticks
 (checked T=24: expands and leaves the centre, equal to the real wave rule). What is true: for rough or generic small data the mean obeys m_{t+1}=average of m_t: diffusion with D=1/(2d), no sound (checked: 6.01,5.29,4.53,3.84,3.21 against 6,5.09,4.32,3.66,3.11).
 It does not "stay": it spreads diffusively. Needs share of divisible cells 1/2 and no correlation.
F7 Rhetoric. W is not close to the released rule: whole numbers instead of mod q, factor 1/d, a condition, nonlinear. "Binds": standing pair has E=3 < 2+2, so there is a binding energy 1, but the standing single cell is just a cell its neighbours cannot excite.
Relation to the node rule (derived before reading): put a_c(n)=v(n-c)-u(n) (difference across a space-time link). Sum of a_c = S-2d u, so the condition is the same. If divisible: a_c -> A/d - a_{-c}, exactly the node rule. If not: W gives a_c -> -a_{-c} (link number reflected with sign),
 the node rule gives a_c -> a_c (passes). They differ at every non-divisible node (equal would force sum 0). E_W = 1/2 sum a_c^2.
