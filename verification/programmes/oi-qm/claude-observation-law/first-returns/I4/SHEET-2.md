# SHEET-2 (I4) — sealed before runs 3 (tables), 4 (repeat test, quantum check, GHZ), 5 (nonlinear)
Run 3 (native trace, ring L=41, q=3, target cell 0). For supply c-known / all known / none: smallest arc |n|<=r holding 1 and 2
 quantities of the target at time t; plus holdings of the outside.  Prediction: 2 quantities need r about t (whole light cone);
 one cell less gives strictly less; total of arc and outside is 2 for c-known. A native example with one quantity held twice exists (search
 over cells/blocks in ring8 and d2L5). Three disjoint later readers: any quantity held by two of them commutes pairwise.
Run 4. Pointer model, q=3, target uniform, three pointers read first c, then p, then c again ("A-B-A").
 a. half-known pointers: P(3rd=1st)=1/3, all 27 records equally likely; b. fully known pointers: P=1; c. half-known, but a larger
 reader also reads the middle pointer's other slot: 1st recovered from 3rd with certainty (P=1); d. reads the middle pointer's record AND
 other slot: only possible outside quantum theory. Exact enumeration. Quantum simulation (qutrits, float) must give the same table for a and c.
 e. selected past: given records 1 and 2, the pair (c,p) between readings 1 and 2: c exact; p before reading 1 is NOT given by record 2;
    state after reading 1: both c and p known in retrospect.
 GHZ (q=2): the best classical assignment meets at most 3 of 4 parity rules, quantum all 4; the recoverable sets F_R are identical.
Run 5. Released coupling plus on-site c^2 (q=3, ring 4 and 5, half-known): excess > 0 somewhere.
 Group from: on-site kicks, c1c2 coupling, slot rotation on two cells of Z/3 contains Alt(81) (sympy is_alt_sym True is a proof by Jordan's theorem;
 False is inconclusive).
Controls: run 5 with the c^2 term removed gives excess 0; quantum simulation norm 1 and unitary.
