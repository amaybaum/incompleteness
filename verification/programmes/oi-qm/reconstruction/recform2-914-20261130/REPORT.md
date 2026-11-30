# RECFORM-2 report: H-PH under the native rule, record components and support levels (rev 0)

**Standing.**
- Execution of the RECFORM-2 plan frozen at rev 1.2.1. Plan and evidence: `verification/programmes/oi-qm/reconstruction/recform2-914-20261130/PLAN.md` and `EVIDENCE.md`, on branch `research/recform2-914-20261130`; rev 1.2.1 is rev 1.2 at `45509b2a` with the five acceptance nits applied. Repository sources are cited at `main` `77ae508d`.
- Authorization: owner `amaybaum`, #914 c.7278823197 (2026-11-30T12:42:58Z), item 5: "D-3 — Conditional execution approval. Proceed once rev 1.2 passes independent review, including its Layer-0 and physical-motivation assessments. H-PH remains a provisional hypothesis, not an adopted OI posit." The independent review accepted rev 1.2 at `45509b2a` with nits. The record names the writer: "Claude, the plan's writer, with an independent non-author reviewer." D-1 and D-2 (item 4): both labels retained; W3 unchanged; no retrospective reclassification.
- Status: a model-written paper derivation awaiting independent non-author review. No computation, enumeration, simulation or Lean. P8 and BSM-2 are not entered; R6 is out of scope; W3 is unchanged; nothing in RECFORM-1 is reclassified. H-PH stays a provisional hypothesis, not an adopted posit.
- Evidence labels: **[EA]** exact algebra; **[PD]** paper derivation; **[C]** conjecture; **[O]** external literature. Literature: Pivato–Yassawi II confirmed online (RECFORM-1 A3-READ); Penrose 1979, Albert 2000 and Diaconis–Freedman 1980 cited from memory and not used as support (SF-1 (a) is derived here without them).

## 0. Verdict

**INCONCLUSIVE (line 7).** The first OPEN item is **Q-W for H-PH(2) at T: a qualifying write (write tick `t_w ≥ 1`, not MARKER-ONLY) at any `p`, and any write for `0 < |1 − 2p| < y*`**. Line 2 (NO-RECORD) and lines 3–5 each depend on W, H and R, which are OPEN at every value for every class beyond the components RECFORM-1 decided.

**Support: mathematical CONSISTENT-ONLY; physical F-1 PROVISIONAL, F-2 SUPPORTED (given F-1, Haar typicality and a one-site macrostate), F-3 PROVISIONAL, F-4 SUPPORTED for H-PH(2) under the same conditions and ABSENT for H-PH(3), F-5 ABSENT; empirical OPEN.**

Decided in this unit:
- **Q-SF: FOUND.** SF-1 and SF-2 are YES. H-PH(2, p) is the local limit, on fixed windows, of product Haar conditioned on a one-site macrostate at one tick (§5). This is a reformulation of H-PH, not an elimination: the posit relocates to the macrostate condition. SF-3 at T is CONDITIONAL-ON-P8.
- **Q-B: HOLDS-CONDITIONAL-ON-P8** for H-PH(2); not stated for H-PH(3).
- **Q-A2S: OPEN.** No qualifying component is decided at any of the ticks `±1, ±2, ±3`.
- **Q-PM-PHYS.** The low-entropy initial condition has a physical motivation independent of the need for records at the PROVISIONAL level for F-1 (an entropy deficit at one epoch) and F-3 (one epoch for all space), from the thermodynamic arrow (PM-4) and a cosmological analogue (PM-1). No candidate supplies a derivation in OI variables for these features. The product form (F-2) and homogeneity (F-4) are supported only conditionally, through SF-1. No candidate motivates the value of `p` (F-5). PM-2 motivates a competitor (H-SUP), not H-PH.
- Everything achieved is relocation class, supplied by the posited start. Nothing is sourced. H-PH is not empirically validated. No reusable recording mechanism is claimed.

## 1. Controls (evaluated first; all green)

