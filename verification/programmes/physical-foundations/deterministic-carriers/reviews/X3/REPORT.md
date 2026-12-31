# X3. Opposition to B7 (runs without records, waves, capacity) and C1 (review of four programs)
*One AI reader. Nothing adopted.* Tags as in the common brief. Files: check.py (2 s), check.log; Pairing.lean, lean.log (Mathlib, no sorry, standard axioms); scan.py, scan.log (40 s, needs scipy).

## 1. Short answer
- **B7:** no computed number is wrong except one (bits to name a preparation). Its Lean says what the text says. Three wordings must change:
  1. Theorem 2 misses a hypothesis. **Carriers that wait for the setting they like** give S = 4 with no unmatched click, right partners, lasting records and free settings.
  2. "The quantum value is written in by hand" is too strong. A detector that fills up with the *projection* |cos| gives the cosine by itself.
  3. Theorem 3 is weaker than the published bound, and "ends near n = 12·a·log₂c" must become 2·a·log₂c.
- **C1:** stands. Four small wording changes.

## 2. B7, claim by claim
| Claim | Verdict | Why |
|---|---|---|
| 12-clock table 1, 1, 1, ½, uniform marginals | stands | own program. Matched share there is 4/5, so the limit is 3 and is *not* reached by this table; it is reached in the usual four settings (own runs K = 8, 16, 24) |
| S ≤ 4/η − 2; 2√2 needs η ≤ 0.828 | stands | Lean read. η is the least chance, over settings and sides, that a click has a partner. That is the published quantity [memory]. 20,000 random models: never broken, sometimes reached |
| Theorem 2 for S [Lean] | stands as a formal statement | hypotheses can be met; joint silence is allowed and harmless |
| Theorem 2 for all Bell inequalities | stands, **now Lean** (`all_bell`: any number of settings and answers) | needs every pair of settings covered |
| Theorem 2 in words; "leaves three ways" | **changed** | section 3 |
| 6 directions and a bit: cosine for 36 pairs, S = 5/2 | stands | own program |
| "Only p = ½ … written in by hand" | **changed** | section 4 |
| "η = ⅔ … exact here for six directions" | **changed** | the six-direction model with exchanged roles has η = **4/5**; ⅔ belongs to directions in space |
| Second kind of detector exposes the model | stands for the version given; not general | if each *pair* carries the roles (one partner arrives full, the other must load), both detectors can be alike. Unmatched clicks remain the evidence |
| S ≤ 2/c; 2^(−n/2); amended share ≥ (S−2)/8; W1, W2, W3 | stand | one line each; W2 by hand for shifts 0 to 3; W3 by reading only |
| W4 | changed | for a law that is not reversible: "repeat *after some time*" |
| Theorem 3 | proof **stands**, value reduced | section 5 |
| "n(n+3)/2 bits are enough to name the preparation" | **fails** | n = 1: 6 preparations, 4 names. Correct: n(n+3)/2 **+ 2** |

## 3. The hole in Theorem 2: waiting carriers [C; cell law run in check.py, Lean `waiting`]
Each detector offers its two settings in turn; the phases are free. The start gives each carrier a wanted setting and an answer. The carrier sits in the detector until its setting is offered, at most one tick, and then writes setting and answer. All 32 cases: both sides always click, once, the partners are right, records last, S = 4 for every pair of phases. Any other table is possible in the same way.
- *What is avoided:* the settings *offered* are independent of the start; the settings *recorded* are not. The carrier selects them. So Bell assumption (2) fails for the recorded settings, and no run is lost.
- *Why B7 missed it:* its formal model labels a whole run by one setting. "Runs correctly paired" doesn't say this.
- *Trace:* partners click up to one tick apart. If the setting is noted at a fixed tick, or only clicks of the same tick count, the evidence is back (half the clicks are then unmatched, S ≤ 2 for all runs). With settings drawn at random and a waiting time of w draws, a share of at most 2·2^(−w) stays unmatched.

