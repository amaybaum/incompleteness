# SHEET 3: catalogue of exact movers
SHEET 2 gave an exact mover: box 4x4x4, |u|<=2, 5 ticks per cell. My prediction there (none) was wrong.
What: (1) SAT with the same generator for other speeds, directions, periods, symmetric shapes, other backgrounds (q=5, c=0,1); several solver seeds for different shapes. (2) every hit is replayed 20 periods in an unbounded lattice (python dictionaries, no box).
Control: the replay must fail for a glider with one core cell changed (else the replay is blind).
Prediction: movers exist for slower speeds (d/T <= 1/5) in many shapes; none at 1/4 in boxes up to 4x4x4 (already UNSAT there), perhaps 1/4 in larger boxes; at c=0 none.
Reading: list of (speed, direction, box) SAT / UNSAT / time-out. Time-out = no statement.
