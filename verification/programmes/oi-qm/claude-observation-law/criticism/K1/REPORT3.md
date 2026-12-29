# REPORT3 K1 (critic of the standing-supply theorems and of report Q, sections 1 to 3)
FIRST3.md was hashed before returns3/ was opened. Own programs: my/h.py, i.py, j.py, k.py, l.py, m.py, n.py (own polynomial code, no use of st.py or sym.py). "Checked" = proved or run by me.

## Standing supply (STATEMENTS3, THEOREMS)
1. **OK** T1: true for every q >= 2 and sharp (smallest box 2t-1: d=1 t<=5, d=2 t<=4, q=2,3). My proof is the one of Theorem S. The second proof (odd in time) is also right and gives the same bound for d >= 2, given the front theorem.
2. **OK** T2. The step to rank one holds: all translates commute <=> the P-valued form vanishes; it is non-degenerate on E^2, so an isotropic K has E-rank <= 1; P is factorial, so K lies in P k with k primitive. The width step holds because widths add under multiplication over a field and the maximum over the two slots is attained.
   I have a second proof without the front theorem: bounded width infinitely often makes F^n k = c z^m k, so lambda^n + lambda^-n = c z^m + 1/(c z^m); but this is a polynomial in A with every z_i^n at coefficient 1, impossible for d >= 2.
   The front bound 2t <= W_k + W is quoted from SM 4.1.2, which is not in this folder; it agrees with my search for W_k, W <= 3, q=2,3.
3. **OK, my error** The extension of T2 to d=1 is right. FIRST3 says "d=1 false (movers)"; that is wrong: a mover does not commute with its own neighbour translate. STATEMENTS3 may drop "d>=2".
4. **OVERCLAIM** THEOREMS, "What it means": "so does every start that looks the same everywhere." T2 covers only: q prime, a *linear* known set, half known, invariant under *every* translation exactly. Starts alike only on average (an independent random choice per cell) are not covered. Report Q's own table has that case by calculation (gone at t=3 in d=2, not gone at t=7 in d=1).
   Correct: "so does every half-known linear start invariant under all translations, q prime".
5. **OK** T3 finite test: F^N + F^-N = A_N for N = q^k; induction on |s| from 0..N is complete, with s = N needed. Count: conditions (N+1)(2m+1)^d, degree 2, 2(mN)^d unknowns: Chevalley-Warning is applied correctly.
   **Too weak** "N >= 6 in d=2": the inequality (N+1)2^d < N^d already holds at N=5 (25 > 24, first box m=25), so q=5 has period 5, not 25. In d=4, N=3 suffices (m=9). N>=4 for d=3 is right for this count.
6. **GAP in the table, improves the result** The q=3 example listed under N=9 has period 3 already: all pairings with N=3 vanish for s<=3 (the finite test) and for s<=30. So the row "3,2 | 3 | 0; 0" (boxes 2 and 3) must not be read as "no period 3": box 4 has one.
   Reproduced: 0 (N=1), 232 (N=2), 911 (N=4), 0 (q=3, box 2), 0 (q=3 box 3, one slice), 47 (d=3).
7. **OK** T4: proof correct; pairings vanish for s<=30 and on tori L=4,6,8 (rank of K 12, 30, 56 of 16, 36, 64, no non-commuting pair). Counter-controls ((0,0) alone; (0,0)+(1,0); N=1) fail as they should.
8. **WORDING** T5: true, all q, but the cell and the two memories must be taken at the SAME time and be disjoint, as the proof uses. STATEMENTS3 does not say so. For a cell at an earlier time K must also commute with the cell's quantities. Otherwise false: K = {p of the cell} is known to everybody, and a later region can hold its c.
9. **OK** Consistency of the invariant start. "K = 0, everything else uniform" is the Haar probability on the closed subgroup {x : k(x)=0 for all k in K}; it exists on the infinite lattice and the rule preserves it. With other values the *set* K is invariant but the values change with time; the reader then needs a list and a clock. State "all known values 0".
   It is an infinite preparation in step with an N-grid. On the 8x8 torus it fixes 56 of 128 values, i.e. almost the full half-known amount.

## What the standing supply gives an inside apparatus
10. **GAP, important** "Keep a known quantity ... for ever" is not yet a supply. In the undisturbed start u is known at every time, so u is independent of everything unknown at every time: it never becomes a record of anything. A record appears only if a target that K does not cover is put in, and that breaks the invariance. Point 4 of report Q ("clash") asks for protection AND a lasting local signal; T3 shows only the first half.
    A repair is available by linearity: an *added* disturbance delta gives u(x_t) = known + u(F^t delta), free of noise. This must be stated and is what refutes the clash. It detects disturbances from outside, not values already in the supply.
11. **New limit (my proof)** For N = q^k no single cell ever holds a standing known quantity: for u = (alpha, beta) at one cell, the pairing with F^s u at grid shifts contains alpha^2+beta^2 at s=1 and alpha beta times the grid part of A^j; for j = q^k this is A_N, not 0. So alpha beta = 0 and then alpha^2+beta^2 is not 0. Checked for q=2,5,13. The supply is always a *link between cells*, never a ready pointer cell.
12. **FALSE in general: report Q, Answer 2**: a memory can make the next supply cell fully known "only by owning both values of its own cells over a width that grows with time." In the start of T4 (all known values 0) the cells (0,1) and (1,0) are equal at every time: 0 exceptions in 64000 comparisons (8x8, 20 random starts, 200 ticks). So a memory of ONE cell, owning both slots, knows both values of another cell for ever.
    The words "privately" and "both values" survive (Lemma M, Lemma T). The growing width belongs to the start "all current values known". It follows that private loss of the restriction can be standing, with fixed memory size.
