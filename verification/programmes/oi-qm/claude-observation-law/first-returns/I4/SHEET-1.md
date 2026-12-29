# SHEET-1 (I4) — sealed before the first run

Setting. World W=(Z/q)^{2n}: one pair (p,c) per cell; rule (p,c)->(c,aAc-p), A symmetric.
Pairing w((p,c),(p',c'))=p.c'-c.p' on linear quantities. T = target cells, initially uniform.
K = linear quantities of the other cells M whose initial values are supplied (known); all else uniform.
F_R(t) = initial target quantities recoverable from ALL pairs in region R at time t (with K known).
f = number of doubly known pairs (rank of w on K is 2f), g = same for the unknown part (rank on K-perp is 2g).

Families, chosen by criteria before testing: (a) released rule a=1; (b) smallest change: normalised coefficient a=1/d mod q,
or a non-reciprocal (directed) coupling; (c) rounded rule floor(sum/d)-p mod q; an arbitrary quantum check: stabiliser states.

Predictions
P1. K Lagrangian (f=g=0): F_{R^c} = commutant of F_R in T, EXACTLY, for all q prime, d, R, t. dim sum = 2m.
P2. General K: -2g <= dim F_R + dim F_Rc - 2m <= 2f. Both ends attained somewhere in the native rule.
P3. Quantities recoverable from both R and R^c commute whenever K is isotropic; with a fully fixed rest they need not:
    d=2,q=3,L=5,t=3, holder {i}, neighbour target: fixed rest gives excess 2; half-known rest gives 0.
P4. Directed (non-symmetric) coupling, half-known rest: P1 fails with positive excess.
P5. Rounded rule d=2 (small q), half-known rest: I(T:R)+I(T:Rc) differs from 2m log q; sign not predicted, I guess >
    in at least one instance (exact enumeration).
P6. Nonlinear reciprocal kicks on two cells of Z/3 generate a group containing Alt(81), hence can turn two half-known cells into one fully known cell.
Decision rule: P1 false if any single instance fails. P5: any instance with excess > 0 refutes protection for that rule.
Controls: w preserved by the step matrix for symmetric A (exact), not for directed A; t=0 gives F_R=T if T in R, 0 else;
rank code cross-checked with brute-force enumeration of entropies on one small instance.
