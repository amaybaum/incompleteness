# Opponent report on H1, H2, H3

Tags as in the brief. My programs: `check.py` (4 s). My Lean file: `Opp.lean` (Mathlib, standard axioms, no sorry).
All five Lean files of H1–H3 compile and use only the permitted axioms. No Lean statement is false. Several say less than the prose.

## 1. Main findings
1. **H1's loss and transient behind a strict horizon cannot happen in a reversible world of constant patch capacity** [Lean, `Opp.no_transient`, `no_loss`].
   Let see(φx) = G(see x), C finite, φ onto. Then G maps the occurring contents onto themselves, so it permutes them. Nothing merges. The return is exact from the first tick.
   This is H1's own result 1 with K = C. It contradicts H1's five-line answer 2 and the sentence "φ may be a bijection". Under a bijection result 3 is true but empty.
   Loss needs one of three things: a map that is not onto (only special states allowed outside, such as blank ones), a shrinking number of cells, or undetermined new cells.
2. **H2's 3'' is false as stated.** Theorem 1 allows answers to depend on past settings. Take two hidden bits w, a_0 and the sign y_t = w + a_0 + a_1 + … + a_{t−2}, with settings a_t fair and independent. Put q = y, r = y + ab.
   Then S = 4 for ever, and no single stored round (settings and answers) predicts any later one [proof: the unknown a_{s−1} always enters; finite, 7 rounds].
   So the experimenter's own settings refill the hidden sector. 3'' holds only if the answers depend on Ω and the present settings alone.
3. **H3's noise version (I) is false as stated.** N fair bits, each hit by a fresh fair bit per tick, need no surface at all. The content stays N bits. The map (content, noise) → content is not one-to-one, though the proof says so.
4. **H3's "gem" is too strong.** One wrong cell between the records of the quiet store usually spoils a growing volume: about 5, 16, 55, 150 records after 8, 16, 24, 32 ticks (mean of 10 runs, q = 20) [finite, numerical]. Entropy enters through the surface. Damage is not bounded by entropy.
5. **"S = 4 for ever" in H2 needs fresh settings for ever.** In a closed patch of C bits, fair independent settings end after C/2 rounds. That is itself an infinite supply, so it cannot be read as "a finite horizon allows violations for ever".

## 2. H1, result by result
| # | Verdict | Reason |
|---|---|---|
| 1 | right, elementary | Finite set, onto means permutation. The converse is a relabelling of n successive contents. |
| 2 | right | Short consequence of `rounded_no_wall`. Needs a non-empty region and *all* states. |
| 3 | right, but empty for a bijection | See finding 1. Without that, it is "a self-map of a finite set is eventually periodic" (known). |
| 4 | right | "Independent of the past" is the whole content. The report says real surroundings do not give it. |
| 5 | right, the best new statement here | I re-derived it. Double stochasticity makes the complement of a closed set closed. A power of Γ covers the periodic case. |
| 6 | right, known (Poincaré, Kac) | – |
| 7 | right, and **stronger than claimed** | See below. |
| 8 | right | – |
| 9 | right but narrower | See below. |
| 10, 11 | right, near trivial | A sum scaled by k. `all_speeds` says "for each place some speed", not one infinite speed. |
| 12 | right | 1.654 for volume and area, 6/π for links, all re-derived. |
| 13 | right within the model | With finding 1 such a patch also lets nothing out. GR §2.2 already says the constraint correlations do not establish (C1). |

*Terrace.* I replayed it in the full 3-D rule for q = 2, 3, 8, 20. The background has a kink that already moves at speed one, so the edit seems only to shift a passing carrier.
That objection fails. A flat edge at rest works too: change one cell next to it, and at tick T the cell at distance T differs by one [finite, T ≤ 7; proof for all T: at the front only one neighbour differs, the neighbour sum there goes from 6v+1 to 6v+2, and R turns that into a step of one].
So an observer need not know the preparation. It sees a resting value change.
*What remains true against it.* The edge must exist along the whole path. One wrong cell near the path is mostly harmless (0.8 to 0.9 of the readings survive). With 1% wrong cells about 0.1 of the readings at distance 7 survive, with 5% none [numerical]. Raised terraces (v, v+1) avoid the wrap.
*"No event horizon."* On a static lattice this is trivial and needs no terrace. Any signal of any fixed positive speed arrives in the end. The terrace shows the front speed, not the absence of a horizon.
*Noise vacuum.* The bound 0.690 and the front law 3^−t are right; I re-derived both. The older slice must be independent of the newer one. The exact statement needs 3^N ≤ q, so it covers at most log₃ q ticks: one tick at q = 8. "Exponentially invisible" is thus a statement about huge q or an assumed fair remainder.
*Bell remark.* Right under Main's hypotheses, but the horizon does no work for prompt outcomes. If each wing is read a time τ after its setting, every pair further apart than kτ has |S| ≤ 2, for *every* finite k and also without expansion. k < 2 matters only if readout may be delayed without limit.
Hidden assumption: the outcome is fixed at the wing and the report is not changed on its way. For an observer half-way between the wings, an influence with k ≥ 1 from the other setting arrives no later than the report does.
*k-times larger horizon.* It holds if "one cell per tick" means fixed physical length. If the links are fixed in the comoving graph, a = 1 and there is no horizon. OI's rule is of the second kind. H1 says expansion is supplied, but not that this choice decides everything.

