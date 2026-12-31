# Notes on energy against motion (set aside on a change of question)
Status: pen-and-paper sketches only. Nothing here was computed, checked by a program or put in Lean.

1. Proposition (a) is false as stated [proof sketch].
 - d=1, q=2, new = left xor right xor old. Energy = number of pairs (new cell, old neighbour) that differ. Exact, positive. A single one moves for ever.
 - Any d, q=2, if the law may single out one axis: stack of such lines.
 - Cube-symmetric law whose values may turn with the cube: q=d+1 (3 in d=2, 4 in d=3). Values 0 and one "a" per axis. Cost of 0 is 0, cost of a is 1-(number of a-neighbours along axis a). The old value is exchanged only with a value of equal cost. Energy per axis = vertices minus edges of a forest, so positive. A single a moves along its axis.
2. Proposition (b), candidate counterexample: q=2^d (4 in d=2, 8 in d=3), one bit per axis. Particles are the differing pairs along each axis.
 One particle on an axis at a cell: flip that bit (it passes). Head-on pair on axis a and none on axis b: flip both bits (the pair turns).
 This is the 4- or 6-velocity lattice gas written as a one-field two-slice law; energy and momentum exact. Sound expected, NOT measured.
 P2B's law C (gas + T={3} spin, 8 bits per cell over two slices) is then a one-field law with 16 values. NOT checked by program.
3. Scalar values, q=2 (rule sees only the neighbour pattern up to the cube group): open.
 - Movers need a background with loud and silent ticks (P2A T1-T3).
 - T={1} in the background 0,1,0,1 has the exact positive energy (2d-1)a+b-e (a extra ones, b holes, e adjacent pairs), but every finite pattern stays in its octahedron for d>=2: loud tick raises the level by one, silent tick needs 2d-1>d neighbours.
 - Planned: 64 laws (d=2), 1024 laws (d=3), densities on two stars modulo a prime, then linear programming for positivity. Not run.
4. Without loss of generality: densities may be averaged over the cube group and restricted to one of the two sub-lattice worlds, if they may depend on the phase of the background.
