# REPORT Q: what the five returns say about quantum theory
Read: X (with all critics, also of I1 and I2), Main and GR (the passages used). Programs q1-q3, predictions in SHEET.md, 5.2 of 45 processor seconds. "Paper" = my own proof, checked by nobody else.
## Answer
1. **No candidate gives a quantum bit.** Every candidate with finitely many preparable states fails R1 exactly, and every candidate whose steps only relabel configurations fails "full reversible control".
2. **The supply question is decided for R.** A memory can make its next supply cell fully known, but only privately, and only by owning both values of its own cells over a width that grows with time. A memory with one record per cell never can. No two separate readers ever get past the restriction (paper + exact calculation).
3. **But the half-known supply does not last.** From "all current values known", a box of width W holds no known quantity once t >= W/2 + 1 (paper, every q, every d). The ban on sharing survives; the ability to record does not.
4. **A clash inside R.** Fully known surroundings: local signals visible, no protection. Half-known (all c, or all p): protection, but a local detector soon sees pure noise. So this one law and start does not show complementarity and a lasting local signal together. Other commuting starts are open.
5. **The changed laws lose the restriction.** In small exact runs R3, W and L with half-known supply exceed the quantum limit for two partial copies.
6. No candidate shows interference of single records with exactly one click per run. No test can separate "hidden" from "absent" without an added condition such as locality.
## 1. Conditions met
Two starts of R are two different cases and have separate rows. "Can an inside apparatus do it?" is the last column. Nothing here is an observer.
R1 exact questions, R2 unlinked sharp cells, R3 reversible records, R4 strong links, R5 three balanced questions, R6 no undetected differences (Main 3.2).

| | R1 | R2 | R3 | R4 | R5 | R6 | inside apparatus |
|---|---|---|---|---|---|---|---|
| R, half-known | CONTRADICTED (P) | DERIVED for the q(q+1) extreme states only, q prime (paper) | ENGINEERED: gates of I4 by hand; a native tick never acts on two cells alone | DERIVED as algebra (paper) | q=2,3 only: overlap 1/q (paper); reading c+p ENGINEERED | DERIVED, q prime (paper) | none: no compact object on empty background, d>=2 |
| R, fully known | CONTRADICTED (P) | DERIVED, extreme states only | as above | CONTRADICTED (C) | CONTRADICTED (C) | DERIVED (C) | same |
| R3 | CONTRADICTED (P) | OPEN | OPEN | OPEN | OPEN | OPEN | none shown; seeds heat up |
| W | CONTRADICTED (P) | (C) | OPEN: target is restored, but every contact turns the carrier | CONTRADICTED (C) | CONTRADICTED (C) | (C) | standing cell keeps a sign; clean vacuum, d=2 |
| N | CONTRADICTED (P), bounded energy | (C) | OPEN: with m=2 presence is copied and the unit goes on unchanged; one use, ring supplied, no undoing shown | CONTRADICTED (C) | CONTRADICTED (C) | (C) | prebuilt single-use tripwire |
| L | CONTRADICTED (P) | (C) | value MOVED, not copied; copying body not found (words <= 3, 40 bodies) | CONTRADICTED (C) | CONTRADICTED (C) | (C) | one-place delay line, d=1, forms in blank surroundings |
| M | CONTRADICTED (P) | (C) | ENGINEERED: source cell set to 1 from outside; one mover | CONTRADICTED (C) | CONTRADICTED (C) | (C) | recorder in prepared surroundings |
| K | CONTRADICTED (P), bounded energy | (C) | OPEN: record 0.105 bit | CONTRADICTED (C) | CONTRADICTED (C) | (C) | pairs last 3 to 6 impacts |
| A | OPEN (continuous) | OPEN | OPEN | OPEN | OPEN | OPEN | not tested |