## 3. H2, result by result
| # | Verdict | Reason |
|---|---|---|
| 1 | **right**, strong | Independent derivation agrees. Directed search over two-round models with history and hidden-dependent settings found slack ≥ 0, with equality at PR rounds. `fixed` and `free` are honest. |
| 1' | right for averages | The higher value h((S−2−sig)/4) is only a lower bound. Without signalling, a single round attains it only at S = 4 (and trivially at 2): attaining it needs two hidden values with unequal weights, and these cannot hide a dependence on the far setting, so S ≤ 2. |
| 2 | right with 8 | The proof is complete. 16/3 rests on a floating-point programme that I did not redo. |
| 3 | right but narrower | See below. |
| 3' | right | Known type (k-wise independent bits). |
| 3'' | **wrong as worded** | Finding 2. |
| 4 | right | Re-derived. "Exactly periodic" allows infinitely many periods, so it does not give one common return. It assumes strict stationarity. |
| 4' | right | My ranks also confirm convex regions in 2 and 3 dimensions. A square with a hole fails, as it should. |
| 5 | right, known (counting form of Landauer/Bennett) | – |
| 6 | right, trivial | A part that determines Y has capacity at least H(Y). Two disjoint parts need 2H(Y). Neither closure nor reversibility is used. |
| 7 | right as arithmetic | I get 4.8×10^122 bits and 1.2×10^123 rounds. |

*Leak.* It is measured against the best predictor, by mutual information. The memory may use settings, answers and unlimited workspace inside a period. That is good. Three limits are missing from the summary:
(a) The average hides the worst case. With one stored bit an observer has a *perfect* signal in one scheduled round per period.
(b) M must include every record that anyone can later bring together, not one observer's notebook.
(c) The settings are independent for ever. See finding 5.
*Signalling term.* If settings are correlated with Ω, "sig" is a shift of conditional means, not a proof of influence.

## 4. H3, result by result
| # | Verdict | Reason |
|---|---|---|
| A | right, elementary | – |
| B | right, strong | The marching proof is correct. The side cells must be prescribed as well. For the linear rule on infinite Z³ that is possible from outside, by H2's 4'. |
| C | right | `no_area_bound` in Lean is only c·6L² < 2L³ for large L. The physical part is B plus prose. That *stored* symbols grow like volume is true by definition of a lattice. |
| D | right for prepared states | – |
| E | right | It says nothing about reading, writing or robustness. |
| F, G | right, counting | `renewable_iff` quantifies over *all* finite machines with any update. The "if" side is an abstract delay line, not a region of Z³. For a given region the stock is also at most 2\|V\|. |
| H | right, trivial | The coefficient *is* T. So "same coefficient iff same T" restates the definition. |
| I | **wrong as worded** | Finding 3. |
| J | right | Re-derived. |
| K | right | – |
| L | right within its premises | It needs a sharp planar cut of a regular cubic lattice and an emergent metric that agrees with the lattice metric. A coarse-grained or irregular cut is not covered. |

*Overlooked access notion.* Energy. With energy at most proportional to radius, ordinary wave modes carry about R^{3/2} of entropy, which is below area [standard estimate, from memory]. But "energy ∝ radius" comes from gravitational collapse, so it is circular here. The rounded rule has no local energy either. Among notions without energy I found no size-independent one that gives area. The no-go stands for them.
*True horizon.* H3 sets |I| = 1 and still lets the region send things out. In a reversible world of constant capacity |I| = 1 forces |O| = 1 (finding 1).

**The two manuscript edits.**
*Structure §7.7.1, §7.7.4 ("holographic bound open").* Partly fair. For cell contents the bound fails, by definition of the lattice. For what an observer can use in an emergent gravitating state it is still open, and that is what the text means. Add a sentence; do not replace "open" by "no".
*Table in §7.7.4.* The criticism is right in substance, unfair in quotation. The cell already says that A/4 is conditional on H-slope and on GR §8.5(b), and §8.5(b) includes H-count. Only "Structural consequence of partial-trace observation" is too strong: the trace gives the surface, H-count gives an entropy per area.