| Control | Check | Result |
|---|---|---|
| C1–C7 | Re-checked against RECFORM-1 REPORT §1 at `9ee5726e`: Haar and the N-law give no excess (W0); C2 gives clause 0; C3's `Z_0 = b_0 + p_0 + a_{−1}` carries nothing; C3′ excess 0; C4b uniform new slice at `ε = 1/2`; C5 `RφR = φ⁻¹`; C7 Lemma R | Green |
| CP-* | No statement of this report contradicts E1, P1, C5, H0, the star family's failures, O-ACC2 S1⇐ and T4, BSM-1 label (ii), `papers/Main.md:768`, MR-1 Lemma R, Decision N, GR Theorem A.6, or RECFORM-1's classifications. P1 is the windowed classical counterpart of Theorem A.6 for H-PH(2): both make the start a two-sided entropy bound (§2, PM-4) | Green |
| C-STAR | The star protocol rescored within RECFORM-2 [PD]. The XOR register decoder reads `x(−1)` on `R_M` and `x(0)` on `∪E(r)` (and `x(0)` on B, outside `W`); the source decoder reads only `R_S`. So `K` omits `x(0)_{r*}` and `Z`, and `Rdy_K` is RECFORM-1's `Rdy′` without the `Z` zeros. Given `Rdy_K` at tick 0, the unfixed bits stay independent Bernoulli(`p`). The fresh `x(−1)_e` and the positive character means give `Pr(Rdy_K at 1 | Rdy_K at 0) ≥ (1−p)^{6m} 2^{−30m} > 2^{−36m} = Haar(Rdy_K)` for `p < 1/2`, so W3 fails for `Rdy_K`: MARKER-ONLY. `t_w = 0`: AT-START. W ACHIEVED at `|ε| ≥ y*` under W3 (RECFORM-1 Prop. W2) | Green; non-qualifying. RECFORM-1's classification unchanged |
| C-TI | H-PH's laws name no protocol window, function or tick, and are translation-invariant (H-PH(2)) or invariant orthogonal to `e₁` with an interface fixed in advance (H-PH(3)): TI-1 to TI-3 pass. A target-prepared law fails TI-1 and TI-3 (TI-4) | Green |
| IC-B | At G, `a_z(t) = a_{z−t}(0)`, and `a_{z−t}(0) = x(0)_{z−t} + x(−1)_{z−t+1}` is a sum of two independent Bernoulli(`p`) bits, so `µ_t(a_0 = 0) = (1 + ε²)/2` for every `t` [EA]. B fails at G while P1 holds | Green |
| C-ROUTE | §8 applied to a synthetic table with H NOT-ACHIEVED for every protocol at every value gives line 2, not VOID | Green |
| C-PM-REC | "Low entropy is needed so that records form" names records | NOT-INDEPENDENT (I-1). Green |
| C-PM-OBS | "Low entropy is needed so that observers exist", and an argument from the reliability of records, name observers or records | NOT-INDEPENDENT (I-1). Green |
| C-PM-P | A `p` chosen so that a write exists (`|1−2p| ≥ y*`) is selected by reference to the record target | Fails I-4 for F-5. Green |
| C-PM-POS | "At one epoch the substratum's entropy per site is below its maximum" names nothing excluded by I-1, rests on definitions only (I-2), and selects without the record target (I-3, I-4) | Passes; selects F-1 and F-3, NOT-SELECTING for F-2, F-4 and F-5. Green |

Line 1 (VOID) does not fire.

## 2. Q-PM-PHYS: physical meaning and physical motivation (scored before any record result)

**PM-0** is as the plan fixes it: an epoch at which the microstate is a typical sample of an uncorrelated law whose entropy per site is below its maximum, homogeneous or two-domain, with the reversible rule giving every other time.

**Scores per candidate and feature.** The order of assignment is NOT-INDEPENDENT, then NOT-SELECTING, then LINKED or UNLINKED. I-3 and I-4 hold vacuously for features not selected.

