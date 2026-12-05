# Q2R structures and clocks for G3-B's B3 (comparative model, #873)

**Status.** Draft plan, for independent review. Paper only, with a gated computation list (§5). No computation, no new premise, no manuscript change. Execution needs an independent non-author plan review and the owner's approval of its freeze (§A.50 item 5). Numerical work stays separately gated.

**Owner decision** (`amaybaum`, 2026-12-05, recorded verbatim at #1783 comment 7443138984), item 2: "Prepare a bounded paper-only Q2R structure and clock investigation, using existing literature and results first. Investigate stable localized structures, energy-dependent internal evolution and physical readability. Q2R remains a comparative model." From the same instruction: "We should not choose a weaker interpretation simply because it allows G3-C to begin." "Keep Q2R as a comparative model, without adopting it as OI's physical rule."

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

- **Rule.** Q2R on ℤ^d and on tori of side L ≥ 3, d = 2, 3, with tick φ = F: F(a, b) = (b, w), w_i = a_i f_i(b), f_i(b) = 1 − 2[S_i(b) = 0], and E = −Σ_i a_i S_i(b) (NE:43-53). Hand work is in d = 2; d = 3 cases are listed only where stated.
- **On `main`, cited, not re-derived.** NE:43-55 (rule, E, local balance J_ij), NE:59 (the bipartite copies under F²), NE:67-78 (occupied shells; single-minus fixed states with a = b), NE:104, NE:108. Main:370 (the causal cone: influence advances at most one site per tick). The GR-PROJECTION common structure: a record map R identifies a target P exactly when ker R ⊆ ker P (`verification/audits/foundations/gr-projection-1602-20261202/RESULT.md`, "Common structure").
- **On this branch, accepted.** `B1-B2-RESULT.md` §1.2: the per-state reading rule, the shell graph, and invariance under the flip T(a, b) = (−a, b), with T′(a, b) = (a, −b), F∘T = T′∘F and F∘T′ = T∘F.
- **Method reused, not results.** The shared structures plan (`verification/programmes/substratum/structures-1597-1461-20261205/PLAN.md` at `097d99d7`, accepted on #1782) and its accepted S1/S2 and S3 results concern RZ, not Q2R. None of their verdicts is used here. Their method is reused: the closed-support definitions (D1–D4), contact criterion C, the joint-period lemma JP, hand budgets with a computation gate, classifier controls stated before tracing, and decision rules fixed in advance. Coordination with #1782 avoids duplication: no RZ case is entered here, and no Q2R case is entered there.

## 1. Literature and existing results first (stage L0)

Before any trace, the result records, for each source, whether it already decides Q1–Q4 for Q2R, or names an obstruction. Cited from memory; nothing depends on them until read:
- Vichniac, Physica D 10 (1984) 96; Pomeau, J. Phys. A 17 (1984) L415; Herrmann, J. Stat. Phys. 45 (1986) 145; Goles and Vichniac, J. Phys. A 19 (1986) L961; Takesue, Phys. Rev. Lett. 59 (1987) 2499; Toffoli and Margolus, *Cellular Automata Machines* (1987);
- Montalva-Medel, Rica and Urbina, "Phase space classification of an Ising cellular automaton: the Q2R model", arXiv:1903.11761 (cited on `main` at Q2R-ENERGY-TRANSFER `RESULT.md:13`): its cycle census on small lattices.

The stage records known Q2R oscillators, blinkers, gliders and frozen patterns with their periods, and whether any source treats a period's dependence on its surroundings. Movers (return up to translation) are recorded but deferred (§5).

**Existing results on `main` and this branch.** NE:78 gives fixed states (a = b, one minus site). No record on `main` or this branch treats a Q2R oscillator, glider or clock (`B1-B2-RESULT.md` §8).

## 2. Definitions (fixed before execution)

- **Backgrounds.** A background is a state Bg = (p, +) with b all plus and p periodic with no zero-field site (S_i(p) ≠ 0 at every i). Its orbit is (p, +) → (+, p) → (p, +), period ≤ 2, and E = −2d Σ_i p_i [EA-here, re-derived in the result]. The fixed list in d = 2:

  | Background | p | Energy per site |
  | --- | --- | --- |
  | B0 | all plus | −2d |
  | Bs | minus exactly on (3ℤ)², plus elsewhere | −14d/9 |
  | Bc | checkerboard | 0 |
  | Bw | stripes + + − − along e₁ | 0 |

  Their flips T·Bg are the flip partners. T·Bc is a translate of Bc.
- **Embedding.** A structure S, a state that differs from (+, +) on a finite set, is placed in Bg as X = Bg ⊙ S, the site-wise product of spins in both slices.
- **Ratio and deviation.** At tick t, R_t(X; Bg) = F^t(X) ⊙ F^t(Bg). The deviation support is the set of sites where R_t ≠ (+, +).
- **Internal period.** P_int(X; Bg) is the least P ≥ 1 with R_{t+P} = R_t for all t, and with the deviation support confined: it stays in the ℓ₁ 2-neighbourhood of its initial closure (D1's cl₂ analogue). The absolute joint period, the least P with F^P(X) = X, is recorded beside it.
- **Contact criterion C_Q.** F(X) agrees with the product prediction at site i iff f_i of the joint b-slice equals f_i of the component owning i (the background for sites outside the structure). This is criterion C restated for Q2R's threshold. **JP** applies unchanged: if C_Q holds through one joint period, it holds for all t.
- **Catalogue 𝒦_Q** [derived by hand for this plan; re-derived in the result].
  - **QB2** (d = 2): S = (+, B) with B minus exactly on a 2 × 2 block. Each block site has d of its 2d neighbours minus, so S_i(B) = 0 there. A site outside touches at most one block site, so S_i ≠ 0. The orbit (+, B) → (B, B) → (B, +) → (+, B) has period 3.
  - **QB3** (d = 3): the 2 × 2 × 2 cube, by the same argument; period 3.
  - **QS**: the single-minus fixed state of NE:78. Period 1, a control (K-STATIC).

## 3. Stages and decision rules

**Q1. Existence and stability (QB2; QB3's stability is gated).**
- K-ISO: re-derive the QB2 and QB3 orbits.
- Π1: one spin of Σ or its distance-1 shell flipped, in one slice, at each of the 3 orbit phases. Reduce by the block's stabilizer (order 8). For QB2 that is 2 site classes × 2 slices × 3 phases = 12 classes. The result lists the classes before tracing.
- Outcomes per class: SAME-ORBIT, OTHER (confined, another orbit), BREACH (deviation leaves cl₂ of the perturbed support), NULL. Each class is traced at most 24 ticks; a confined but not yet periodic case is CONFINED-THROUGH-24, claimed for that window only. RZ-style relaxation criteria are void: F is a bijection.
- **Label.**
  - **EXISTS-STABLE:** a catalogue entry is confined with P_int ≥ 3, beyond the slice swap, and no traced Π1 class breaches.
  - **EXISTS-FRAGILE:** as before, with the first breaching class named.
  - **NONE-IN-LIST.**
  - **OPEN** beyond hand budget HQ1 = 12 classes.

**Q2. Response of P_int to the surrounding energy (QB2; entered only if Q1 gives QB2 EXISTS-STABLE or EXISTS-FRAGILE).**
- Placements: block offsets relative to the background's period, reduced by the common symmetries.
  - Bs: at most 4 offsets × 2 background phases.
  - Bc: 1 offset × 2 phases.
  - Bw: at most 3 offsets × 2 phases.
  - B0: 1.
- That is at most 21 traces of at most 24 ticks each, on the deviation support and its distance-1 shell. The result lists the reduced placements before tracing. Hand budget HQ2 = 24 traces.
- Per trace: P_int, the absolute joint period, or UNCONFINED with its first tick.
- **Label, per background pair.**
  - **RESPONDS-E:** P_int differs between some two backgrounds of different energy per site, and agrees between the equal-energy pair Bc and Bw at corresponding placements (K-EQE).
  - **CONFIG-ONLY:** P_int differs between Bc and Bw, or between placements in one background, so the response is to configuration and is not attributable to energy.
  - **NO-RESPONSE:** P_int is the same on every confined trace.
  - **UNCONFINED-IN-BG:** named backgrounds where QB2 is not confined.
  - **OPEN** beyond HQ2.

**Q3. Flip pairs.**
- **L-FLIP** [EA-here; proved or refuted in the result]. F^t∘T = T_t∘F^t with T_t ∈ {T, T′} independent of the state. T_t multiplies one slice by −1 at every site, so it cancels in the product, and R_t(TX; T·Bg) = R_t(X; Bg) for every t. Every ratio-defined quantity, P_int included, then agrees on flip pairs.
- The absolute joint period can differ, through the background's own period: B0 is fixed, and T·B0 = (−, +) has period 2. K-BGP traces the bare backgrounds to separate this.
- **Label.**
  - **FLIP-BLIND:** L-FLIP holds, and every absolute difference is accounted for by K-BGP.
  - **FLIP-DISTINGUISHING:** a quantity of §2 differs across a flip pair beyond the background's own period.
  - **OPEN.**

  Q3 needs no trace beyond one control pair (K-FLIP).

**Q4. Readability by a local observer within Q2R.**
- *Record.* A local observer is a fixed finite region with its two-slice itinerary over a finite window: the visible sector of Main's partition, read in absolute spins. The plan fixes two regions: R, the 3 × 3 square containing the block's closure; and R_ref, a 3 × 3 square in the same background at ℓ₁ distance ≥ 30 from R. The deviation starts inside R and spreads at most one site per tick, so over the 24-tick window it cannot reach R_ref, and R_ref's itinerary is the bare background's (Main:370). The window is W = [0, 24].
- *Question.* Does the pair of itineraries (R, R_ref) over W determine P_int, and, where Q2 gives different P_int, distinguish the backgrounds (ker R ⊆ ker P_int, GR-PROJECTION)?
- **Label.**
  - **READABLE-DIFF:** both hold for every traced case.
  - **READABLE-LOCAL:** P_int is determined, but backgrounds with different P_int are not distinguished, or Q2 found none.
  - **NOT-READABLE:** two traced cases with different P_int give identical record pairs.
  - **OPEN.**
- *Scope.* Retention of the reading in a separate held record, and any physical measurement, are out of scope. Measurement sourcing stays NOT PASSED.

## 4. Controls (green before any verdict; a failed control voids its stage)

| Control | Check |
| --- | --- |
| K-ISO | QB2 and QB3 isolated orbits as in §2 |
| K-E | E is constant along every trace, checked from the traced slices (catches tracing errors) |
| K-CONE | The deviation support grows by at most one site per tick (Main:370) |
| K-STATIC | QS is fixed on B0 |
| K-TRANS | A translate of a background by its period gives the same P_int |
| K-GFLIP | The global flip (a, b) ↦ (−a, −b) commutes with F and preserves E. Applied to X and Bg, it gives the same P_int |
| K-FLIP | One traced pair, QB2 in B0 and in T·B0, gives identical ratio sequences (L-FLIP) |
| K-BGP | Bare-background traces give each background's own period, used to read the absolute joint periods |
| K-EQE | The equal-energy pair Bc, Bw separates an energy response from a configuration response |
| K-NULL | A background without a structure has empty deviation support |

## 5. Stops and gated computation

Stop and report to the owner at the first of:
- **Computation needed:** HQ1 or HQ2 exceeded, or any case outside the fixed lists. The result names the exact Boolean computation and runs nothing. Already gated:
  - QB3's Π1 and Q2 cases in d = 3;
  - other backgrounds or energies;
  - larger blocks and other oscillators found in L0;
  - movers;
  - windows beyond 24 ticks;
  - thermal or random backgrounds.
- **Premise needed:** a change of rule, tick (F² in place of F), alphabet, neighbourhood, background measure or selection principle (§A.29; §A.50 item 6).
- **Control failing:** that stage's verdict is void.
- **Scope exit:** formation of structures, motion, record retention, a coupling law, the weak-field check, G3-B's label, or G3-C.
- **Dependence:** no result of #1597, #1461 or #1782 is used as a premise.

## 6. What a positive answer would and would not decide for B3

| Outcome | Would decide | Would not decide |
| --- | --- | --- |
| Q1 EXISTS-STABLE | A confined Q2R clock (period 3) for the listed perturbations | Formation, motion, stability to larger or thermal perturbations |
| Q2 RESPONDS-E | For the listed backgrounds and placements, a native dependence of a clock's rate on the energy per site of its surroundings, with configuration separated by K-EQE: an input that B3 can examine | A source-conditioned clock-rate map in a structure's neighbourhood, a derived local law, the weak-field check (sign, monopole proportional to ΔE, universality including binding), or any G3-B label |
| Q3 FLIP-BLIND | That the response carries the flip-pair obstruction: no ΔE-proportional law built from it holds on both members of each flip pair | That a law restricted to one sector exists or is excluded; any sign relative to E while μ's sign is unfixed (K-C1) |
| Q4 READABLE-DIFF | That a local two-region record determines the period and separates the backgrounds, in the model | A physical measurement (sourcing NOT PASSED) or a retained record |

B3 is then run under G3-B's frozen rules and R1 as adopted. No outcome here is a G3-B label. G3-C stays gated unless a class reaches G3-B label 4 or 5 under those rules. No reading is changed to reach it. Every output is a result for the comparative model, carrying the E-g failure and the SEL record.

## 7. Invariant → checkpoint (§A.41)

| Property asserted of the execution | Checkpoint that measures it |
| --- | --- |
| L0 precedes every trace | The result's L0 section, checked by the review |
| Hand budgets are respected; nothing is run | Case counts listed before tracing; the review checks them against HQ1 and HQ2 |
| Controls are green before verdicts | Control table in the result |
| Labels follow §3's rules as frozen | Review of the result |
| No premise; tick φ = F; comparative scope carried | Review against PLAN §3 and the posit ledger (Main:740) |
| No RZ or #1782 result used as a premise | Review of the citations |
| No file outside this directory changes | Diff of each checkpoint |

## 8. Productivity test (§A.31), fixed now

A stage is a gem only if it yields a fact strictly stronger than a restatement of §0, and that fact constrains B3 on C-Q2R or exposes a hidden assumption. A Q2 table with K-EQE green meets the bar whatever its label. L-FLIP alone elaborates `B1-B2-RESULT.md` §1.2.
