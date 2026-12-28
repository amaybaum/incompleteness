# SHEET-1: curvature-count world (candidate A1)
Paper estimates (box formulas) were made before this sheet; program not yet run.
- Cell states: 0 (free) or 1 (stuck), cubic lattice, d=3; plus one whole-number store ("demon") k>=0 per cell.
- Rule: chequerboard ticks; a cell flips iff the change of the count N below can be paid by/into its store. Range 1. Reversible, not linear.
- Starts: any finite body, any stores. No special weights.
- Conserved energy: E = N + sum of stores. N = number of lattice edges at which the body's boundary bends (exactly 1 or 3 of the 4 cells round the edge are stuck; 2 diagonal cells count 2). N>=0, so bounded below. Reason: simplest whole-number count that is zero on flat faces.
- Observer: outside; discards stuck cells' stores.
- Area A = number of faces between stuck and free cells. Clock = tick. Distance = cells.
- Surface gravity: NOT defined by a signal law here. Only the price dE/dA is tested (point 1 of the packet), and whether it can be one number for a whole boundary.
- Tests fixed now: (a) set of values of dN over all single-cell flips; (b) price of the same flip on bodies of different size; (c) layer price on boxes a,b,c.
