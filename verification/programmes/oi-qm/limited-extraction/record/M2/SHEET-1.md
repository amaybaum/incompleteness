# M2 sheet 1 (written before the first program)
Claim (paper proof first): weakest push p=1 on a cold resting body of N, kinetic energy a sum over particles, step = velocity:
one-to-one forces  #(moving body states) >= N * #(resting body states); but moving states are (shape, token holder) pairs that can step, so < N*#shapes.
So some cold inner state cannot take up the weakest push.
Tests, line, ordered, pair with bond length 1..L plus one loose particle, sector P=1, energy = cold pair + one token.
T1 flow (each configuration: units in = units out, far edges forced to 1, near edges 0..c). Region "left channel only" (all pushes taken up):
   expected infeasible for L=1..5 and c=1..4. Refuted if feasible once.
T2 same with both channels joined through the near zone (one shape may fail): expected feasible for L>=2; exactly 1 of L incoming units per cut goes to the far side. Control that rejects: force all L to be taken up -> infeasible.
T3 escape by warming: moving pair states doubled (one heat unit on one of two owners). Left only: expected feasible exactly for L=2.
T4 escape by dropping "step = velocity": all 2L (length, holder) states legal, cycle of 2L steps with 2L particle steps.
   Look for a bijection with a loose particle on the left for L=2,3, near zone small. Expected: exists. Refuted (for the stated zone) if no perfect matching.
   Then run it: 10,000 steps, bounded centre error, every incoming push taken up, inverse checked. Control: delete one near state -> matching must fail; change one entry -> not one-to-one.
T5 chain of 3, bonds 1..2, all 12 (shape, holder) states: is there a permutation with every cycle mean displacement exactly 1/3? Expected yes.
