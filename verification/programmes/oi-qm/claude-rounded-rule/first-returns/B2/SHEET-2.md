# SHEET 2: exact search by a satisfiability solver (cadical)
What: a pattern u(t), t=0..T-1, with u(t+T, x+d) = sg*u(t,x), support at tick t inside a box w that is shifted by floor(d*t/T); all rule equations of all cells in and next to the box, both without wrap (|u|<=M at all ticks) and with wrap (q, c). "UNSAT" = no such pattern of that size, period and strength (solver result, no proof check).
Demand for d != 0: some |u|>=2 at some tick (needed, see proof in REPORT). For d=0: some |S|>=2 (M1) or some |u|>=2 ("strong").
Controls: (a) the generator with the ring's box 2x2x2, M=1, d=0, T=36, demand |S|>=2 must be SAT; (b) T=4 with demand |S|>=2, M=1 must be UNSAT (resonance proof: a flipper with |S|>=2 grows); (c) every SAT answer is replayed by an independent simulator in a big empty lattice for 20 periods; (d) with T=1..: the linear rule is not used.
Ranges: straight (1,0,0), (1,1,0), (1,1,1) and (2,0,0) displacements, T from 2 upwards as budget allows, with mirror/fourfold symmetry for bigger boxes; backgrounds: far from ends; q=5 c=0; q=5 c=1, 2; q=7 c=0.
Prediction: no exact mover in range; exact non-moving patterns with |u|>=2 perhaps exist for T>=6; at c=0 none that is non-zero (since -1 is a strong kick).
Reading: SAT and replay ok with d != 0 = exact mover (then M2 test). UNSAT everywhere = nothing in that range only. Time-out = no statement.