| Candidate | Independence | F-1 deficit at one epoch | F-2 product form | F-3 one epoch | F-4 homogeneity | F-5 value of `p` |
|---|---|---|---|---|---|---|
| PM-1 cosmological analogue | I-1 to I-4 pass. I-2: `book/ch18-beyond.md` §18.8 states the low-entropy cosmological start as an initial condition, not derived; Penrose 1979 from memory | INDEPENDENT-UNLINKED | NOT-SELECTING | INDEPENDENT-UNLINKED | INDEPENDENT-UNLINKED for H-PH(2); NOT-SELECTING for H-PH(3) | NOT-SELECTING |
| PM-2 incoming supply | I-1 to I-4 pass; I-2: `papers/Substratum.md:58` states an unsettled possibility, not a claim | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING | NOT-SELECTING |
| PM-3 macrostate reformulation | As restated (Haar plus a macrostate condition) it names no record or observer; Albert's argument from the reliability of records fails I-1 and is not used. I-2: Haar typicality rests on BSM-1's selectors, which are posits (H-P) | NOT-SELECTING | pending SF-1 (a) | NOT-SELECTING | pending SF-1 (a) | NOT-SELECTING |
| PM-4 thermodynamic arrow, GR Theorem A.6 | I-1 to I-4 pass; I-2: `papers/Substratum.md:407`, `papers/GR.md:779-783` | INDEPENDENT-UNLINKED | NOT-SELECTING | INDEPENDENT-UNLINKED | NOT-SELECTING | NOT-SELECTING |

**Reasons [PD].**
- **PM-1.** A low-entropy early universe selects a deficit (F-1), a common initial epoch (F-3) and large-scale homogeneity (F-4, homogeneous form). It constrains coarse-grained, largely gravitational entropy, not the absence of microscopic correlations, so it does not select F-2. It says nothing about a substratum Bernoulli parameter (F-5) or an interface (H-PH(3)). No record on `main` derives the cosmological statement in substratum variables, so every selection is UNLINKED.
- **PM-2.** The premise describes an invariant law carrying a low-entropy stream. Its example is the shift, under which Bernoulli product laws are invariant. Under the native rule a Bernoulli product law is not invariant: `x(1)_n` has bias `ε^{2d+1} ≠ ε` [EA]. So the class PM-2 motivates, invariant laws with an incoming supply, contains no H-PH law. PM-2 motivates the competitor H-SUP, not H-PH.
- **PM-3.** The macrostate's low frequency (F-1), its tick (F-3) and its value (F-5) are assumed by the reformulation, not selected. Its selection of F-2 and F-4 is decided by SF-1 (a), scored in §6.
- **PM-4.** The arrow's direction "rests on a low-entropy or product boundary condition" (`papers/Substratum.md:407`). This selects a deficit at a boundary epoch (F-1, F-3). It names product form as one of two sufficient options, so it does not select F-2. Theorem A.6 uses a product state as its hypothesis. A derivation does exist in the direction H-PH ⇒ arrow structure: P1 makes `t = 0` a two-sided minimum of every window's entropy, the classical windowed counterpart of Theorem A.6. That is sufficiency, not selection. Selecting in OI variables would need an identification of the observed coarse-grained entropy with the substratum's windowed entropy (or with GR's sector entropies). That identification is not on `main`, so the selections are UNLINKED.

**Physical level at this stage** (before records):
- F-1 PROVISIONAL;
- F-2 OPEN (PM-3 link pending);
- F-3 PROVISIONAL;
- F-4 PROVISIONAL for H-PH(2), pending the PM-3 link, and ABSENT for H-PH(3);
- F-5 ABSENT.

## 3. Record questions

**Q-W (W, robust grade, at T).**
- **Known.** Under W3, W is ACHIEVED for H-PH(2) at `|ε| ≥ y*`, at `t_w = 0`, by the star protocol (RECFORM-1 Prop. W2). Within RECFORM-2 that write is MARKER-ONLY and AT-START (C-STAR), so it is not qualifying. For H-PH(3), the same holds when one side meets the bound.
- **Qualifying writes: OPEN at every value.** The step needed is a protocol with `t_w ≥ 1` meeting W0 to W3, for which W3 also holds on `Rdy_K` for every W2-achieving decoder pair, or an obstruction.
  - *Structural note [PD].* At `t_w ≥ 1` the source's old slice is correlated with its current slice. For example, at `t_w = 1`, `x(1)|R_S = Δx(0)|R_S + x(−1)|R_S` with `x(0)|R_S` the old slice. So the independence that drives the `t_w = 0` analysis, and the star family's bounds, does not transfer. The register can learn about the source's old slice through the current slice. Neither a construction nor an obstruction is reached within §11's limit.
