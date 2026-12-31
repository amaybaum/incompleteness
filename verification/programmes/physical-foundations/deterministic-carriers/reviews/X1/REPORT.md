# X1: attack on line B5 (settings made inside a closed deterministic world)
Independent opponent, one AI investigator. Nothing adopted. Tags [Lean] [proof] [finite] [numerical] [memory]. S = CHSH value of the counted runs. Own programs; the Lean files here build on B5's file and repair it.

## 1. Verdict
**The core stands. The headline sentence of B5 does not.** T1, T2, T3, T4, T5 are correct as formal statements; all Lean files compile without `sorry`, standard axioms only.
1. **"Settings each use one fresh source outside the other wing's past" is not enough for S ≤ 2.** Let a setting be a fair own cell in half of the runs and a shared bit in the other half. It uses a fresh source. S = 7/2 [finite, exact]. B5's own table (S = 4 − 8e²) shows the same. Needed is: *given all cells outside the source, the chances of the setting are always the same*. The Lean theorem says this; the summary, §1 item 1 and §9 do not.
2. **Dropped runs are a hole in the words.** Fair and fresh settings, but a wing aborts unless its setting equals the shared bit: S = 4 on the quarter kept [finite]. B5's "runs without a laboratory are a further value of the setting" is harmless for T1 and T3. In T2 it demands that a laboratory exists with the same chance whatever the shared past is. A laboratory that arises inside the world will in general not do that.
3. **"Any prepared laboratory is included" is not true of the Lean form of T2 and T4.** The condition is asked for *every* start, also for impossible ones (laboratory cells with wrong values). Repaired here: almost every start is enough [Lean].
4. **T6 is a correct proof, but empty for real laboratories as stated.** It divides by the chance p of the setting pairs, and p contains the chance that equilibrium forms the laboratory. See §2.

## 2. Verdict per statement
| Statement | Verdict | Reason |
|---|---|---|
| T1 disjoint pasts | stands | Pasts of the two answers may overlap without limit; so may setting and answer of one wing. If a setting pair never occurs its average is set to 0; then the bound says nothing of interest. |
| T2 fresh source | stands in Lean; words must change | §1 items 1 to 3. Repaired and widened: §3. |
| T3 any age | stands | Record regions are fixed places and ticks. In a uniform world the laboratory may arise by itself ("none" is a setting value), because T1 is exact. |
| uniform start kept | stands for finite worlds, can be widened | On an infinite lattice every reversible law, the same everywhere, keeps the uniform start (even every law that is onto) [memory: Hedlund; Maruoka and Kimura]. |
| T4 budget | stands; K and "share" need words | Memory is right: run k may use everything of earlier runs, its setting too. Only its two sources must be unread by earlier runs. Side-by-side runs are covered by any order in which this holds. |
| T5 screen | stands | "Independent given λ" must include the settings: P(q,r given x,y,λ) = P(q given x,λ)·P(r given y,λ). Close to known bounds (Hall). |
| T6 equilibrium | proof stands; use is limited | See below. |
| §4 constraints | stands, not fully rechecked | Conserved sum: stronger than stated, see below. Flux part read only. |

**Numbers of T4, recomputed.** Bits per run at 2√2: 0.046274. One bit: 21.6 runs. 10⁸⁰ two-valued cells, half filled: 133.2 bits, 2,879 runs. Lean instance: 0.5514 ≤ 0.56. All correct.
- *Possible loophole, closed.* T4 counts wins. An observer averages within each setting pair, and a tailored start could also skew how often each pair occurs. The least cost over all such skews is still 0.0463 [numerical, convex search with 60 starts per value].
- *"Share of worlds"* = chance under the law of the start (true share only for a uniform finite start). At 2,879 runs the bound is just 1. Every further 21.6 runs halve it.
- *Improbable value of the sum.* With the uniform reference the cost grows with the volume (110 bits already for 20 of 200 cells). But B5's theorem allows any independent reference. With cells of matching density, **every** value of the sum costs at most the bits of half filling, so 133 bits for 10⁸⁰ cells [finite for 200 cells, exact; general size by Stirling]. The sources must then be fair *in that reference start*. This improves B5.
- *Not covered:* a conserved energy with terms that couple neighbours, away from its most common value. The matching reference is then an equilibrium law, not an independent start. No budget theorem exists for this.
- *A laboratory that must first arise* costs its own improbability in K (for a uniform start of the order of its number of cells in bits). Use the usable-run form in §3 instead.