13. **GAP** Fragility. One unknown cell in the T4 world disturbs u at distance 2 at 16 of 33 and 32 of 65 times: the damage does not fade there. By parity other places are never touched. A finite density of unknown cells was not studied by anybody; I expect the supply to be lost. T3 is therefore not a mechanism.
14. **OVERCLAIM, small** "No compact device that uses the supply exists under this rule (it has no compact objects for d >= 2)." The radiation theorem excludes confined patterns; the stronger and correct reason is superposition: no part of the rule can switch or gate.

## Report Q, sections 1 to 3
15. **OK** Lemma M, Lemma T, Theorem S (also W <= 2t for all p known). Correct and short.
16. **OVERCLAIM (R1)** "Every candidate with finitely many preparable states fails R1 exactly", hence "no candidate gives a quantum bit", marked CONTRADICTED. The polytope argument is right but rejects too much: a real quantum bit handled by a bounded device with finitely many programs also has finitely many preparable states and fails R1. So the test does not separate the candidates from quantum theory.
    For a sequence of ever larger devices the closure can have infinitely many extreme states; that case is not treated. Correct: "R1 cannot hold exactly for any bounded device; whether it is approached is open for every candidate". The same holds for (iv): right for a fixed finite system, silent about larger and larger ones. The verdicts (C) hold for the yes/no marks shown, as the report says; "CONTRADICTED" in the table reads as if it were the whole law.
17. **OVERCLAIM (R3, W, L)** "The changed laws lose the restriction." I tested L (law 354), c or p known, all splits. Excess needs memories that are most of the world:
    | ring | 1+1, 1+2 cells | 2+2 | 2+3 | 3+3 | largest |
    |---|---|---|---|---|---|
    | 6 | 1.000 | 1.006 (up to 1.052 with other known values) | 1.113 | 1.200 | 1.352 (5+1) |
    | 7 | 1.000 | 1.000 (6 random supplies too) | 1.097 | 1.144 | not run |
    | 8 | 1.000 | 1.000 (t<=4) | not run | | |
    At fixed memory size the excess was gone at ring 7 to 8 over the times tested. Correct: "as an exact law for memories covering most of the world the restriction fails; for small memories no violation is known". The published 1.201 is not the maximum: 1.352 occurs at ring 6 with p known. R3 and W: not tested by me (definitions not in this folder); the same doubt applies.
18. **OK with a limit** "Hidden or absent": "in general there is none" is right, every finite table has a deterministic model. "Inside linear R none for shared records" holds for odd q, half-known supply, linear readings.
    **OVERCLAIM** "A value above 1 would show both quantities present." It would show that the quantum limit is broken; theories without hidden values can break it too. Correct: "would exclude quantum theory for this pair".
19. **OVERCLAIM** Answer 3: "The ban on sharing survives; the ability to record does not." True for the starts all c or all p known. T3 replaces it; the sentence needs "for this start".
20. **KNOWN (memory)** Setting and tools of T1 to T3 are those of Clifford quantum cellular automata (Schlingemann-Vogts-Werner; Guetschow et al.: gliders, invariant stabiliser states, spreading); at q=2 the T4 start is a translation-periodic stabiliser state. The existence proof by Chevalley-Warning I do not know from there.

## Strongest result, counterexample, next test
- Strongest: T2 and T3 together (alike everywhere: supply dies; with a period: a known quantity stands for ever). T5/Lemma M hold in both.
- Strongest counterexample to its use: finding 10 and 11: a standing quantity records nothing by itself and is never one cell.
- Most decisive test: T4 world plus one added disturbance (both values unknown) plus a small density r of unknown cells. Compute how many quantities of the disturbance a box of fixed width W holds at time t, as t and r vary, and whether a second box can hold a non-commuting one. That decides at once signal, protection and robustness.

## Not checked
Main 3.2/3.4, GR 3.3 and SM (not in the folder), so R2 to R6 and conditions (i)-(v) only for internal logic; ring-25 table; 420 random memories; R3 and W numbers; "one-record memory" shares; the 0.309 / 0.201 inequality; section 4. Processor use 62.9 of 150 seconds in total.

## Summary
1. T1, T2, T3, T4 are correct. I found independent proofs for T1, T2, T4 and checked T3's finite test and count.
2. T2 also holds in d=1; my own first note was wrong there.
3. T3 can be sharpened: N>=5 suffices in d=2. The q=3 example has period 3, not only 9.
4. T5 needs "same time, disjoint cells"; without it, it is false.
5. The invariant start is a consistent state (Haar probability on a closed subgroup) if all known values are 0.
6. "Every start that looks the same everywhere" is too wide: only linear, half-known, exactly invariant starts, q prime.
7. GAP: a quantity known for ever records nothing. The clash of report Q falls only with the added step u(x_t) = known + u(disturbance).
8. New: for N a power of q no single cell is ever standing-known; the supply is always a link between cells.
9. FALSE in general: report Q, "over a width that grows with time". In the T4 start one cell knows both values of another cell for ever (0 exceptions in 64000).
10. Fragile: one unknown cell disturbs a nearby standing quantity half of the time, without fading.
11. Report Q's Lemmas M, T and Theorem S are correct.
12. OVERCLAIM: "no candidate has exact questions" is true of every bounded device, a real quantum bit included. It decides nothing about the candidates.
13. OVERCLAIM: "changed laws lose the restriction". For law L the excess needs memories that are most of the world: 2+2 cells give 1.006 to 1.052 at ring 6 and exactly 1 at rings 7 and 8. The maximum at ring 6 is 1.352, not 1.201.
14. OVERCLAIM: two-copy value above 1 breaks the quantum limit; it does not show that both quantities are present.
15. "Hidden or absent": the negative verdict is right.
16. Deciding test: T4 world + one disturbance + a small density of unknown cells.
