# SHEET-1 (M1), written before any program
Idea: state = previous place y and present place z of each particle (integers, 1 or 2 components), whole-number heat, bond arms.
Step = C (contact swap, z frozen) ; F (bond flips, z frozen) ; H (y' = 2z-y+force(z), force = unit spring on bonds that exist).
Energy = sum |z-y|^2/2 + sum over bonds (s_y.s_z/2 - D) + heat, D=2, rest length 5.
T1 one-to-one: inverse program undoes the rule, and all images differ, for every state of small boxes
   (2 and 3 particles, all bonds, small heats). Refuted by one clash. Control: flip rule with the "already taken" clause dropped,
   and flip rule with a heat entry changed: clash expected.
T2 energy, momentum exact in every step, random hot crowds up to 40 particles, 1D and 2D. Control: H with the force
   dropped on one arm / D changed in the flip only -> energy must be seen to move.
T3 cold bodies (all lattice paths, 2..8 particles, 2D) hit by a particle of speed 1,2,3,4 at every particle, 4 directions.
   Expect: every hit accepted; speed 1,2 never break (energy proof), speed 3 on the end of a straight body along its axis breaks.
   Do not know: speed 3 and 4 in the middle or from the side. If never broken there, "strong hit" is only partly passed.
T4 front of the push moves exactly one bond per step.
T5 centre = start + t P/N for 10,000 steps (this is an identity once momentum is exact; control: no push).
T6 D=0: body must fall apart under every push of speed >=1 on its end (expect), others unknown.
Known weak points in advance: no built-in top speed, so range of a bond depends on energy; at most two bonds per particle.