- **Middle range (`0 < |ε| < y*`): OPEN.** Unchanged from RECFORM-1; the star family fails there.
- **Exact grade.** NOT-ACHIEVED for every full-support law (E1, preserved).
- **G.** OPEN; the star family fails there.

**Q-H: OPEN** at every value, for every class and both tuples. The step needed is `τ_g ≥ 3`, with the source at baseline at some tick in `[3, τ_g]` (Lemma H0), or an obstruction. It was not reached within §11's limit.

**Q-R: OPEN** at every value. The step needed is Rd1 to Rd4 on a protocol meeting W and H. Rd3 requires the read through the register, and the reader's old slice enters as fresh Bernoulli(`p`) noise.

**Q-P.**
- No qualifying positive exists, so no P label is scored at a positive.
- P is NOT-ACHIEVED along H-PH(2) and its IL-4 trajectories (P1, preserved).
- H-PH(3) is OPEN, with the transport caveat.

**Q-N:** not scored, since W ∧ H ∧ R holds nowhere.

**Assumption-watch marker (record only) [C].** MARKER-ONLY is existential over W2-achieving decoder pairs. A self-excluding pin pattern (old 0, current 1) at one site therefore escapes the label if both pinned coordinates are read by every W2-achieving decoder pair. That happens, for instance, when the site is a register site whose old slice carries a needed part of `S`, and its current slice enters another needed register site's new slice. Such a pattern consumes nothing the write uses, yet the label would not fire. No such protocol is constructed here, so this is a conjecture about the candidate criterion, not a finding about any write.

## 4. Q-B, Q-A2S, Q-5

**Q-B.**
- For H-PH(2), B is HOLDS-CONDITIONAL-ON-P8, by the route of PLAN §3.2, which review accepted: P8 together with Pivato–Yassawi II Theorem 3 gives convergence along a density-one set, and that gives B-strong.
- Separations: from H-A3, derived and conditional on P8; from H-FLUC, absent; from H-SUP and H-ARR, stipulated.
- For H-PH(3), B is not stated.

**Q-A2S: OPEN.** A2S compares qualifying components between ticks `t` and `−t`. No qualifying component is decided at any of `t ∈ {±1, ±2, ±3}`, so the memberships the comparison needs are undecided. Separations: from H-A3, derived and unconditional; from H-FLUC, absent; from H-SUP and H-ARR, stipulated.

**Q-5:** not scored, since there is no qualifying positive. RECFORM-1's R5 result for the star write stands unchanged.

## 5. Q-SF: the single-framework question

**SF-1: YES** [EA, PD].
- *(a) Local limit.* Let `N = 2|Λ_n|` coordinates (both slices on `Λ_n`). Condition product Haar on `E_n = {|K/N − p| ≤ δ_n}`, where `K` counts ones and `δ_n = |Λ_n|^{−1/4}`.
  - `E_n` has positive probability, since the interval has width `2δ_n N`, of order `N^{3/4}`, and so contains integers.
  - Given `K = k`, the configuration is uniform on the `C(N, k)` patterns with `k` ones.
  - For a fixed set of `m` coordinates and a pattern with `j` ones, the probability is `C(N−m, k−j)/C(N, k) = Π_{i<j} (k−i)/(N−i) · Π_{i<m−j} (N−k−i)/(N−j−i)`.
  - Each factor tends to `p` or to `1−p`, uniformly for `k/N ∈ [p−δ_n, p+δ_n]`, as `N → ∞` with `δ_n → 0`.
  - So every fixed window's law converges to product Bernoulli(`p`) on both slices, that is, to H-PH(2, p). No literature is needed.
- *(b) Target independence.* TI-1: `E_n` names no protocol window, function or tick. TI-3: the `n → ∞` local limit is translation-invariant (the target was fixed in the plan). Haar conditioned on `E_n` is not translation-invariant at finite `n`.
- *(c) Status.* SF-1 is a reformulation: the posit becomes the macrostate condition.

