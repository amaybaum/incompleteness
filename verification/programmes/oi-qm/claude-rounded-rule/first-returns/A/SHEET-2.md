# SHEET-2 (before the runs)
Results of SHEET-1 known: G0 violated for all 12 pairs, 184 triples; G1 balanced for all pairs, point-symmetric triples and all P=0; 56 bent triples unbalanced, all at P!=0; exclusion alone (b=0) already unbalances the 4 L orientations... (8 triples).
No integer-program solver is installed; the balance is a network (min-cost unit-capacity flow, one per P and E), solved exactly by successive shortest paths.
Change to SHEET-1: symmetry under reversal is imposed (P -> -P obtained by reversing), invariance under rotations/mirrors is NOT imposed; it is measured only.
Run R (repair.py): for P in {(1,0),(1,1),(2,0),(2,1),(3,0)} and every energy level, smallest number of extra forbidden moves between linked triples. (k,b)=(1,1),(1,2),(2,1),(1,3).
 Prediction: feasible everywhere; largest total for b not a multiple of 2k. Infeasible anywhere = no step for that (k,b) in class G1 with these ends -> report obstruction.
Run T (table for k=1,b=2): v'=v if bonds are 0 before, at and after and it is allowed both ways; the rest: slow in <-> fast out (sorted by K then v, reversed). -P from P by reversal.
Run V (verify.py, separate code, reads only the table; torus 10x10, all triples up to translation, all arrival velocities, E=-4..5):
 checks: image distinct cells, P, E, h'>=0, image is a state, no two states with the same image, reversal symmetry; counts of linked states with different bond number, also from h=0.
 Controls: V must FAIL on (i) a table with one outgoing entry exchanged for a neighbour entry's, (ii) the G1 table with the extra forbidden moves put back.
 Prediction: V passes, >0 bond-breaking steps from h=0.
Run D: 3 particles on torus 16x16, 200 starts (seed 1), 400 steps forward, reversed, 400 steps: exact return; count bond changes. Control: one velocity altered at the turn must not return.