- **(P)** (paper) Finitely many preparable states and their mixtures form a polytope. A state inside an edge is "sharp", but a reading that is 1 there is 1 on the whole edge. So R1 fails, or the set is a segment, which R1 forbids. A device of bounded size and energy has finitely many states in every row but A.
- **(C)** (paper) For the records actually shown (yes/no marks that can be read again): states are mixtures of definite values. Links are then mixtures of products (R4 fails), a yes/no mark is a segment (R1, R5 fail), R2 holds for definite values and R6 holds. This is about the shown records. Hidden pairs in W, N, L, M, K were not analysed as conjugate pairs.
- **R4 for R, half-known:** two cells with x1-x2 and p1+p2 known. A product mixture that fixes x1-x2 in every run must know x1 and x2, and then p1+p2 is random.

**Five completion conditions** (Main 3.4, GR 3.3). All presuppose complex matrices, which is ASSUMED in every row.

| | (i) probabilities | (ii) trivial ancilla | (iii) inert spectators | (iv) full reversible control | (v) iterated composition |
|---|---|---|---|---|---|
| R (both starts) | DERIVED, empty | DERIVED, empty | only outside the light cone; couplings cannot be switched off | **CONTRADICTED** | DERIVED, empty |
| R3 | same | same | same | **CONTRADICTED** | same |
| W | same | same | separated objects in vacuum: DERIVED (finite range) | **CONTRADICTED** | same |
| N | same | same | as W; in gas no | **CONTRADICTED** | same |
| L | same | same | as W, one side at a time | **CONTRADICTED** | same |
| M | same | same | as W, one mover | **CONTRADICTED** | same |
| K | same | same | as W, beyond range R | **CONTRADICTED** | same |
| A | OPEN | OPEN | outside the light cone | **CONTRADICTED** for relabelling steps | OPEN |

"Empty": it holds for relabellings of configurations, so an ordinary classical bit has it too. (iv) fails because every native step permutes configurations. For R with odd q in I4's coding the steps are linear phase-space maps; for a fixed system these are finitely many, so not all unitaries.
**The missing sentence between "recorder" and "quantum bit":**
> *There is a yes/no system for which every boundary state is the only certain answer to its own question, at least three of these questions are mutually balanced, and an apparatus made by the law can write the answer to any one of them into a second system, undo the writing, and so leave links that no mixture of separately prepared states imitates.*