## 5. Contradictions between the reports
1. **New cells.** H1: they must be fixed by the patch. H2: "not settled". H3: absent. A ball of radius c/H at fixed cell size needs new cells at rate 3HV = c·A. That is one surface layer per light step, but spread through the volume.
   If they are filled freshly, each volume cell gets noise at a size-independent rate 3H. H3 calls that impossible (true for a fixed lattice only), and its renewal coefficient is then not zero.
2. **Finite supply.** H2 uses 10^122 bits (imported from gravity). H3 uses the cell count, about 10^183 at q = 8. Nothing in the three reports reduces the second to the first.
3. **For ever.** H2's endless Bell test and H1's return of a closed patch exclude each other once the settings are made inside the patch.
4. Agreement: static lattice has no event horizon (H1, H3); closed patch means repetition (H1 result 1, H2 Theorem 4); area belongs to rates, volume to stock (H2, H3).

## 6. (a) Five strong and safe statements
1. H2 Theorem 1: hidden entropy ≥ Σ [information on the settings + (S − 2 − signalling)/2], given all earlier records [Lean].
2. H3 B: in the linear rule a box is completely written and completely read through two faces in one crossing time, with all other cells beside it prescribed [Lean].
3. H1 5: independent inflow of full support drives every finite region of the rounded rule to the counting law [proof].
4. H1 7, 8: prepared terraces carry readable signals at one cell per tick for every q ≥ 2 [Lean].
5. H1 1 with my addition: in a reversible world a finite patch that is not influenced from outside returns exactly and loses nothing [Lean].

## 7. (b) Replacement wording
* **H1 answer 2 and result 3.** "Suppose nothing enters a patch of constant finite capacity. If the world's update is onto, the contents are permuted: exact return, no transient, no loss. Contents can merge only if the update is not onto on the allowed states, for example with blank cells supplied from outside. In a reversible world a patch that loses facts must receive data that it does not determine."
* **H1 3.8.** Add: "The remainders are exactly fair for at most log₃ q ticks at finite q."
* **H1 3.11.** "Every pair of wings read within a time τ and further apart than kτ obeys |S| ≤ 2 under Main §3.3, with or without a horizon. With a horizon and k < 2 some pairs obey it whatever the delay."
* **H1 3.7, last line.** "The largest microscopic speed is reached by readable signals on a prepared edge. Absence of an event horizon on a static lattice is immediate."
* **H2 answer 3.** "With settings that stay fresh, a hidden string of L bits gives S = 4 without limit and leaks at most m/L bit per round on average to all records of m bits together. In m scheduled rounds per period the leak can be complete. In a closed patch of C bits fresh fair settings last at most C/2 rounds."
* **H2 3''.** Add the hypothesis "the answers depend only on Ω and the present settings". Add: "If they may depend on past settings, two hidden bits suffice for S = 4 for ever with exact silence towards any one stored round."
* **H2 Theorem 6.** Drop "closed reversible".
* **H3 I.** "If every step is one-to-one from (content, inflow, noise) to (new content, outflow), then N·h ≤ A(log q − H_in). Noise that is merely absorbed is not covered."
* **H3 gem.** "In a fixed deterministic lattice independent volume noise cannot last. This limits entropy, not damage: one wrong cell can spoil a volume."
* **H3 G, H.** Call them "counting laws for abstract devices behind a channel of capacity A log q per tick".
* **Structure §7.7.1, add:** "For the microscopic contents of a lattice region the count is proportional to volume; whether a bound by area holds for the states of an emergent gravitating description is open."
* **Structure §7.7.4, cell:** "Area entropy under H-count; coefficient 1/4 conditional on H-slope and the further conditions of [GR §8.5(b)]; holographic bound open."

## 8. (c) The hidden assumption all three share
A horizon patch is modelled as a fixed finite set of cells with a sharp surface, while the expansion that makes the horizon is taken from general relativity.
No microscopic rule with expansion exists in OI. What new cells contain, and where that content comes from, then decides everything: return or loss (H1), finite or unlimited supply (H2), surface or volume noise (H3).
Finding 1 sharpens it. Reversibility, constant capacity and loss through a horizon together *force* undetermined content to enter.

## 9. (d) Best next step
Write one bijective rule in which cells are inserted, or prove that none exists with local insertion and a finite alphabet. Decide it by one ledger: per Hubble time, symbols leaving the patch, symbols entering with new cells, and where the entering symbols were before.
If they come from a hidden store outside, the supply is unlimited, loss is real and the return is gone. If they come from inside, the patch is closed and returns exactly. There is no third case at constant capacity.

## 10. Weak points of this report
The store and terrace error tests are small samples. The value 16/3 (H2) was not rechecked. "Damage" counts records that differ from the undisturbed run; some might be recoverable by later computation. Finding 1 assumes that all states allowed at one time are also reached at the next; a cosmology with a special start may choose otherwise, and then the arrow is put in by the start.