**T6 step by step.** Independence given the screen: right (it must be so thick that no energy term crosses it, and the setting pasts must not touch it). Influence at most κ^⌈D/R⌉ per cell: right (Dobrushin comparison, iterated bound). Sum over k cells: right. Σ|P(λ|x,y) − P(λ)| ≤ kκ^⌈D/R⌉/p: right. Factor 4: right. 2.97: right; with the exact influence for three values the condition holds already above 2.56 [numerical]. Exact 2 × 5 strips agree [finite].
- *Weakness.* The bound helps only if D/R > ln(4k/p)/ln(1/κ). If p contains the chance e^(−n) of a laboratory of n cells, D must be about n cells, not the laboratory's size n^(1/3). *Repair* [proof]: hold the laboratory cells fixed. Fixing cells does not raise κ. Then p is only the chance of the settings in that laboratory, and the bound is useful, separately for each laboratory state.
- *Between 1.8 and 2.97* decay is probably known, not only expected: sharp transition for this family of energies [memory: Duminil-Copin, Raoufi, Tassion].
- *Long-range order.* The claim is true for frequencies inside one world only. Over many worlds S can exceed 2 (18/5 in a two-phase example) while each world stays at 2 [finite]. This must be said, because T1 to T3 and T5 are about averages over starts.

## 3. Repairs proved here
- **T2 repaired** [Lean `fresh_bell_robust`, any law, any number of cells]. S ≤ 2 + 16ε if, for almost every start, the chance of setting x given all cells outside wing A's source is c(x)·h within a relative error ε, and likewise for B. Here h is the chance of a usable run on that side. It may depend on the shared past in any way, but not on which setting comes out. So laboratories that exist only in some histories, and runs aborted *before* or *without regard to* the setting, are allowed.
- **T4 for almost every start** [Lean `AE.Runs.budget`].
- **T4 for usable runs** [proof]: divide the counting weight by (1+3X)/4 at each usable run only. The chance of at least N usable runs with win share ≥ w > 3/4 is ≤ K·2^(−N·D(w)).
- **Not empty** [Lean `sum3_bell`]. Infinite line, two values, next value = sum mod 2 of a cell and its neighbours; settings at cells 0 and 3, answers at 1 and 2, two ticks. All pasts overlap (`sum3_overlap` for the settings). Two fair rim cells suffice for S ≤ 2; every other cell may have any law.
- **Search for counterexamples** [finite]: about 1,500 random tiny worlds, laws the same everywhere, biased starts, answers = the best of all functions of what a wing may read (alternating search). T1, T2 and repaired T2: never above 2. "Uses a fresh source" only: average best value 3.6, up to 4.

## 4. Corrected wording, ready to paste
> **Theorem (closed world).** Let a law with finite reading sets act on cells with finitely many values, and let the state at some tick have statistically independent cells. Two wings record settings a, b and answers q, r at fixed places and ticks. Suppose a has a source U of cells that b and r do not read, and b has a source W that a and q do not read, in the sense of the law's causal past from that tick. Suppose that, given all cells outside U, the chance of each setting value is a fixed number times a factor that does not depend on the value; likewise for b and W. Then the averages over the runs with recorded settings obey S ≤ 2. If the fixed numbers hold only up to a relative error ε ≤ 1, then S ≤ 2 + 16ε. That a setting merely *uses* such a source is not sufficient.
>
> **Budget.** If the start law is at most K times such an independent law, settings are fair given all cells outside their sources, and earlier runs have not read these sources, then the chance of a win share of at least w > 3/4 in n runs is at most K·2^(−n·D(w)), with D the information distance from 3/4. At the quantum value D = 0.0463 bits. A parity law costs 1 bit; a fixed sum over 10⁸⁰ two-valued cells at most 133 bits, about 2,900 runs.