This is R1, R3, R4, R5 for one device. No return supplies its first clause. For finite devices only an approximate form can be true, and Main calls the quantitative version open. R2 and R6 are needed as well.
## 2. Supply, squares, limits
**Setting for R.** K = all linear quantities known to everyone; unknown rest uniform. Half-known: all of K commutes. G_R = what region R holds (both slots).
- **Lemma M (paper, all q).** Memory R and cell C disjoint, K commuting. If R knows u, u' of C through its records r, r' (u-r, u'-r' in K), then w(u,u') = -w(r,r'). *Proof.* 0 = w(u-r,u'-r') = w(u,u') + w(r,r'), since disjoint regions commute. QED So records that commute with each other never reveal the full pair.
- **Lemma T (paper).** Two disjoint memories: whatever one knows of C commutes with whatever the other knows of C. *Proof:* same line, with w(r,r')=0 because the memories are disjoint. QED
- **New target.** The law keeps K commuting. So I4's Theorem 1 applies again to every new target that is uniform and independent of the rest, with the memory counted inside its reader.
- **Theorem S (paper, all q >= 2, d >= 1, infinite lattice).** Start: all c known, all p uniform. If W <= 2t-2, a box of width W holds no known quantity; its content is exactly uniform. *Proof.* x_t = U_t c - U_{t-1} p (U_0=1, U_1=A, U_{t+1}=A U_t-U_{t-1}). A known a.x_t + b.x_{t-1} needs a U_{t-1} + b U_{t-2} = 0. From U_{t-1}^2 - U_t U_{t-2} = 1: a = m U_{t-2}. Its outermost coefficient along an axis is 1,
  so it cancels: b = -m U_{t-1}. If m is not 0, b has width at least 2t-1. QED All p known: the same with W <= 2t.
- **Consequence.** Memory plus next supply inside a box of width W: exactly independent after W/2+1 ticks. A memory of fixed size then knows neither value.

| Exact calculation for R | Result |
|---|---|
| known quantities, width 5, d=1, t=0..4 (q=2,3,5) | 5, 5, 3, 1, 0; d=2 agrees with Theorem S |
| ring 25, both slots: smallest memory knowing the full pair of a cell, t=2..7 | all cells within distance t on both sides; one side alone never |
| one record per cell, 420 random memories for each q=2,3 | full pair never; one value sometimes |
| new target, disjoint readers, t=1..4 | excess 0 always; control with one fully known cell: up to 2 |
| random choice of c, p or c+p known in each cell | d=2: gone by t=3 (W<=3). **d=1: not gone by t=7** |

**Verdict on question 2.** The shared restriction can't be lost from inside R. It is lost *privately* by a reader who owns both slots; I4's "hides exactly as much" is therefore about records two readers can have. This answers the critic's test: the half-known start stays an *input*.
**Can apparatus renew the supply?** R neither makes nor removes known pairs in total, and a local box runs empty. Escapes: beams, special commuting starts, returns on a finite ring (SM 4.1.2), a stream from outside. The order must come from the start (I5's budget).
**Changed laws, half-known start, exact enumeration.** Two disjoint regions A, B hold data about one target: I(c;A)+I(p;B) in units of log q. Quantum limit 1 (known theorem, from memory).

| Law (own finite version) | largest value found | share of runs in which one-record memory makes another cell fully known |
|---|---|---|
| R, ring 6 (q=3,4) and 3x3 (q=3) | 1.0000 | 0 |
| R3, ring 6 / 3x3, q=3 | 1.210 / 1.043 | up to 0.132 / 0.074 |
| L, ring 6, q=4 | 1.201 | 0.023 |
| W, 3x3, q=3, values -1,0,1 | 1.163 | 0.080 |

These are maxima over few supplies and, on 3x3, 12 random divisions. The memories may be nearly the whole small world. They show that protection fails, not how much at large scale. Conjugate pairs are not defined for M; N and K were not tested.

| Question | Present state | Candidate that says anything | Smallest remaining statement or test |
|---|---|---|---|
| Why two values? | OPEN. R treats q=2 and q=3 alike. For odd q its linear tables equal quantum ones; for q=2 they don't | R only; L uses 4 values, M 2, by choice | a reason why every elementary record is yes/no; or one native contact that q=3 systems fail |
| Other composition laws | R: joint one-cell readings fix the state (DERIVED, q prime). At q=2 linked pairs have the wrong sign: third question +1, quantum -1 (exact) | R only | a native contact that fixes the sign as -1. Linear R can't: the third answer is the sum of the other two |
| Stability of the restriction | R: sharing ban stable (DERIVED), local supply dies (DERIVED). R3, W, L: CONTRADICTED as an exact law on small worlds | R, R3, W, L | does the excess above 1 fall with scale for readings averaged over many cells? |
| Born square | OPEN. R gives only chances 0, 1/q, ..., 1. W and N keep a sum of squares exactly, but nobody derived a click rate from it | N, W: a hint only | "exactly one detector fires, with chance proportional to the arriving energy", shown for one native detector |
| Bell limit 2 sqrt 2 | Above 2 is CONTRADICTED for every candidate with finite range, free settings and an answer in every run outside the cone (Main 3.3) | all keep 2, none reaches more | a law with remote dependence and no signalling, plus a reason to stop at 2 sqrt 2 |
## 3. Interference and scale
- **R.** Values cancel in a single run, without averaging: at q=2 the two routes to cell (1,1) add to 2v = 0. With fully known surroundings a one-cell detector sees v at (1,0) and (2,0) and nothing at (1,1) (d=2, exact). With all c known the same detector sees nothing anywhere, t=1..4. It is also a wave: many cells carry the value at once, so "one click only" fails.
- **N.** A lone unit does not divide, so nothing of it travels the other route. A lone value 2 (d=2) does divide, into four units of energy 1. Each piece could trigger its own detector (paper, vacuum). What divides doesn't click once; what clicks once doesn't divide.
- **W, L, M, K.** Moving compact things take one route; no interference shown. W has exact diagonal fronts and otherwise diffuses. **R3, A:** waves of a mean value only.
- **Verdict:** OPEN for all; CONTRADICTED for N's lone units in vacuum. Main 4.1 has a local *model* with one click and interference (a wave plus a token), but there the square is put in.

**What must be counted.** Preparation and its order; known reference values and who holds them; the clock; who sets and reads the pointer's second slot; every run without a click or with two; discarded debris;
selection on success (state the share kept); restoring the device; whether a record was copied or only moved; whether the detector was chosen after seeing the result.
**Experiment: "hidden but present" against "absent".**
- *In general there is none.* Main's theorem gives every finite table of settings and results a reversible deterministic model. So an extra condition is always needed.
- *Inside linear R there is none either* for shared records: for odd q the tables equal quantum ones (I4). Copying the record out uses another pointer and pays the same price.
- *One feasible test for local presence:* one quantum on two arms, weak phase references, settings chosen freely (Main 4.1). Any local "present" value obeys S(a,b) <= S(a,0) + S(0,b) + D(0,0). Quantum theory gives 0.309 against 0.201 at reference strength 0.26 (ideal detectors; gap 0.109). Keep every run, also the silent ones. A violation excludes *local* presence with free settings, not presence as such.
- *One test for non-linear presence:* the two-copy test above. A value above 1 would show both quantities present. A value up to 1 shows nothing, since R also obeys it.
## 4. Earlier verification debts (OPEN-ITEMS.csv; judged by title and group entry only)
| Items | Effect of the returns |
|---|---|
| #2005, #2002 stability and reference preparation | **More urgent.** Theorem S answers a first case: the ban is stable, the local supply isn't |
| #2079, #2086, #2087 blank recorder, combined programme | **More urgent.** Blank surroundings help recorders but are the fully known case without protection |
| #2001 non-linear evolution | **More urgent.** R3, W, L break the exact restriction |
| #1994 origin of complementarity | **Sharper:** for R it reduces to "why does the start commute?" |
| #1216, #945, #1307 finite precision | **More urgent.** R1 can hold only approximately in any finite device |
| #2037, #868 contacts | **More urgent and still blocking.** No native isolated contact in R |
| #2036 sign of a joint question | **Decided for linear R at q=2:** the non-quantum sign |
| #2035 rounded rules and contextual answers | **Reword first:** rounding also loses the restriction; ask what survives averaging |
| #1995, #1998 histories, path and fringe | Bear directly. Add the "one click" condition and the noise result for half-known supply |
| #1059, #1060, #1734 Born, Bell | Bear on the goal, unchanged. No candidate helps; more local laws of this kind can't help #1060 |
| #1069 hidden sector tests | Needs the added condition of section 3 as its decision rule |
| #869, #870, #871, #2040 four copies, composition proofs | **Wait.** Still valid mathematics, but no candidate reaches the assumptions |
| #1509, #1524, #1547 operations beyond relabelling | Permutation laws can't supply them natively. Relevant only with a new source of operations |
## What would reverse this
- A commuting start for R in d >= 2 that keeps local supply ready for ever and lets a compact device use it. That removes the clash in point 4. The d=1 result shows that such starts aren't absurd.
- An error in Theorem S or Lemma M. Both are short and suited to Lean.
- R3, W or L at large scale with an excess that falls to zero. Then the restriction could be an approximate, emergent law.
- A native detector that fires exactly once for something that divided on the way.
**Limits.** Conditions on R3 were not calculated, only its information. No new device was built. Quantum limit for two copies, finiteness of the linear group and all literature are from memory. All predictions in SHEET.md held, except that I had guessed at most 1.1 for R3 (1.21 found).
**Next test:** search d=2 for commuting starts of R whose known quantities stay inside a box of fixed width; a finite linear problem for each period.
