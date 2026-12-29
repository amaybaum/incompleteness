# SHEET-1 (written before any run)
Setting: 2D square lattice, 3 (and 2) indistinguishable particles, at most one per cell AFTER each move (two neighbours may exchange cells),
velocities rest/4 unit steps, kinetic k per mover, bond -b, one heat number h>=0 for the interacting group. State = (positions x, velocity v of arrival, h),
so a state is a move (x-v -> x) with heat; its energy is E=K(v)+B(x)+h. The step picks v',h' at fixed x, then x -> x+v'.
At fixed x: IN(P,E)=moves arriving at x, OUT(P,E)=moves leaving x. One-to-one step <=> |IN|=|OUT| for each x,P,E.
G0 (as stated): move x->y exists at E iff y distinct (and x distinct) and E >= K+B(y).
G1 (reversal-closed): additionally the reversed move must be a state: E >= K+max(B(x),B(y)), i.e. a state just arrived holds at least the heat its last move released.
Count 1: G0, all pairs and triples linked by L1 distance <=3 (exact, complete up to translation). (k,b)=(1,1),(1,2),(2,1),(1,3).
 Prediction: violated (pencil proof: at most-bonded x all energy shifts are >=0, some >0).
Count 2: G1. Prediction: all pairs and all point-symmetric triples balanced; bent (L) triple violated at P=(2,0) by hand; other bent triples too.
Controls: (c1) b=0, no exclusion: G0 must be balanced everywhere (can fail if the code is wrong). (c2) b=0 with exclusion: unknown, measures what exclusion alone does.
 (c3) G1 at P=0 must be balanced for every x (v'=-v).
Repair: smallest set of additional forbidden moves, invariant under rotations, mirrors and reversal, both ends linked triples, such that counts balance (integer program).
 Prediction: exists, a few move families. If infeasible: obstruction is real for this class -> report (c).
Reading: repair feasible -> build table and verify independently (SHEET-2). Infeasible -> drop symmetry, then report.
No seeds: everything is complete enumeration.