## 5. Missing hypotheses and starts not covered
Missing in B5's words: constant chances given the other cells; counting not depending on the setting; fixed places and ticks for the records; wing pasts by fixed reading sets (a law with state-dependent long links is outside, unless its links are counted as reading); averages over starts versus one world; fairness in the *reference* start.

| Start | Status |
|---|---|
| One simple, definite start; all disorder made by the law | formally "independent", but empty: only one history. Nothing is proved about frequencies. |
| Smooth low-entropy start with correlations over long distances, as in cosmology | not T1 to T4 (K grows with volume). T5 applies, but the decay must be shown case by case. |
| Correlations falling as a power; critical points | T5 only; the excess falls slowly. |
| Ground states; condition on every cell; local constraints everywhere | not T4; only examples in B5 §4. |
| Steady states of driven or irreversible laws | not independent at late ticks. From an old independent start the rim cells may be forgotten, so T2's condition can fail. |
| Independent but not uniform start, old world | T3 only from the start tick; then T2, and freshness must be shown for the device. |
| Common past that overwrites every source | S = 4 possible (B5's construction). |

**Main remaining gap:** nobody has shown for a law with mixing dynamics and a realistic device that the relative error ε is small. B5's own figures (mean correlation up to 0.69 for a rim of fixed size) show that it need not be.

## 6. What is new [memory]
- T1, T2: Bell's own argument for independent setting generators (1976/77, 1990), written for causal graphs by Wood and Spekkens, Fritz, and Henson, Lal and Pusey. Brans (1988) objected that generators have a common past. T2 answers him only under its condition. New: the full proof for a cellular law, infinite worlds and any age, with a kernel check.
- T4: memory by Barrett et al. (2002) and Gill (2003); 0.0463 bits per run is the known statistical strength of the CHSH test (van Dam, Gill, Grünwald) and the known retrocausal cost (Hall, Branciard). New is the *reading*: a global constraint is a finite budget of runs.
- T5: close to Hall (2010, 2011) and Barrett and Gisin (2011). T6: standard tools (Dobrushin); this use is not known to me.

## 7. What it changes for OI's text (statement for the owner; no edit made)
Main §3.3 says measurement independence is "retained as a posit about the initial condition, not derived". **This stays true.** T1 and T2 do not derive it from OI. They show what may stand in its place.
- *May be said:* "If the cells are statistically independent at some tick before the choice, and each setting has fixed chances given all cells outside a source of its own, then the settings are independent of all remaining cells. Condition (iv) then holds with Ω a function of those cells, and need not be posited separately."
- This is a two-line argument [proof]. It holds **also for the adopted option (a)**, as long as the long links do not read the sources except through the setting. So it can support (iv) in that branch without excluding S > 2 there.
- *May not be said:* that measurement independence is a theorem of OI; that superdeterministic accounts are refuted; that every closed world obeys S ≤ 2. Main states that no result derives the preparation. An independent start is therefore still an input, and freshness a condition on devices.
- *Unchanged:* option (a), H-Bell and its open obligations, the bound 0.0309 bits, option (b) "recorded, not adopted". T1 to T4 strengthen the case against (b): with an independent start it needs settings steered by the shared past.

## 8. Recommendation
Bank T1 to T5 as a scoped exclusion with the wording of §4. Keep T6 as a paper proof with the repair of §2. Do not use B5's §9 sentence. No further depth needed, unless someone can bound ε for one mixing law.

**Files:** `check.py` (needs `brute.py`, numpy; about 7 s; `check.log`), `expo.py` (needs scipy), `Repair.lean` and `BudgetAE.lean` (both need `ClosedWorld.lean` of `lines/B5`, compiled first).
