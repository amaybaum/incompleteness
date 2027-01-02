# C. What does copying cost, and is it the price of sustained observation?

## 1. Answer
There is one exact budget for reading, copying, noise and repair in reversible dynamics. It limits **how much** is held in separate places, never **which** question is copied.
Observation that keeps its source needs the same resource as copying (states prepared in advance), so good observation conditions make copying easier, not harder. A limit appears only when that supply is short.
The one restriction by type we had (COPY-1: half-known apparatus) belongs to the additive rule. **Rounded rule, q=2: a complete cell state is broadcast exactly although every apparatus cell in the world has only one known slot.**
In completely unknown surroundings nothing can be copied, not even a classical bit. No quantum-like uncopyability is found.

## 2. Results
| | Statement | Tag | Weakest point |
|---|---|---|---|
| R1 | Budget for any question U: sum of what separate parts know <= H(U) + readiness | [Lean] Info.budget, budget_card | one tick; the step must be injective on the starts; limits amount only |
| R2 | With errors: K^k <= M^(k-1) \|O1\|..\|Ok\|\|R\|; exact copies N^k M <= \|O1\|..\|Ok\|\|R\|; D >= N^(k-1) | [Lean] Budget.errors, copies, ready; attained | not always attained (integer sizes) |
| R3 | n rounds with repaired faults: \|S\|^k \|A\| E^n <= \|outside\| | [Lean] Budget.one_budget; attained in 3 small rounds [finite] | needs exact restoration of the memory |
| R4 | Every function (either bit, parity, everything) can be read with the source kept, using one ready register | [Lean] Budget.any_function | grants any permutation; not a native device |
| R5 | Half-known world, rounded rule q=2: complete state (a,b) in two disjoint pairs of cells at tick 2, raw values | [Lean] Half.copied; 2000 raw 3-D runs | 47 slots must have the right value; no return of the apparatus shown |
| R6 | Half-known start does not stay half-known: 7 cells in a row, cell 3 has both slots known at tick 3 | [finite] | the exterior is quiet (both slots known) here |
| R7 | Uniformly random surroundings: disjoint parts at one tick never both determine a non-constant f | [proof] | equilibrium of the apparatus is an assumption |
| R8 | One procedure copying two preparation laws independently (p -> p x p, q -> q x q) needs overlap 0 or p=q | [Lean] Info.no_law_cloning | purely classical fact; broadcasting is not forbidden |
| R9 | Row S,P,A,E of #2142: S and P both hold (x,y) at tick 2, P is an exact clone at tick 3, everything returns at tick 6 | [finite], all 4 inputs, raw 3-D | quiet, exactly known surroundings |

## 3. Statements and proofs
**Set-up.** Starts: a finite set of possible starts of the task (source, apparatus, noise, faults, with any correlation), law p. The step is injective on these starts into parts O_1..O_k, R at one tick (parts = states that can occur there). The world need not be finite. Readiness: rho = sum of log|part| over all parts, R included, minus H(start). Everything uniform and independent, sizes N (source), M (apparatus ignorance), all parts N D M: rho = log D.

**R1.** For any function U of the start: sum over all parts of I(U; O_i) <= H(U) + sum H(O_i) - H(start) <= H(U) + rho.
Proof. The step loses nothing, so H(start) = H(O_1..O_k,R) = H(U) + H(O_1..O_k,R | U) <= H(U) + sum H(O_i | U), and H(O_i | U) = H(O_i) - I(U;O_i). Lean proves it from log x <= x-1.
- Two parts that both determine U: rho >= H(U), whatever U is (Info.second_copy).
- Holders of different functions f_1..f_k: rho >= sum H(f_i) - H(f_1,..,f_k); for two, rho >= I(f_1;f_2) [proof: U=(f_1,..,f_k)]. Independent functions cost nothing: one holder may take the older bit and another the newer bit with no ready state. Equal functions cost a full copy. For overlapping ones the price is their common information.
- Reading f with the source state still determined in another part: rho >= H(f). This is the price of a copy of f.
- Holders of a uniform source with average errors e_i: rho >= (k-1) log N - sum [h(e_i) + e_i log(N-1)] (Fano) [proof].

**R2.** K = number of starts for which all k holders answer right, each answer fits at most M starts. For each answer v: K_v <= M and K_v <= |R| prod_i x_iv, where x_iv = number of states of O_i decoded as v. So K_v^k <= M^(k-1) |R| prod_i x_iv; sum with Hoelder. For N D M states: P(all right) <= (D/N^(k-1))^(1/k). For D=1 and two holders: at most 1/sqrt(N), attained for N=4 (check 3); P1+P2 <= 1 + sqrt(D/N). A coin that decides who gets the source gives each holder 1/2+1/(2N) with no ready state (check 4). Exact copies are attained for every N, k, M (Budget.attained).

**R3.** The proof of `outside_pays` shows that the final outside determines all faults. Put this into R2. Everything still held after n rounds counts in S. In logarithms: (copies held now) + (faults absorbed so far) + (initial ignorance) <= capacity. A copy that is undone gives its ready states back; faults and kept records do not.
Per round, N source states, E faults, supply of d ready states:
| wanted, sustained | supply needed per round |
|---|---|
| repair only | d >= E |
| repair + kept answer f (V equally likely answers), source kept | d >= E V |
| repair + k holders of the complete state | d >= E N^(k-1) |
So for E V <= d < E N an observer can go on reading any one chosen f but cannot go on copying the complete state. This is **shortage**, not a law: it treats all f alike, and nothing forces d < E N.