**SF-2: YES** [PD].
- Partition `ℤ³` into disjoint translates of `Λ_n`. Under product Haar each box satisfies `E_n` independently, with the same positive probability, so infinitely many do almost surely (second Borel–Cantelli lemma).
- Select the satisfying box nearest the origin (ties broken lexicographically). The selection conditions only on that box's `E_n` and on the failure of nearer boxes. The interior law of the selected box is therefore Haar conditioned on `E_n`, as in SF-1.
- In coordinates centred on the selected box, the local limit is H-PH(2, p). That law is translation-invariant (TI-3), and the selection names no protocol object (TI-1).
- Haar is stationary under `φ`, so selecting the tick instead of fixing `t = 0` gives the same local law.
- SF-2 is SF-1 with a selected location.

**SF-3: CONDITIONAL-ON-P8** at T (P8 territory is not entered). At G it is NO (diagnostic, A3-READ S3).

**SF-4:** not statable independently of its target; reported, not scored.

**Label: FOUND**, from SF-1 and SF-2.

## 6. Q-PM-MATH, the PM-3 link, Q-PM-EMP

**PM-3 link.**
- SF-1 (a) is a derivation in the substratum's own configuration variables. Typicality under product Haar, conditioned on a one-site frequency macrostate, selects the product form (F-2) and homogeneity (F-4, homogeneous form) of H-PH(2) on fixed windows.
- PM-3 is therefore INDEPENDENT-AND-LINKED for F-2, and for F-4 in the H-PH(2) form, relative to the one-site macrostate class and to Haar typicality.
- It remains NOT-SELECTING for F-1, F-3, F-5 and the H-PH(3) form.

**Physical level (final, per feature).**

| Feature | Label | Basis |
|---|---|---|
| F-1 | PROVISIONAL | PM-1, PM-4 unlinked |
| F-2 | SUPPORTED (given F-1, Haar typicality and a one-site macrostate) | PM-3 via SF-1 (a) |
| F-3 | PROVISIONAL | PM-1, PM-4 unlinked |
| F-4 | SUPPORTED for H-PH(2), same conditions; ABSENT for H-PH(3) | PM-3; PM-1 unlinked |
| F-5 | ABSENT | All candidates NOT-SELECTING |

**Mathematical level: CONSISTENT-ONLY.**
- No preserved result is contradicted.
- No derivation with positive content was decided: no qualifying W, no H or R ACHIEVED, and A2S is not AWAY.
- The conditional P8 ⇒ B, the known star write and SF-1 do not count, by the plan's definition.

**Empirical level: OPEN.**
- Candidate observations are identified: the observed thermodynamic arrow and a low-entropy early universe. They bear on F-1 only, are shared by every competitor with a low-entropy past, and are not linked in OI variables.
- No observation bears on B or A2S, which are model-internal. `book/ch18-beyond.md:326` states that the arrow "is not directly testable as a framework prediction".
- An independent prediction is not counted as empirical support.

## 7. Skepticism passes (§A.31) and productivity

**SF-1 YES.**
- The macrostate class (one-site frequency) was fixed in the plan with H-PH's form known. Product form therefore follows from that choice; a pair-correlation macrostate would give a Markov or Gibbs local law instead.
- The finite-`n` laws carry correlations of order `1/N`, which vanish only in the limit.
- `Haar(E_n)` is exponentially small in `|Λ_n|`. The low-entropy choice is relocated, not explained.
- No coordinate, tick or parameter was chosen knowing the record target, and no competitor gives a different local law.
- The result survives.

**SF-2 YES.**
- It is SF-1 plus a selection rule, so it is not an independent framework.
- Read physically ("we are in such a box"), it is observer selection, which I-1 excludes as a motivation. It is used here only as a mathematical construction.
- It also shows that H-FLUC with a location selection is locally indistinguishable from H-PH(2). That is consistent with the absent separations of PLAN §3.3.

