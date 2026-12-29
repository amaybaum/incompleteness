# SHEET-5 (LEAN, third task), written before the first program of these topics
Tested by the Lean checker only. Refuted = the file does not compile, or a needed step forces an extra assumption (then said).
1. OnlyChains.lean
 (a) whole-number square M, one-to-one on whole-number vectors, every start stays bounded => M^r = 1 for some r > 0. Controls: [[1,1],[0,1]] (unbounded), the zero matrix (not one-to-one).
 (b) energies >= 0, >= c > 0 at disturbed cells, total E at every time => at most E/c disturbed cells at every time. Control: no floor.
 (c) Newton's form u(t+1)+u(t-1) = G u(t), G whole-number, symmetric, row sums 2 in the own component and 0 in others (momentum, EQUAL masses),
   EVERY whole-number start is legal and keeps its stretches bounded, each component has >= 2 members => every row has exactly two entries 1, both in its own component, rest 0; also connected, no two-colouring.
   Expected: provable from the motion itself, no value of G assumed. Controls: star of three excluded; star has non-trivial bounded special starts, so "every start" is needed; ring of four grows.
   Not expected in the time: the words "path or odd ring" as an enumeration.
2. Losses.lean: L5 (return), L4' as counts (possible joint records <= Q; G^K <= Q). Controls: endless shift; one hidden digit hiding K records.
3. OneLaw.lean (if time): the table is self-undoing; at most 2^n histories out of 4^n if fast partners meet nobody.