**R5.** Rule as in COMMON. Source S=(0,0,0), older a, newer b. Known older slots: (-2,0,0), (1,0,0), (3,0,0) are 1; the other four neighbours of (-1,0,0) and of (2,0,0) are 0. Known newer slots: (2,0,0) is 1; (-1,0,0) and all further neighbours of the cells just named are 0 (36 cells, list in Half.lean). No cell has both slots known. **All other slots of the infinite lattice are arbitrary.**
- Tick 1: S has at most one active neighbour, so S = a. (1,0,0) = NOT b. The other neighbours of (-1,0,0) and of (2,0,0) keep their known older values, one of them being 1 in each case.
- Tick 2: (-1,0,0) = a. (2,0,0) = b.
- Pair one, cells (-1,0,0) and (1,0,0): a, NOT b. Pair two, cells (0,0,0) and (2,0,0): a, b. Both at tick 2, in raw slots.
Why COPY-1 does not apply: b and a are carried on by rounding with a fixed bias, which hides an unknown neighbour. Parity never hides one. COPY-1 is correct for its own rule.

**R7.** Proof. Let S be uniform too. The whole world is then uniform, and X(t+1)=F(X(t))-X(t-1) keeps the uniform law (it is a bijection built from shifts of one slot by functions of the other). So disjoint parts are independent at every tick. If both determine f, f is independent of itself, hence constant. Holds for any rule of this form. Reading then means moving: when one part gets f, the rest has nothing of it.

**R8.** The overlap sum sqrt(p q) never falls under a channel, and it is squared by independent copying: c <= c^2.

**Why should ready states run short? (route 5)**
- Rounded rule, q=2, finite device in vacuum: nothing leaves its box of V cells (#2142 Return.lean, confinement). So for ever k log2 N + log2 M <= 2V. The infinite vacuum outside is of no use to it [Lean for confinement and for the bound, joined on paper].
- Additive rule, q=2: one input bit in vacuum has at least 2^m copies at tick 2^m-1 with no prepared cell. Proof: x_t = F_(t+1)(A) with A the sum of six shifts, and F_(2^m) = A^(2^m-1) = product of A^(2^j) mod 2; the 2^m points with only +x and +y shifts occur once each. Counted: 6, 36, 216, 1296 at ticks 1, 3, 7, 15; rounded rule: never more than 1 (check 6). Whether vacuum is a resource thus depends on the rule.
- Reversible local rules do not create readiness: globally it is constant, for a part (relative to the uniform law) it can only fall when the rest is ignored [proof: data processing]. It must be prepared or flow in. How much there is, is a matter of the initial state. **No general reason for a shortage was found**, except equilibrium (R7), which also ends observation.

## 4. Controls and negative results
- R5 fails when the additive rule is used (400 of 400 runs), and a wrong value at 30 of the 47 known slots was noticed. With arbitrary decoders in the six-cell row: rounded 2 and 2 bits, additive 1 and 1 bit (check 7).
- Exhaustive, one known slot per apparatus cell, quiet exterior, all cuts into two parts, arbitrary decoders (native2.cpp): additive rule never gives two different functions of the source to two parts (rows of 3 to 6 cells, 2x2x2 cube to tick 2), as C1 demands. Rounded rule: two different functions from 3 cells on; complete state twice for 6 cells (2 of 1024 laws), 7 and 8 cells; none for 3 to 5 cells (24 ticks) or the cube (2 ticks).
- With m known slots in rows the first complete double copy found needs 4 known slots (row of 6); the budget asks for 2. The native rule costs more than counting there.
- distill.cpp: additive rule, m cells never have less than m bits of ignorance in the tested systems; rounded: 0 bits for one cell (rows of 6 to 9).
- Each hypothesis is needed. Not injective: Budget.needs_injective. Apparatus already knows the source (starts (s,s)): identity step, two copies for nothing; the true M is then 1. Overlapping "parts": the source counted twice. Different ticks: the budget is for one tick; an unknown clock is an extra unknown in the start.
- Comparison with quantum behaviour: a reader with one ready bit gives any chosen one of older bit, newer bit, parity with certainty, repeatably, source unchanged; with no ready bit it takes both bits by moving them. Quantum: 85.36 % for either bit, nothing about the parity; 75 % is the bound for a joint reading with hidden parity. **None of this is reproduced.** Quantum uncopyability survives unlimited ready states; this budget does not.

## 5. Costs
R5: 47 known slots (11 older, 36 newer), four of them 1; no clean cell; 2 ticks; read exactly at tick 2; no return and no reuse shown. R9: 6 known slots + quiet exterior; renewed every 6 ticks, no supply used up. R2: N^(k-1) ready states per simultaneous set of copies, returned if the copies are undone. R3: E per fault, never returned inside.

## 6. Dynamics or preparation?
- Only reversibility: the budget R1-R3. Same for both rules, all questions.
- Dynamics: COPY-1's restriction needs the additive rule **and** half-known preparation. Confinement and the use of vacuum differ between the rules.
- Preparation: shortage of ready states, half-known (H), equilibrium (U). None derived.
- Neither: R8, a fact about probability laws. Disjoint laws (records) can be cloned, overlapping ones cannot, in any rule. This answers the literal question "yes", but classically; with all permutations granted every microscopic state remains broadcastable (the native rule was shown to do it only for single cells, R5 and R9).

## 7. Best next step
Decide whether R5 can be made to last: known cells produced from a half-known world (R6) without a quiet exterior, then the renewing row R9 run on them. Success would remove half-known readiness as a source of uncopyability for the rounded rule altogether. Then ask for q>=3.

Files: Budget.lean, Info.lean (Mathlib), Half.lean (core Lean 4.37.1), check.py (2 s, "all as expected"), native2.cpp (`L 6 0 2 H 40 v`), distill.cpp (`L 7 0 24 1`). No sorry, no native_decide, listed axioms only. COPY-1's kernel result is reused, not re-proved.
