# First answers of the second program (points 1 to 3; "r1" also point 4)

All faults and exchanges at once. "found" = partial design, tested by a plain simulator. "Seconds" = solver, wall clock.

| Question | Answer | Seconds | Proof checked |
|---|---|---|---|
| 3x1x1 T4 o0 e | no answer directly in 39 s; found with C2 and with F, so found | 6 / 17 | design tested |
| 3x1x1 T4 o1 e | found | 18 | design tested |
| 2x2x1 T4 o0 e | no answer directly in 39 s; found with FF and with MM, so found | 0.3 / 0.4 | design tested |
| 2x2x2 T4 o0 T | found | 0.0 | design tested |
| 2x2x2 T4 o0 e | no answer directly in 37 s; found by the T design | - | design tested |
| 3x3x3 T4 o0 Oh | impossible | 0.0 | yes, 21 steps |
| 3x3x3 T4 o1 Oh | impossible | 0.0 | yes, 80 steps |
| 3x3x3 T6 o0 Oh | impossible | 0.3 | yes, 29 steps |
| 3x3x3 T6 o1 Oh | impossible | 0.1 | yes, 111 steps |
| 2x2x2 T6 o0 T | found | 0.7 | design tested |
| 2x2x2 T4 o0 T r1 | impossible | 0.1 | yes, 211 steps |
| 2x2x1 T4 o0 FF r1 | impossible | 0.1 | yes, 8289 steps |
| 2x2x1 T4 o0 MM r1 | impossible | 3.3 | yes, 106040 steps |
| 2x2x1 T6 o0 FF; 3x1x1 T6 o0 C2 | no answer in 15 s; 17 s | - | - |

3x3x3 with Oh by hand: the six neighbours of the middle cell are always equal, so n = 0 or 6 and the middle cell never changes; a fault there stays. This holds for every T and every odd cube, also with T or Td.
Controls: circuit against plain simulator on 576 random runs, all agree; all 128 rows of the gate clauses; 7 damaged proofs, all refused.
Used 244 of 700 processor seconds.
