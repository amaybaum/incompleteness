# Q2R structures and clocks for G3-B's B3 (comparative model, #873)

**Status.** Draft plan, for independent review. Paper only, with a gated computation list (§5). No computation, no new premise, no manuscript change. Execution needs an independent non-author plan review and the owner's approval of its freeze (§A.50 item 5). Numerical work stays separately gated.

**Owner decision** (`amaybaum`, 2026-12-05, recorded verbatim at #1783 comment 7443138984), item 2: "Prepare a bounded paper-only Q2R structure and clock investigation, using existing literature and results first. Investigate stable localized structures, energy-dependent internal evolution and physical readability. Q2R remains a comparative model." From the same instruction: "We should not choose a weaker interpretation simply because it allows G3-C to begin." "Keep Q2R as a comparative model, without adopting it as OI's physical rule." Item 2 is what permits this plan to build Q2R structures and clocks, given PLAN §1.3's division of work and `B1-B2-RESULT.md` §4.

**The owner's questions.**
- Q1: "Whether stable, localized periodic structures exist."
- Q2: "Whether their internal periods respond to surrounding configurations carrying different energies."
- Q3: "Whether that response distinguishes energy-sign flip pairs."
- Q4: "Whether the internal period can be physically read."

**Goal link (§A.47).** #873 (High, owner), G3-B item B3 on C-Q2R: B3 has no source of structures or clocks for Q2R (`B1-B2-RESULT.md` §4). This plan decides, for a fixed catalogue, backgrounds and placements, whether Q2R supplies a stable localized clock, whether its rate depends on the energy of its surroundings, whether that dependence separates flip pairs, and what a local observer can record of it. It decides no B3 label, no coupling law and nothing in G3-C.

**Inherited limits, carried into every output.**
- C-Q2R is a comparative model, not OI's selected update (PLAN §2).
- Its candidate E fails E-g, a property of Stage 0's chosen map (STAGE0 §5; `CRITERIA-REV1.md` §3).
- SEL is undischarged: basis {E}, complete for degree ≤ 2 multilinear totals.
- G3-B is read under R1, with the flip-pair obstruction (`B1-B2-RESULT.md` §1.2, §5, AW-B6). Physical realization stopped at source admission (Q2R-ENERGY-TRANSFER `RESULT.md:3`, `:29`).

***

## 0. Inputs

- **Rule.** Q2R on ℤ^d, d = 2, 3, with tick φ = F: F(a, b) = (b, w), w_i = a_i f_i(b), f_i(b) = 1 − 2[S_i(b) = 0], and E = −Σ_i a_i S_i(b) (NE:43-53). Hand work is in d = 2; d = 3 cases are listed only where stated. A torus is admissible in place of ℤ^d when 12 | L, so that every background of §2 is periodic on it. On a returned trace D_t ⊆ K for all t (§2), so the ℤ^d orbit is exact on any such torus with L > diam K + 2; this keeps the results inside C-Q2R as PLAN §2 defines it, on tori. Q4 also needs L ≥ 24, so that R* and R_ref (§3 Q4) do not overlap around the torus.
- **Locality, from the rule.** w_i reads a_i and b on the neighbours of i, and the new first slice is the old second slice. A deviation between two states therefore spreads by at most graph distance 1 per tick, on ℤ^d.
- **On `main`, cited, not re-derived.** NE:43-55 (rule, E, local balance J_ij), NE:59 (the bipartite copies under F²), NE:67-78 (occupied shells; single-minus fixed states with a = b), NE:104, NE:108. The GR-PROJECTION common structure: a record map R identifies a target P exactly when ker R ⊆ ker P (`verification/audits/foundations/gr-projection-1602-20261202/RESULT.md`, "Common structure").
- **On this branch, accepted.** `B1-B2-RESULT.md` §1.2: the per-state reading rule, the shell graph, and invariance under the flip T(a, b) = (−a, b), with T′(a, b) = (a, −b). The relations F∘T = T′∘F and F∘T′ = T∘F are re-derived in §2 (L-FLIP).
- **Method reused, not results.** The shared structures plan (`verification/programmes/substratum/structures-1597-1461-20261205/PLAN.md` at `097d99d7`, accepted on #1782) and its accepted S1/S2 and S3 results concern RZ, not Q2R. None of their verdicts is used here. Their method is reused: the closed-support definitions (D1–D4), contact criterion C, the joint-period lemma JP, hand budgets with a computation gate, classifier controls stated before tracing, and decision rules fixed in advance. Coordination with #1782 avoids duplication: no RZ case is entered here, and no Q2R case is entered there.

## 1. Literature and existing results first (stage L0)

Before any trace, the result records, for each source, whether it already decides Q1, Q2 or Q4 for Q2R, or names an obstruction. All are cited from memory, and nothing depends on them until read:
- Vichniac, Physica D 10 (1984) 96; Pomeau, J. Phys. A 17 (1984) L415; Herrmann, J. Stat. Phys. 45 (1986) 145; Goles and Vichniac, J. Phys. A 19 (1986) L961 (its content to be checked); Toffoli and Margolus, *Cellular Automata Machines* (1987);
- Herrmann, Carmesin and Stauffer, J. Phys. A 20 (1987) 4939: cycle periods and low-energy non-ergodicity;
- Creutz, Ann. Phys. 167 (1986) 62: the demon thermometer;
- Aizenman and Lebowitz, J. Phys. A 21 (1988) 3801: bootstrap percolation, for the closure cl₂ of §2;
- Montalva-Medel, Rica and Urbina, "Phase space classification of an Ising cellular automaton: the Q2R model", arXiv:1903.11761 (cited on `main` at Q2R-ENERGY-TRANSFER `RESULT.md:13`), and its journal version in Chaos, Solitons & Fractals (2020), to be checked: its cycle census on small lattices.

Takesue, Phys. Rev. Lett. 59 (1987) 2499, treats one-dimensional elementary reversible automata, not Q2R (Q2R-ENERGY-TRANSFER `RESULT.md:14`), and is not a Q2R source here.

The stage records known Q2R oscillators, blinkers, gliders and frozen patterns with their periods, and whether any source treats a period's dependence on its surroundings. Movers (return up to translation) are recorded but deferred (§5). On B0 they do not exist (L-B0, §2).

**Existing results on `main` and this branch.** NE:78 gives fixed states (a = b, one minus site). No record on `main` or this branch treats a Q2R oscillator, glider or clock (`B1-B2-RESULT.md` §8).

## 2. Definitions and settled facts (fixed before execution)

- **Backgrounds.** A background is a state Bg = (p, +) with b all plus and S_i(p) ≠ 0 at every i. Since f(+) ≡ 1 and f(p) ≡ 1, F(p, +) = (+, p) and F(+, p) = (p, +): period 2, or 1 when p ≡ +. Its energy is E = −Σ_i p_i S_i(+) = −2d Σ_i p_i, so the energy per site is −2d times the magnetization of p; the two are not separated anywhere in this plan. The fixed list in d = 2, with its period lattices Λ_Bg:

  | Background | p | Energy per site | Λ_Bg | No zero field, because |
  | --- | --- | --- | --- | --- |
  | B0 | all plus | −2d | ℤ² | n_i = 0 |
  | Bs | minus exactly on (3ℤ)² | −14d/9 | 3ℤ² | two neighbours of a site differ by at most 2 in each coordinate, so at most one lies in (3ℤ)²: n_i ≤ 1 |
  | Bc | checkerboard | 0 | {x : x₁ + x₂ even} | n_i ∈ {0, 4} |
  | Bw | stripes + + − − along e₁ | 0 | 4ℤe₁ + ℤe₂ | n_i = 1 on the plus columns, 3 on the minus columns |

  The flip partners T·Bg = (−p, +) also have no zero field, since S(−p) = −S(p). T·Bc is Bc translated by e₁, and T·Bw is Bw translated by 2e₁. T·B0 = (−, +) has period 2.
- **Embedding.** A structure S, a state that differs from (+, +) on a finite set, is placed in Bg as X = Bg ⊙ S, the site-wise product of spins in both slices. Its insertion phase is S at (+, B) and Bg at (p, +) or at (+, p).
- **Ratio, deviation and joint return.** R_t(X; Bg) = F^t(X) ⊙ F^t(Bg). The deviation support D_t is the set of sites where R_t ≠ (+, +). The joint period P_J is the least P ≥ 1 with F^P(X) = X and F^P(Bg) = Bg, certified by an observed joint return X_{P_J} = X_0, Bg_{P_J} = Bg_0; determinism then gives F^{t+P_J} = F^t on both for all t ≥ 0. A trace that does not return within its window is NOT-RETURNED at that window, and no periodicity or confinement is claimed for it.
- **Confinement region and deviation radius.** For a returned trace, K = ⋃_{0≤t<P_J} D_t, which is then the deviation support for all t. Its deviation radius r is the largest graph distance from a site of K to D₀. r is recorded, not thresholded.
- **Internal period.** For a returned trace, P_int(X; Bg) is the least divisor P of P_J with R_{(t+P) mod P_J} = R_t for 0 ≤ t < P_J. The absolute joint period P_J is recorded beside it.
- **Contact criterion C_Q.** Comparing F(X) with F(Bg) ⊙ F(S): the first slices always agree, and the second agrees at i exactly when f_i(b_X) = f_i(b_Bg)·f_i(b_S). Every listed background has f(b_Bg) ≡ 1 in both phases, so C_Q at i is f_i(b_X) = f_i(b_S), at every site, including sites off S's support. **JP for Q2R.** If C_Q holds at every site for the ticks 0 to M − 1, with M = lcm(3, period of Bg), then X_M = Bg_M ⊙ S_M = X_0, so X returns jointly with P_J = M and P_int = 3. Such product placements are settled by M ticks of C_Q checks, without longer traces.
- **L-B0, the vacuum lemma** [proved here; the result re-checks the proof]. Let d ≥ 2 and let D be cl₂-closed: every site with at least two neighbours in D lies in D. If a_i = b_i = +1 for every i ∉ D, then the same holds for F(a, b).
  - *Proof.* The new first slice is b, plus off D. A site i ∉ D has at most one neighbour in D, so n_i(b) ≤ 1 < d, S_i(b) ≠ 0 and f_i = +1, giving w_i = a_i = +1.
  - *Consequences.* A deviation from B0 never leaves cl₂ of its initial support, in d = 2 and d = 3, so on B0 BREACH is impossible and no mover exists. On ℤ^d a box is cl₂-closed: a site outside it has at most one neighbour inside. So cl₂(D₀) lies in the bounding box of D₀. The states equal to (+, +) off cl₂(D₀) then form a finite set that F maps into itself injectively, so F permutes it: every finite deviation from B0 returns jointly, with K ⊆ cl₂(D₀).
- **L-FLIP** [proved here]. F(−a, b) = (b, −a f(b)) = T′F(a, b), and F(a, −b) = (−b, a f(−b)) = (−b, a f(b)) = T F(a, b), since S(−b) = −S(b). Hence F^t∘T = T_t∘F^t, with T_t = T for even t and T′ for odd t, independent of the state. T_t multiplies the same slice of both F^t(X) and F^t(Bg) by −1 at every site, so R_t(TX; T·Bg) = R_t(X; Bg) for every t, every structure, every background, every placement and every insertion phase.
- **Catalogue 𝒦_Q** [derived here; re-derived in the result].
  - **QB2** (d = 2): S = (+, B) with B minus exactly on a 2 × 2 block. Each block site has d = 2 minus neighbours, so f = −1 there. A site outside touches at most one block site, so f = +1. Then (+, B) → (B, B) → (B, +) → (+, B): period 3. The block is cl₂-closed, so by L-B0 this is QB2's whole orbit on B0, with K = block, r = 0 and P_int = P_J = 3. Its energy above B0 is 16d.
  - **QB3** (d = 3): the 2 × 2 × 2 cube, by the same argument; period 3.
  - **QS**: the single-minus fixed state of NE:78. Period 1, a control.
- **Assumption watch AW-Q1.** The embedding X = Bg ⊙ S is a choice: the structure's spins multiply the background's rather than replace them. An overwrite embedding (S's spins on its support, Bg's elsewhere) gives different states in non-vacuum backgrounds and is gated (§5). Every Q2 and Q4 output is stated for the product embedding.

## 3. Stages and decision rules

**Q1. Existence and stability of the clock (QB2 on B0; QB3's stability is gated).**
- *Settled by §2.* QB2 exists on B0, with P_int = 3, beyond the period ≤ 2 alternation of every background. By L-B0, every perturbation of it on B0 stays in cl₂ of its support and returns jointly. Confinement on B0 is therefore not tested. It is tested only in the non-vacuum backgrounds, through Q2's NOT-RETURNED qualifier and the gated Π1 cases there (§5).
- Π1: one spin of the block or of its distance-1 shell flipped, in one slice, at each of the 3 orbit phases. Reduced by the block's stabilizer (order 8, transitive on the 4 block sites and on the 8 shell sites), that is 2 site classes × 2 slices × 3 phases = 12 classes. The result lists them before tracing. Each class is traced until joint return, at most 24 ticks.
- Outcome per class: **CLOCK-KEPT** (returned, with P_int = 3) or **CLOCK-CHANGED** (returned, with P_int ≠ 3, the new P_int and K recorded), or NOT-RETURNED at 24.
- **Label (first match).**
  1. **VOID:** a control of §4 fails.
  2. **CLOCK-CHANGED-IN:** some class is CLOCK-CHANGED. The first such class is named.
  3. **CLOCK-KEPT:** all 12 classes are CLOCK-KEPT.
  4. **OPEN:** otherwise. The classes NOT-RETURNED at 24 are named.

  A catalogue without a P_int ≥ 3 entry would need K-ISO to fail, which voids the stage, so no NONE-IN-LIST label is kept.

**Q2. Response of P_int to the surrounding energy (QB2; entered once Q1 is not VOID).**
- *Placements.* Block offsets modulo Λ_Bg, reduced by the background's point symmetries and, for Bw, by L-FLIP. Each is taken at both insertion phases.
  - Bs: 3 offset classes: the block contains a minus site; the block's rows or columns, but not both, meet 3ℤ; the block is {1, 2}². The 9 offsets mod 3 split 4 + 4 + 1 under the point group about a minus site.
  - Bc: 1 offset, since translation by e₁ maps Bc to T·Bc and L-FLIP applies.
  - Bw: 2 offsets, since translation by 2e₁ maps Bw to T·Bw: the block on a uniform pair of columns, or across a domain wall.
  - B0: settled by §2, P_int = 3, with no trace.
- That is 12 traces, plus K-LF2's trace: 13, within hand budget HQ2 = 16. Each is traced to joint return, at most 24 ticks; JP settles product placements in lcm(3, 2) = 6 ticks. The result lists the reduced placements before tracing.
- *Per trace.* P_int, P_J, K and r, or NOT-RETURNED at 24, with covariates: ΔE(X; Bg), which is 2Σ_{j∈block} S_j(p) at phase (p, +) and 4d Σ_{j∈block} p_j at phase (+, p); the background energy of the block's distance-1 neighbourhood, summed with the site density ρ_i = −a_i S_i(b) (NE:51), which is one choice of local density and not unique (`B1-B2-RESULT.md` AW-B3); and the background's energy per site.
- **Label (first match).**
  1. **VOID:** a control of §4 fails.
  2. **CONFIG-ONLY:** two returned traces in one background (different placements or phases) have different P_int, or a returned Bc trace and a returned Bw trace have different P_int (equal energy per site). The pair is named.
  3. **RESPONDS-E:** P_int differs across backgrounds that differ in energy per site; no equal-energy discrepancy was found; configuration and magnetization are not separated. The label states whether a returned Bc–Bw comparison was available.
  4. **NO-RESPONSE:** every listed trace returned, and every one, B0 included, has P_int = 3.
  5. **OPEN:** otherwise, including when some listed trace did not return, when fewer than two backgrounds have returned traces, or when HQ2 is exceeded. B0 counts as a background here, with its settled P_int = 3.

  Every label carries the qualifier **NOT-RETURNED[…]**, naming the traces without joint return within 24 ticks. Rules 2–4 read returned traces only.

**Q3. Flip pairs: decided here.**
- **Answer: FLIP-BLIND,** by L-FLIP (§2). Every ratio-defined quantity, P_int, K and r included, agrees on every flip pair, for every structure, background, placement and insertion phase.
- *Absolute period.* By L-FLIP, F^P(TX) = TX exactly when T_P F^P(X) = T X, that is, when P is even and F^P(X) = X, or P is odd and F^P(X) = −X with −X = (−a, −b) (T′T is the global flip). The absolute period of TX is the least such P. For QB2 in T·B0, the orbit of (+, B) never meets (−, −B), so the period is the least even multiple of 3: 6.
- Records in absolute spins separate flip partners through the background, whose spins differ, and not through the clock, whose ratio sequence is identical.
- K-FLIP is kept only as a tracing check.

**Q4. Is the period in a finite local record (model readability only)?**
- *Record map, fixed now.* One region and one window for every case, in block-relative coordinates (block at {0, 1}²):
  - R* is the block together with every site within ℓ∞ distance r* = 3 of it: the 8 × 8 square {−3, …, 4}². r* = 3 is fixed so that R* spans 8 sites in each direction: two Bw periods, four Bc periods and more than two Bs periods, so it holds whole period cells of every listed background around the block. It also contains K-CC's predicted deviation at t = 2. It is a cut-off; a trace that exceeds it is recorded as such, not absorbed.
  - W = [0, 24], the trace cap, for every case. On an admitted (returned) case the itineraries over W are extended from the traced joint period by periodicity, which determinism justifies; no further ticks are traced.
  - R_ref = R* + v, with v fixed per background in Λ_Bg: v = 9e₁ for Bs and 8e₁ for B0, Bc and Bw. R_ref is then disjoint from R*.
  - The record of a case is the pair of itineraries (R*, R_ref) over W, in absolute spins, read in block-relative coordinates.
- *Admission.* A case enters Q4 only if its trace returned and K ⊆ R*. A returned trace with K ⊄ R* is **K-OUTSIDE-R** and stays outside Q4, as does every NOT-RETURNED trace. On an admitted case D_t ⊆ K ⊆ R* for all t, so X_t = Bg_t off R*, and R_ref carries the bare background's itinerary, equal to Bg's on R* translated by v. No distance condition beyond disjointness is needed.
- *Questions.*
  - Q4a: does the R* itinerary alone determine P_int across the admitted cases (ker R* ⊆ ker P_int, GR-PROJECTION)?
  - Q4b: where Q2 gives different P_int in different backgrounds, do the admitted cases differ in the ratio record, the R* itinerary times the R_ref itinerary translated by −v (which is R_t on R*: the clock), and not only in R_ref (the background)?
- **Label (first match).**
  1. **VOID:** a control of §4 fails.
  2. **PERIOD-NOT-IN-RECORD:** two admitted cases with different P_int give identical (R*, R_ref) records over W.
  3. **PERIOD-IN-LOCAL-RECORD:** Q4a holds.
  4. **PERIOD-IN-REFERENCED-RECORD:** Q4a fails, and the pair (R*, R_ref) determines P_int.
  5. **OPEN:** otherwise, including when fewer than two admitted cases exist.

  Each label carries Q4b's answer: **CLOCK-SEPARATES** or **BACKGROUND-ONLY**, or none where Q2 found no difference among admitted cases, and lists the K-OUTSIDE-R cases.
- *Scope.* This tests whether a finite external record contains P_int. It is not physical reading: there is no embedded record and no co-located reference clock, and the duration of one update is not derived. Whether the period can be "physically read", in the owner's words, stays open. Retention of a reading and any physical measurement are out of scope; measurement sourcing stays NOT PASSED.

## 4. Controls (green before any verdict; a failed control voids its stage)

| Control | Kind | Check |
| --- | --- | --- |
| K-ISO | Re-derivation | QB2's and QB3's orbits as in §2 |
| K-E | Tracing check | ΔE(X; Bg), computed at each tick on a window containing the cone, equals its insertion value. Outside the cone X and Bg agree locally, so their local balance terms agree there (NE:55) |
| K-CONE | Tracing check | The deviation support grows by graph distance at most 1 per tick |
| K-CC | Countercontrol, hand-derived now | QB2 in Bs on the block {1, 2}², inserted with Bs at (p, +): X_0 = (p, B). C_Q holds at the first step, so X_1 = (B, pB). In b_1 = pB, each of the 8 shell sites (0,1), (0,2), (1,0), (2,0), (3,1), (3,2), (1,3), (2,3) has one block neighbour and one (3ℤ)² neighbour minus, so n = 2 = d and f = −1, while f_i(B) = +1. No other site changes its f: block sites keep n = 2, and every other site has n ≤ 1 in pB. So the first non-product tick is t = 2, at exactly those 8 sites, in the second slice (−1 where the product predicts +1). ΔE(X; Bs) = 2·4·4 = 32 = 16d, as on B0. The trace must reproduce all of this |
| K-LF2 | Tracing check (two traces) | P_int(Bw, k) = P_int(Bw, k + 2), from separate traces at offsets k and k + 2 at one phase, with identical ratio sequences (L-FLIP) |
| K-FLIP | Tracing check | QB2 in B0 and in T·B0: identical ratio sequences, absolute periods 3 and 6 |
| K-BGP | Re-derivation | Each background's own period, used to read P_J |
| K-STATIC | Trivial check | QS is fixed on B0 |
| K-NULL | Trivial check | A background without a structure has empty deviation support |
| K-REF | Tracing check (Q4) | On every admitted case, the R_ref itinerary equals the bare background's on R* + v over W |

K-CC fixes the method against a case whose departure from the product is predicted in advance; it does not decide Bs's P_int. Every non-product case is recomputed by hand a second time, independently, before it enters a label.

## 5. Stops and gated computation

Stop and report to the owner at the first of:
- **Computation needed:** HQ1 (12 classes) or HQ2 (16 traces) exceeded, or any case outside the fixed lists. The result names the exact Boolean computation and runs nothing. Already gated:
  - Π1 in the non-vacuum backgrounds (confinement testing);
  - QB3's Π1, Q2 and Q4 cases in d = 3;
  - other backgrounds or energies, and interfaces between two backgrounds;
  - other insertion phases of S, and the overwrite embedding (AW-Q1);
  - larger blocks and other oscillators found in L0, and a census of small cl₂-closed oscillators in B0;
  - movers in non-vacuum backgrounds (none exist on B0, by L-B0);
  - windows beyond 24 ticks;
  - thermal or random backgrounds.

  The flip-partner backgrounds T·Bg need no case: L-FLIP settles them.
- **Premise needed:** a change of rule, tick (F² in place of F), alphabet, neighbourhood, embedding, background measure or selection principle (§A.29; §A.50 item 6).
- **Control failing:** that stage's verdict is void.
- **Scope exit:** formation of structures, motion, record retention, a coupling law, the weak-field check, G3-B's label, or G3-C.
- **Dependence:** no result of #1597, #1461 or #1782 is used as a premise.

Every trace stops at joint return. A trace that reaches 24 ticks without returning stops there, NOT-RETURNED.

## 6. What a positive answer would and would not decide for B3

| Outcome | Would decide | Would not decide |
| --- | --- | --- |
| Q1 CLOCK-KEPT | A confined Q2R clock (period 3) on B0 whose period survives the listed perturbations | Confinement or stability in non-vacuum backgrounds, formation, motion, larger or thermal perturbations |
| Q2 RESPONDS-E | For the listed backgrounds, placements and the product embedding: P_int differs across backgrounds that differ in energy per site, and no equal-energy discrepancy was found. Configuration and magnetization are not separated | That the rate depends on energy rather than on configuration or magnetization; a source-conditioned clock-rate map; a derived local law; the weak-field check (sign, monopole proportional to ΔE, universality including binding); any G3-B label |
| Q3 FLIP-BLIND (decided) | That every ratio-defined response carries the flip-pair obstruction: no ΔE-proportional law built from it holds on both members of each flip pair | That a law restricted to one sector exists or is excluded; any sign relative to E while μ's sign is unfixed (K-C1) |
| Q4 PERIOD-IN-LOCAL-RECORD | That the fixed region R*'s absolute itinerary over W = [0, 24] contains P_int, for the admitted cases, in the model | Physical reading: an embedded record, a co-located reference clock or the duration of an update; measurement sourcing (NOT PASSED); retention |

B3 is then run under G3-B's frozen rules and R1 as adopted. No outcome here is a G3-B label. G3-C stays gated unless a class reaches G3-B label 4 or 5 under those rules. No reading is changed to reach it. Every output is a result for the comparative model, carrying the E-g failure and the SEL record.

## 7. Invariant → checkpoint (§A.41)

| Property asserted of the execution | Checkpoint that measures it |
| --- | --- |
| L0 precedes every trace | The result's L0 section, checked by the review |
| Case lists are fixed before tracing | A pushed commit carrying the Π1 classes and the reduced placements precedes every trace commit |
| Hand budgets are respected; nothing is run | Case counts against HQ1 and HQ2, checked by the review |
| Every non-product case is recomputed independently | The second hand recomputation, listed per case in the result |
| Controls are green before verdicts | Control table in the result |
| Labels follow §3's rules as frozen | Review of the result |
| No premise; tick φ = F; product embedding; comparative scope carried | Review against PLAN §3 and the posit ledger (Main:740) |
| No RZ or #1782 result used as a premise | Review of the citations |
| No file outside this directory changes | Diff of each checkpoint |

## 8. Productivity test (§A.31), fixed now

A stage is a gem only if it yields a fact strictly stronger than a restatement of §0 and §2, and that fact constrains B3 on C-Q2R or exposes a hidden assumption. A Q2 table whose CONFIG-ONLY test (rule 2) is decided meets the bar whatever its label. L-FLIP and Q3 elaborate `B1-B2-RESULT.md` §1.2; L-B0 is settled in this plan and is not counted as a stage's gem.