**Replacement for Theorem 2:**
> *Theorem 2 [Lean]. The wings are out of reach, the start is independent of the settings, records last, partners are paired correctly, and the setting that belongs to a run on each side is fixed without influence of the carriers. If in no pair of settings a click lacks its partner, the recorded runs have one local model and obey every Bell inequality, for any number of settings and answers.*
> *The last hypothesis is needed: carriers that wait until the setting they want is offered reach S = 4 with no unmatched click. Their trace is in the click times.*

In the list of ways to hide the misses, "three" becomes "four". New row: *Carrier waits for a setting it wants | (2) for the recorded settings, although the offered ones are free | reaches any table; seen by click times or by settings noted at a fixed tick.*

## 4. Does a natural detector rule select quantum tables?
**Overlooked rule** [proof, U for this device]. One side always answers with the side of the hand. The other fills up with |cos| of the angle between hand and axis, with a uniform remainder. Then the recorded correlation is cos(angle) for *every* clock without border ties. Reason: the sum of sign·direction over the clock points along the axis, and Σ|cos| is the same constant. On six directions |cos 60°| = ½, which is B7's p.
- Filling with cos² gives ⅔ at 60°, both sides filling with |cos| gives 3/5; both are stronger than quantum. So the choice sits in *what is loaded* and in *one side only*. The law doesn't choose.
- On six directions the table is quantum and not classical for all ½ ≤ p < 1, stronger for p < ½, classical at p = 1 [finite test, one-line proof]. The cosine is the edge of that range.

**Search** [finite, numerical; uniform clock, recorded runs, tables over all settings; shares among rules that define a table]. Quantum test: Tsirelson's criterion, exact for uniform marginals. Classical test: all facets.

| Rules | K | classical | quantum, not classical | stronger |
|---|---|---|---|---|
| all fixed rules (+, −, silent; opposite hand = opposite answer) | 6 / 8 | 49 % / 20 % | 0 / 0 | 51 % / 80 % |
| the same | 10 / 12 | 23 % / 12 % | 1.2 % / 4.4 % | 76 % / 83 % |
| answer = side, acceptance in steps of ¼ falling with the angle | 6 | 1 of 24 | 5 of 24 | 18 of 24 |
| the same | 10 | 1 of 216 | 22 of 216 | 193 of 216 |
| the same, border always silent | 8 / 12 | 0 | 0 | 16 of 16 / 180 of 180 |

**Discarding mostly gives *more* than quantum.** No simple rule family singles out quantum tables. Laws with several clocks per carrier were not tested.

**Replacement for "Not preferred":**
> *With acceptance p instead of ½, E(60°) = 1/(1+2p): stronger than quantum for p < ½, quantum-compatible and not classical for ½ ≤ p < 1. The value ½ needn't be put in as a number: a detector that loads with |cos| has it. But loading with cos², or loading on both sides, gives more than quantum theory allows. The law doesn't prefer the quantum case, and the unmatched clicks remain.*

Table row "Tuned acceptance": replace "no, p = ½ is chosen" by "only for one loading rule on one side; neighbouring rules give stronger tables". "Fine-tuned" becomes "**Not selected**".

## 5. Theorem 3
**Line by line.** Step 1 is right: ask AB, then B; S fixes the second answer to f(AB)·f(A), T to f(B). Measurement back-action does no harm, because both statements concern the *same* start and the *same* sequence. Step 2 is right (signs checked). Step 3 is right: I re-derived 3·2^m·G(m)·L(n)/L(m); true numbers for n = 2: 15, 14 of 15; n = 3: 135, 126, 93 of 135, all below the bound. Step 4 is right. The error step is right, also if a "chance" means that of a pair of answers. 53, 960 and the constant 0.0858 = (3 − 2√2)/2 are reproduced.
- *One repair, which makes it stronger:* argue with one full start (region and surroundings), not with "one region state". Then region and surroundings may be correlated, as in a locked message. Only the law of the surroundings *alone* must not depend on the preparation. The choice of the test must be independent of both.
- *My constant for two-question sequences* [proof, one reader]: **2/9** instead of 0.0858. Two additions: (a) third sets that are also within distance m of S and T have a restricted part outside S+T (i ≤ m/2); (b) two clash-free sets U₁, U₂ clash with *each other* unless their parts are nearly nested, so only 2^(O(n)) shapes remain, not 2^(m²/4). For n = 20, 60, 100: 76, 751, 2167 bits.
- For n = 2 at most **5** of the 15 sets can share a full start with two questions only [finite, exact], the published value 5·3^(n−2). A greedy search for n = 3 found no more than 6 (published limit 15). So ½ may hold for two questions as well: O.