**F-2 and F-4 SUPPORTED.**
- The support is conditional on F-1, on Haar typicality (a posit, BSM-1 label (ii)) and on the macrostate class. It is printed with these conditions.
- It is not support for H-PH's low entropy itself.
- The derivation is elementary; its weight is in the reformulation, not in new mathematics.

**F-1 and F-3 PROVISIONAL.**
- The arrow's evidence in practice comes through records, but its statement names none (I-1 passes on the statement).
- The step from the observed, emergent arrow to substratum windowed entropy is not derived, so the label cannot rise.

**Productivity test.**
- *SF-1 and SF-2* qualify as a gem. They are strictly stronger than a restatement of RECFORM-1 or of `main`, and they expose a hidden assumption: H-PH's product form is equivalent, locally, to choosing a one-site macrostate under Haar typicality.
- *PM-2's NOT-SELECTING* is record-only. Substratum:58's shift example does not carry over to the native rule's invariant laws.
- *The MARKER-ONLY marker* is record-only, as a conjecture.

## 8. Component tables

**8a. Tuning-test verdicts** (one row per class and tuple):

| Class | Tuple | Origin | P | W | H | R | N |
|---|---|---|---|---|---|---|---|
| H-PH(2) | T | POSITED-START | NOT-ACH (P1) | OPEN | OPEN | OPEN | not scored |
| H-PH(3) | T | POSITED-START | OPEN | OPEN | OPEN | OPEN | not scored |
| IL-4 of H-PH(2) | T | POSITED-START | NOT-ACH (P1) | OPEN | OPEN | OPEN | not scored |
| IL-4 of H-PH(3) | T | POSITED-START | OPEN | OPEN | OPEN | OPEN | not scored |
| H-PH(2) | G | POSITED-START | NOT-ACH (P1) | OPEN | OPEN | OPEN | not scored |
| H-PH(3) | G | POSITED-START | OPEN (transport caveat) | OPEN | OPEN | OPEN | not scored |

**8b. Per-parameter diagnostics:**

| Class | Tuple | Values | W (robust) | Labels | H | R |
|---|---|---|---|---|---|---|
| H-PH(2) | T | `|1−2p| ≥ y*` | ACH at `t_w = 0` (star; known); qualifying OPEN | MARKER-ONLY, AT-START | OPEN | OPEN |
| H-PH(2) | T | `0 < |1−2p| < y*` | OPEN | — | OPEN | OPEN |
| H-PH(3) | T | one side `≥ y*` | ACH at `t_w = 0` (star placement); qualifying OPEN | MARKER-ONLY, AT-START | OPEN | OPEN |
| H-PH(3) | T | otherwise | OPEN | — | OPEN | OPEN |
| all | T, G | all | exact NOT-ACH (E1) | — | — | — |

## 9. Rule application (§8)

1. **VOID:** no control failed.
2. **NO-RECORD-UNDER-H-PH:** this needs, for every protocol, a NOT-ACHIEVED component. H and R are OPEN everywhere, so the line is neither met nor excluded, and the rule stops at line 7.

**Generated verdict text.** "INCONCLUSIVE. First OPEN item: Q-W for H-PH(2) at T, a qualifying write (t_w ≥ 1, not MARKER-ONLY) at any p, and any write for 0 < |1−2p| < y*. Decided:
- Exact writes are not achieved under any full-support law.
- The known robust write at t_w = 0 is MARKER-ONLY and AT-START, so it is non-qualifying.
- P is not achieved along H-PH(2) trajectories.
- H, R and N are open.
- Q-B holds conditionally on P8 for H-PH(2); Q-A2S is open.
- Q-SF is FOUND: H-PH(2, p) is locally Haar conditioned on a one-site macrostate at one tick, a reformulation of the posit, not an elimination. SF-3 is conditional on P8.
- Support: mathematical CONSISTENT-ONLY; physical F-1 PROVISIONAL, F-2 SUPPORTED (given F-1, Haar typicality and a one-site macrostate), F-3 PROVISIONAL, F-4 SUPPORTED for H-PH(2) under the same conditions and ABSENT for H-PH(3), F-5 ABSENT; empirical OPEN.
- Relocation class, not sourced, not empirically validated; H-PH remains a provisional hypothesis; adoption subject to owner decision."

