# Second batch (T4 o0 where not named; r1 = with point 4; R = rounds)
| Question | Answer | Solver s | Proof steps checked |
|---|---|---|---|
| 2x2x2 r1 Td; S3 | impossible | 0.0; 0.6 | 106; 64720 |
| 2x2x2 T6 r1 T; Td | impossible | 0.7; 0.1 | 4837; 2289 |
| 3x1x1 r1 XYF o0; o1 | impossible | 0.3; 0.3 | 37260; 6691 |
| 3x3x3 r1 C3 o0; o1 | no answer | 22; 22 | - |
| 3x3x3 r1 C3 with twist I, o0; o1 | impossible | 6.4; 3.5 | 287433; 277526 |
| 2x2x2 T, R=3, r0 | impossible | 0.3 | 4259 |
| **r1 with twist:** 3x1x1 o0, o1 (I); 2x2x1 (C2; F+C2); 2x2x2 (C2x+C2) | **found** | 0.4 to 6.2 | designs tested |
| **R=3, r1, twist:** 3x1x1 o1 (I); 2x2x1 (F+C2) | **found** | 7; 17 | designs tested |
| **R=4, r1, twist:** 2x2x1 (F+C2) | **found** | 40 | design tested |
| T x: r1 exchanges alone; faults alone | impossible; impossible | 0.0 | 757; 173 |

T x = 2x2x2 with T. Twist = the surroundings are the digit-wise opposite of their own image (I: u -> -u; C2: u1,u2 -> -u1,-u2) and B is the opposite of the image of A. The rule allows this since F(n) = F(6-n). B's run is then A's run mirrored and inverted.
(c) No general reason exists: the twisted designs are counterexamples for points 1 to 4. A symmetry forced on E itself (MM, FF, T, XYF) was the obstacle.
Two partial reasons, any T. Size: the rule is reversible, so a fault deep inside cannot leave. Every box cell needs an outside cell within T+2 steps.
Test cells: if the outside is equal in both runs at every tick, some just-written box cell must agree in A's and B's runs at some tick. Otherwise no neighbour outside reacts to it, the box runs on its own and the fault stays.
Tests: sec.py's own simulator, and check.py (dense, written separately, random digits wherever nothing should matter).
Limits: R=4 has one fault, in rounds 1 to 3, all waste kept. Two faults (rounds 1 and 3) end right in only 18 of 128 cases. E is one large fixed pattern (3279 ones among 6558 cells for R=4), not shown to go on for ever. Faults outside the box are not covered.
Used 303 of the 380 seconds.