**Relation to Karanjai, Wallman and Bartlett.** They prove a common hidden state for at most 5·3^(n−2) stabiliser states, so about n²/2 bits (n = 20: 200; n = 100: 4994). B7's result has the same content with a smaller constant. **It isn't stronger and shouldn't be called a new theorem.** What remains: (a) sequences of two questions are enough for order n²; (b) an explicit tolerance, ¼·8⁻ⁿ; (c) the wording for a region of cells with free surroundings, which carries their bound over [proof: fix the surroundings, count region states].

**Is "exact agreement ends near n = 12·a·log₂c" justified?** Not in this form. With the published bound it is n ≈ **2·a·log₂c** for all sequences; for two questions 4.5·a·log₂c. It is an upper limit, needs *all* stabiliser preparations and joint questions on all n carriers, and means exactness, which no experiment tests. "Ends" must not suggest an observable break: an error of 8⁻ⁿ is already allowed.

**Replacement for section 5, theorem and first two points:**
> *Capacity (Karanjai, Wallman, Bartlett). A hidden state that reproduces exactly which answers are possible, for all sequences of Pauli questions, is shared by at most 5·3^(n−2) stabiliser states of n two-level carriers. Carried over to cells: if everything that depends on the preparation and can reach the tests lies in a region of V cells with c values, and the law of the surroundings alone does not depend on the preparation, then V·log₂c ≥ log₂(number of preparations / 5·3^(n−2)) ≈ n²/2. Our addition: sequences of two questions already force at least (2/9 − o(1))·n² bits, and at least 0.0858·n² bits if each chance may err by ¼·8⁻ⁿ. The larger constant for two questions and errors follows in the same way, less one bit.*
> *With a cells per carrier, exact agreement with all these tables is impossible beyond n ≈ 2·a·log₂c. This is no prediction of a visible deviation: errors far below any measurement suffice to avoid it. n(n+3)/2 + 2 bits are enough to name the preparation.*

In section 1, point 4: replace "0.086 n²" by "about n²/2 (published); 2n²/9 already for two questions". In "Files": Theorem 3 is no longer "mine". Section 8: constant average error stays a sensible question, but its starting point is the published bound.

## 6. C1
| Claim | Verdict | Corrected wording |
|---|---|---|
| "for every outside" | stands | `Prep` speaks only of the box; the certificate reads only cells of the box |
| "carries nothing about b" | stands, two tags | Lean gives the pairing of starts; the step to equal chances is [proof]. In the table write: "*[Lean] pairing and correctness; [finite] 1/256*" |
| 1/256, 3/256 | stand | own exact count over all relevant outside cells. The "at least 9/256" is **exactly 9/256** for those nine cells of the face |
| Forgetting, cone, sharp | stand (rebuilt) | "limiting ray included" only for p = 1. Write: "*Yes for every q ≥ 2 and p ≥ 1; on the limiting ray itself for p = 1, just inside it for p > 1*". It is a theorem on the ideal reader in empty surroundings, for pasts with equal E and equal continuation |
| Trade bound | stands | with distance = half the sum of differences, best success − ½ *equals* half the distance. The bound says something only if the mean chance of a wrong reading is below ½ |
| "Unknown surroundings leave a weak trace" | changed | "*leave at most a small trace [numerical upper limit]; a trained rule found 0.506 to 0.533 in some cases*". The values 0.502 lie within two standard errors (0.001 each) of guessing |
| "All four arguments are right" | keep, with scope | "*I found no error*" is what a review can say. I did not recheck the gate tiles, the chain or the transport part; C1's own check.py runs through |

## 7. Objections to my own points
The waiting carriers are put in by hand, like all hidden-start examples; they show that a hypothesis is missing, not that nature could do it. The 2/9 proof has one reader and no Lean. The shares in section 4 count rules, not likelihoods.