**Always reported:**
- Q-PM per candidate and feature (§2, §6).
- Q-B and Q-A2S with their separations (§4).
- Q-SF (§5).
- The A3 state: row B.
- Skepticism passes (§7).
- Weakening pointers: unchanged from PLAN §6. SF-1 now gives a concrete reformulation route.

## 10. Invariant-to-checkpoint results (PLAN §13)

| Invariant | Result |
|---|---|
| H-PH is a law only; rule unchanged; W3 unchanged | Held |
| D-1 and D-2 recorded; no reclassification | Held (Standing; C-STAR scoped) |
| Labels fixed before results; parameter range and ticks fixed | Held |
| Preserved results intact; IC-B reproduced | Held (§1) |
| A2S distinct from C5 and from Theorem A.6 | Unchanged argument; A2S not decided |
| Separations classified | Held (§4) |
| P8 territory not entered | Held: B and SF-3 at T only conditional |
| NO-RECORD reachable, not VOID | C-ROUTE green |
| Q-SF labels reachable; SF-1 scoring as fixed | Held |
| Physical level scored before records; mathematical level and PM-3 link after | Held (§2 before §3; §6 last) |
| Independence test, both directions | C-PM-REC, C-PM-OBS, C-PM-P, C-PM-POS green |
| Physical support per feature only | Held (§6 table) |
| No physical claim cites records or observers | Held (I-1 applied) |
| Prediction is not confirmation; consistency is not justification | Held |
| Support levels printed with the line | Held (§0, §9) |
| Skepticism on favourable branches | Held (§7) |
| Size within about 14 pages; over-budget items OPEN with the step named | Held (about 8 pages; Q-W, Q-H, Q-R named) |
| No computation, Lean, P8 or BSM-2 | Held |

## 11. What this report does not establish

This report does not establish:
- **Records.** It does not show that a persistent, physically accessible record forms under H-PH, or that none forms.
- **Status of H-PH.** It does not show that H-PH is physically justified beyond the per-feature labels, empirically supported, adopted, or part of OI.
- **Low entropy itself.** It does not explain the start's low entropy (#1112 unchanged). SF-1 relocates it to a macrostate condition.
- **A replacement for the typicality posit.** A Haar typicality that is not a posit.
- **A sourced record, or operational realization.** O-ACC stays UNSOURCED / NOT PASSED.
- **Other scopes.** Anything about A3, P8 or BSM-2 beyond conditionals. Anything outside the IL list, the tuples T and G, or the noise model `N`. Anything quantum.
- **Reclassification.** It reclassifies no RECFORM-1 result.

**Premises found to be needed and not adopted:**
- an identification of the observed coarse-grained entropy with substratum windowed entropy, or with GR's sector entropies (needed for a LINKED score on F-1 and F-3);
- a reason for the one-site macrostate class (needed for F-2 support that does not rest on that choice);
- Haar typicality as more than a posit.

## 12. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
|---|---|---|
| RECFORM-2 PLAN and EVIDENCE rev 1.2.1 (rev 1.2 at `45509b2a`) | All criteria and the rule | Support off `main`; a gap until they land with or before this report |
| RECFORM-1 rev 1 at `9ee5726e` | Preserved results, C-STAR, known answers | Support off `main`; a gap until it lands |
| #914 c.7278145390, c.7277927374, c.7278518855, c.7278823197; #1245 c.7276768866, c.7277618675 | Authority, D-1/D-2, D-3, requirements, Decision N, W3 guidance | Provenance of authority |
| Reviews at `92e6afbd`, `6d451cae`, `c00ec5bc`, `45509b2a` | Plan revisions | Provenance |
| Literature (EVIDENCE §4) | Context only; SF-1 (a) is derived here | External; provenance |

Records on `main` used as support:
- `papers/SM.md:296`, `:298`;
- `papers/Substratum.md:58`, `:399-411`;
- `papers/GR.md:779-783`;
- `book/ch18-beyond.md` §18.8 and `:326`;
- O-ACC2;
- BSM-1;
- MR-1 Lemma R.
