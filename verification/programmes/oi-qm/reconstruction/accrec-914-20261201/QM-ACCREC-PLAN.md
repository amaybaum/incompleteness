# O-ACC / O-REC successor under #914: write and hold of a record in Q from a passing carrier, plan (draft rev 1)

**Standing.**
- This is a draft for independent re-review and then the owner's freeze decision (§A.50 item 5). Rev 1 answers the review of rev 0 (REJECT, B1–B7, N1–N11); the disposition is in §14.
- Only drafting is authorized. No argument, evaluation, computation, Lean, manuscript, census or registry change is authorized, and no premise is adopted.
- Authorization for drafting: owner `amaybaum`, [#914 c.7307357374](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7307357374), 2026-12-01T09:53:30Z, quoted: "Proceed with the O-ACC/O-REC successor plan, including paper-only drafting and one independent review before my freeze decision." and "Minimize verification and procedural complexity. No manuscript changes, new verification machinery or experiments are authorized at this stage." Writer: Claude.
- Base: `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. Evidence and dependencies are in `QM-ACCREC-AUDIT.md` rev 1.
- **Three owner decisions are needed before freeze:** the method of Part B (OQ-3, primary), the #1032 boundary (OQ-4) and readiness as a posited hypothesis (OQ-2). See §12.

**Goal link (§A.47).** This plan serves the O-ACC row of #914 (High, provisional) and the O-REC row of the #914 dependency matrix (no planning row; audit F-2). Both block O-INS (High, owner-ranked). The unit decides three things, stated without an expected outcome:
1. whether an affine reversible rule can meet correlation and register attribution at the same tick;
2. whether copy-form rules with measure-class-preserving fibres can hold an exact current-slice record under a prior equivalent to product Haar;
3. whether, in Q under posited readiness, a carrier arriving from a fixed distance writes into a held block a record that meets DELIVER-1's (R) and is exactly readable after the carrier has left, at a fixed list of placements (DT⁺(R) in Q, which DELIVER-1 lists as open at q = 2^16).

The unit bears on BRIDGE-2's "record formation → perfect distinguishability" direction and on AOP-INTERFACE-2's C-a(sharp). It decides nothing about readiness sourcing, an executing read, repetition or quantum structure.

## 1. Question and why this form

**Question.** Can a reversible substratum rule, linear or nonlinear, form a persistent native measurement record under finite observation, meaning one retained tick of access and then a persistent record, without a quantum controller, a Born rule or an external measurement apparatus?

**Why this form** (audit §2):
- Every unit that required a native producer stopped at it. This unit names readiness as a posited hypothesis (H-RDY), books its cost, and leaves its sourcing to O-RDY and #866. It therefore cannot conclude "native" (D2). The best label available is `RR-AVAILABLE[H-RDY, H-BG]`, following owner K-16.
- DELIVER-1 finds held records meeting (R) attainable in U₂ from tuned patterns on pre-placed carriers; there, carriers do not approach the block; q = 2^16 is open. In Q, carriers travel and isolated memory holds (UNIV-1, UNIV-2). The untested step is a carrier arriving in Q and writing into a held block.
- A5-FEAS's RF test was void (audit §2). The definitions below read single ticks, not histories, and do not credit the second-order form's built-in memory.

**What a Q positive would add beyond DELIVER-1, and what it would not.**
- It would add a write by a carrier that travels to the block from a fixed distance, in the published rule at q = 2^16, at placements fixed before evaluation.
- It would not solve the preparation regress. The ready pattern is designed (NSC-3/NSC-5 exception), as DELIVER-1's tuned patterns are.
- The productivity test (§6) counts only the first point.

## 2. Definitions (fixed now)

**D1. Finite observation.**
- The observer reads one declared finite region W (I6), on its current slice x(t)\|_W, at each tick separately, over a finite horizon. H-cur is a declaration; quoting owner K-8 (`amaybaum`, 2026-11-02T01:36:29Z, #914 c.6566997020): "H-cur is **declared**, not native, for V and W".
- Excluded: two-slice reads (H-2s), histories, adaptive policies, settings, and any access outside W.
- A decoder is any function of one tick's W-slice. It may depend on the tick.
- Sources: `papers/Main.md` Lemma 1; O-ACC unit H3–H4.

**D2. Native.** The owner's D-07(a) (same comment), quoted: "Native previous-slice access requires a *derived physical readout/retention mechanism*, not simply the appearance of the previous slice in the update rule." "The physical first-tick obligation is O-RET." An effect is native only if all four hold:
- φ produces it with no access choice beyond I6 and H-cur;
- no operation outside φ is used (MR-1 §3.4);
- no probability rule is used;
- every initial condition it uses is physically sourced, with the regress ended as PREP-REGRESS-1's NSC-2 requires.

This unit cannot meet the last condition. Its positives carry the owner's ceiling label from K-16, quoted: "Sharp positives never exceed RR-AVAILABLE[H-sel] and cannot be promoted to SOURCED." Here H-sel = {H-RDY, H-BG}, so a positive is labelled `RR-AVAILABLE[H-RDY, H-BG]`.

**D3. Retained tick (RT).** With W and a probe bit b, RT holds at t iff b is exactly recoverable from x(t)\|_W alone and from x(t+1)\|_W alone (D1).
- Under H-2s, RT holds by the copy identity and is a convention (O-ACC audit §5).
- Under a prior equivalent to product Haar, RT fails for copy-form bijections whose fibres preserve its measure class, R_q among them (S-COPY).
- Under the atomic ready law of Part B, RT is tested inside D4. A positive gives RT at `RR-AVAILABLE[H-RDY, H-BG]`, not native RT.

**D4. Persistent record.** This reuses DELIVER-1's (R) and MR-1's R1–R5, specialized here; no new names are coined for them. The objects are the with-block runs for b ∈ {0, 1}, with b = 0 as the reference run, and the free runs, with the block replaced by background.
- **Difference set.** D(t) is the set of sites outside W ∪ block where the two with-block runs differ.
- **Contact times.**
  - First contact t_f is the first tick at which some site of D(t) is at lattice distance < 3 from W.
  - Last contact t_c is the last tick, up to the cap of §4, at which some site of D(t) is at distance < 3 from W.
  - The window is [t_w, t_w + T_h], with t_w = t_c + 1 and T_h = 24 (six periods of the frozen orbit).
- **(R), DELIVER-1.** For every t < t_f, the block's slices agree between the with-block runs.
- **R1, MR-1.** x(t)\|_W differs between the with-block runs at some tick of the window.
- **R2, MR-1, narrowed.** x(t)\|_W differs at every tick of the window, and the difference includes at least one block site. MR-1 quantifies over every policy in Acc that does not act on the record's support. Here only free evolution is used: this is the narrowing.
- **Departure.** D(t) stays at distance ≥ 3 from W throughout the window.
- **DS (distinct sub-state; OQ-1).** At every tick of the window, the free-run W-slices agree between the two values of b.
  - In Part B, DS holds automatically while the line stays ternary, by Lemma 2.2, because W excludes the line. (R) also holds automatically in Part B: by the causal shield, no site of W can differ between the runs before some site of D comes within distance 1 of W. Neither discriminates in Part B.
  - The discriminating clauses in Part B are R1, R2 with a block site, and Departure; together they exclude a carrier trapped next to W.
- **R3-I6.** R2 is read from the current W-slice. The executing-read form, R3-exec, stays with O-INS.
- **R4.** The number of single sites of W at which the runs differ at every tick of the window.
- **R5.** All runs are reported at every tick.
- **Untailored.** Every datum is fixed by §4 before evaluation; nothing is chosen afterward. This reconciles O-REC's undefined term (audit F-1) with NSC-3/NSC-4 and owner K-16.

**Causal shield.** The rule has range 1 (`papers/Main.md:370`). A site at time T depends on the time-0 slice on B_T and the time-(−1) slice on B_{T−1} (UNIV-1 Node 4). The ball evaluated covers W's dependence cone up to the horizon. The exterior law is unrestricted.

## 3. Hypotheses (named; status)

| ID | Statement | Status |
| --- | --- | --- |
| H-R | The update is R_q, x(t+1) = ⌊(Σ_nn x(t) + 1)/3⌋ − x(t−1) mod q, on representatives 0…q−1, with q = 2^16 and d = 3 (`papers/SM.md:294`) | An existing admissible branch: A5 is a named conditional assumption, `papers/Substratum.md:100`. Not adopted |
| H-BG | Background c = 2^15 on the evaluation ball | Posited. Motivation: c = q/2 is the only background on record about which R_q has a wave-like lift, and about 0 the vacuum is explosive (UNIV-1). Provenance caveat: c was chosen in A5-PHYS knowing UNIV-1's outcome |
| H-RDY | A pre-laid W2 wire with the two-site block defined in §4 placed beside it at the §4 placements: a **designed junction pattern** | Posited (NSC-3/NSC-5 exception). Neither this block nor its junctions with a wire were verified by UNIV-1, which verified isolated memory only (E3). UNIV-1 S2: 308 of 324 bridges next to W2 wires disturbed them. Readiness is checked per placement (§4). Pin cost: 16 bits per pinned site-slice (UNIV-1 Node 4; PREP-REGRESS-1). Sourcing open (O-RDY, #866) |
| H-LIN | Comparison: every affine bijection φ(z) = Mz + β on a product of finite abelian groups. Instance E1*: E1 with d = 3, q = 2^16, α = 3⁻¹ mod 2^16 (A5-FEAS's matched control) | Existing branch (`papers/SM.md:296,298`) |
| H-EQ | A prior equivalent to product Haar | Hypothesis of O-P2G D2 |

**Motivation for R_q (§A.29).**
- SM named R_q before this unit, as the rounding nonlinearity of a finite-alphabet discretization ("way out (i)", `papers/SM.md:294`). Nothing in that motivation concerns records.
- A5-PHYS §5.4's leading-order description is context only. Under MS3, the mirror flag on a wave form inherited from the linear rule by construction, A5-PHYS says the member "does not count" for D3.
- The unit introduces no rule, varies no parameter and searches nothing.
- Disclosure: the undisturbed block's period-4 orbit follows from the rule (G(s) = 0 for \|s\| ≤ 1) and is checked by K2; isolated memory is already known (UNIV-1 E3).

## 4. Statements and fixed data

**Part A: class-level paper statements.** Each is stated in one direction only (§A.34). The names avoid the posit A1 and O-ACC2's laws A1–A3.

| ID | Statement | Layer | Provenance |
| --- | --- | --- | --- |
| S-AFF | For every affine bijection φ and all b, r, p_0, p_1, t: φ^t(b+r+p_1) − φ^t(b+r+p_0) = φ^t(b+p_1) − φ^t(b+p_0). Hence for any W, at any tick, R1's difference on W (with register) and DS (no difference in the free run) cannot both hold. So an affine rule has no tick that meets both R1 and DS. The converse is not claimed | [P-here], exact algebra | Superposition; COMP-2 CK1 (off `main`, provenance) |
| S-COPY | R_q is a standard Borel copy-form bijection whose fibres u ↦ R(v) − u are Haar-preserving bijections. For copy-form bijections with fibres preserving the measure class of product Haar, under a prior equivalent to product Haar, O-P2G D1–D2 give the following, R_q included: no nontrivial function is exactly recovered from current-slice readouts at two consecutive ticks. Hence RT and exact R2 fail under such priors. One direction | [P-here] hypothesis check, resting on [P-main] O-P2G, which is preserved with model review only; independent verification is outstanding (§A.46 item 7) | O-P2G D3 covers K1, rule h and the SM ring, not R_q |
| S-THR | In RZ (UNIV-1 Lemma 2.1, one direction; values within the window), y(t+1) = G(s(t)) − y(t−1), with G(s) = 0 iff \|s\| ≤ 1. Take two runs that agree at a site through t. They can differ there at t+1 only if one run has \|s\| ≥ 2 at t. With all values ternary, that needs two nonzero neighbours of the same sign, so a write needs a coincidence. A block site whose only nonzero neighbour is one wire site with \|y\| ≤ 1 is never written | [P-here] from [W] UNIV-1 | COMP-2 Stage 2 (off `main`) states the same threshold mechanism. Disclosed: its proof is known now, it constrains which placements are non-trivial, and it is not an informative output |

**Part B: data table D (fixed at freeze; no search).**
- **Wire.** One W2 wire along ℓ = ℤe₁ (e₂ = e₃ = 0). Background and signal window are copied verbatim from UNIV-1 §3 (W2 row) into the frozen plan.
- **Phase convention.** At t₀ the wire's two slices are exactly UNIV-1's written W2 background: the previous slice nonzero on odd sites, the current slice on even sites.
- **Signal.**
  - The signal window sits so that its nearest site to the block is at e₁ = −8 at t₀, matching UNIV-2's input distance 8.
  - It is oriented to travel toward +e₁. If UNIV-1's window travels toward −e₁, its mirror image is used (UNIV-1: "The mirror image moves by −2").
  - Probe: b = 1 if the signal is present, b = 0 if absent.
- **Block.**
  - Defined here, not copied from UNIV-1 (UNIV-1's "(−1,1)/(0,0)" in E3 is a staggered line, a different configuration). Two adjacent sites, (0,δ,0) and (1,δ,0). State k = 0: previous slice (−1, +1), current slice (0, 0), on those two sites in that order; all other off-line sites at c.
  - On background c each block site has \|s\| ≤ 1, so by the rule (G(s) = 0 for \|s\| ≤ 1) each site runs (a,b) → (b,−a): a period-4 orbit, checked by K2. State k ∈ {0,1,2,3} is the k-th iterate of state 0 under this orbit.
- **Placements.** δ ∈ {1, 2} × k ∈ {0,1,2,3}: 8 placements, all reported.
- **W.** The block sites and their nearest neighbours, excluding the sites of ℓ.
- **Runs.**
  - Per placement: the with-block runs b = 0 and b = 1.
  - Shared by all placements: the free runs b = 0 and b = 1, which also serve as calibration K1.
  - Isolated block orbit: K2.
  - Total: 16 + 2 + 1 runs.
- **Contact cap.** t_c ≤ t₀ + 72. The free signal's trailing edge reaches distance ≥ 3 from W after at most about 16 sites at speed 1/3, about 48 ticks (UNIV-2 K0). The margin is 24 ticks. The horizon is t₀ + 97.
- **Deviation budget.** This applies only if OQ-3 selects hand evaluation. At any tick, at most 40 sites may deviate from the b = 0 reference run, with values within \|y\| ≤ 4 and within Lemma 2.1's window. Exceeding the budget gives UNDETERMINED with the step named. Under the exact-check option of OQ-3 there is no budget beyond Lemma 2.1's window.

**Readiness precondition (per placement; Part B only, since the toys have no period-4 orbit).** In the b = 0 with-block run, through the horizon:
- the block follows its isolated period-4 orbit;
- ℓ follows the undisturbed W2 background;
- every other site stays at c.

The b = 0 run carries no probe, so its joint state is period 4 if the reference holds for 4 ticks; checking 4 ticks decides the precondition. A placement that fails it is **NOT-READY** and is not scored.

**Expected readiness (disclosed).** The reviewer's hand check under these conventions (wire current slice −1 at site 0, previous slice −1 at site 1) gives:
- δ = 1: all four phases probably NOT-READY. For k = 0 and 1 a block site reaches \|s\| = 2. For k = 2 the site (−1,1,0) reaches s = −2. For k = 3 the site (2,1,0) reaches s = 2.
- δ = 2: k = 0 and 1 READY; k = 2 and 3 NOT-READY, at the intermediate sites (0,1,0) and (1,1,0).

So Part B probably scores two placements, and ROBUST would need both. The placements are not changed: they were fixed without knowledge of any write outcome, and readiness does not depend on the probe. Any later change would have to be declared as a choice made knowing readiness (OQ-2, OQ-3).

**Per-placement labels** (first match):
- NOT-READY.
- UNDETERMINED: hand budget only.
- CARRIER-RETAINED: some site of D(t₀+72) is within distance < 3 of W, or Departure fails in the window.
- WRITE-HOLD: (R), R1, R2 with a block site, Departure and DS.
- WRITE-TRANSIENT: (R), Departure, DS and R1 hold, but R2 fails.
- NO-WRITE: the W-slices agree throughout the window.
- Flag DESTRUCTIVE: in the b = 1 run the block leaves its period-4 orbit.
- The with-block run's ℓ-state after t_c is reported, whether the line returns to N(t) or carries a residue.

**Part B comparison.** Under E1*, S-AFF gives no tick meeting R1 and DS together, at every placement. No evaluation is run.

## 5. Controls

Every known answer comes from direct substitution or from a record on `main`, not from the statement under test. If any scientific control fails, the unit is VOID.

**Scientific controls.**

| ID | Object | Known answer |
| --- | --- | --- |
| K1 | Calibration: free run b = 1 (no block), through the horizon | It reproduces UNIV-2 K0 / UNIV-1 E2: a defect on ≤ 3 sites, moving 2 sites per 6 ticks, with ℓ in phase N(t) behind it. Any mismatch means the evaluation is wrong |
| K2 | Calibration: the block (§4) alone on background c, 4 ticks | Each block site runs (a,b) → (b,−a) → (−a,−b) → (−b,a), with neighbours at c, by substitution in the rule (G(s) = 0 for \|s\| ≤ 1) |
| C-PASS | Designed latch (non-native toy, first order). A lane ℤ → {0,1} shifts right. A cell r ∈ {0,1,2} sits at distance 1 from lane site 0, so the toy distance from lane site k to r is \|k\|+1, with r′ = r ⊕ lane(0) if r ≤ 1 and r′ = r otherwise. Probe: lane(−3) = b at t₀. Block r = 0; free run r = 2; W = {r} | D(t) is the lane bit. Contact (distance < 3) holds at t₀+2…t₀+4, so t_w = t₀+5. r = b from t₀+4 on, (R) holds and DS holds: **WRITE-HOLD** |
| C-TRANS | Designed leaky register (toy). As C-PASS, but the register is two cells (r, u), with u outside W, updated by r′ = u and u′ = r ⊕ lane(0) when both are ≤ 1, and fixed otherwise. Block = {r, u}, with r = u = 0; free run r = u = 2; W = {r}. Because u is a block cell it is not in D(t) | u = b at t₀+4, then r = b at t₀+5, r = 0 at t₀+6, alternating. R1 holds at t_w = t₀+5; R2 fails at t₀+6: **WRITE-TRANSIENT**. This control fails on R2 alone |
| C-NULL | Uncoupled cell (toy): as C-PASS with r′ = r always | **NO-WRITE** |

C-PASS and C-TRANS are bijective: for a fixed lane, each acts as a permutation on the register cells.

**Procedural checks** (rule application; these cannot fail scientifically and do not count as controls):
- P1: only current-slice reads are used (D1). For example, a two-slice read in C-TRANS would credit t₀+6 and must not be used.
- P2: no decoder receives b or anything outside W.
- P3: the causal-shield radius arithmetic for the horizon.
- P4: Lemma 2.1's window is maintained at every evaluated tick.

## 6. Decision rule (fixed now; first match)

**Part A.** Each of S-AFF, S-COPY and S-THR is VERIFIED (complete [P-here] proof, with every external item stated), REFUTED (an instance meeting every hypothesis) or GAP (the step named). S-COPY's verdict always carries O-P2G's status: model review only, independent verification outstanding.

**Part B headline:**
1. **VOID** if K1, K2, C-PASS, C-TRANS or C-NULL does not return its known answer.
2. **RECORD at RR-AVAILABLE[H-RDY, H-BG]** if at least one placement is WRITE-HOLD.
   - ROBUST if, at some δ, at least two READY phases are WRITE-HOLD. FRAGILE otherwise. ROBUST is unavailable at a δ with fewer than two READY phases.
   - Each WRITE-HOLD placement is also labelled STATE-CHANGE or DESTRUCTIVE.
   - Text: "Under H-R, H-BG (c = 2^15; chosen knowing UNIV-1's outcome) and H-RDY (a designed junction pattern not verified by UNIV-1; pin cost 16 bits per site-slice), a W2 signal arriving from distance 8 writes into the ready block a difference that meets DELIVER-1's (R) and is exactly readable from W's current slice, at a block site, at every tick for 24 ticks after the signal has left W, at placements [list]. This holds at RR-AVAILABLE[H-RDY, H-BG] and cannot be promoted to SOURCED. A5-PHYS's MS3 flag applies to R_q's wave form. Readiness sourcing, an executing read, repetition and any quantum structure are not supplied."
3. **NOT-READY-ALL** if every placement is NOT-READY. Text: "The designed junction pattern is not ready at any listed placement; no write is tested."
4. **NEGATIVE-SCOPED** if every READY placement is decided and none is WRITE-HOLD. Text: "No ready listed placement gives a persistent record in Q at c. This is a negative for the listed data only; it is not an obstruction for R_q or for nonlinear rules."
5. **INCONCLUSIVE** otherwise, naming each UNDETERMINED step.

**Answer to §1, generated from the verdicts:**
- "[S-AFF: No affine rule has a tick at which correlation on W and register attribution hold together.]"
- "[S-COPY: Copy-form bijections with measure-class-preserving fibres, R_q included, hold no exact current-slice record at two consecutive ticks under a prior equivalent to product Haar; this rests on O-P2G, which has model review only.]"
- "[Part B text.]"

Each bracket is printed only if its component is VERIFIED or decided. Otherwise the component's status is printed instead.

**What counts as failure:**
- **Of the method:** VOID.
- **Of the ready pattern:** NOT-READY-ALL.
- **Of the tested mechanism:** NEGATIVE-SCOPED, or only WRITE-TRANSIENT or CARRIER-RETAINED. Either is recorded with the same care as a positive (§A.29); neither is a no-go.
- **Of a statement:** REFUTED.

No outcome moves O-ACC or O-REC to passed.

**Productivity test (§A.31).** The unit counts as a gem iff it gives either of the following:
- a RECORD (ROBUST or FRAGILE) with a travelling carrier in Q at placements fixed before evaluation, which goes beyond DELIVER-1's finding in U₂ (tuned patterns, pre-placed carriers);
- a proved obstruction for a stated class beyond S-AFF, which is superposition and so ELABORATING.

Otherwise the result is a recorded non-gem.

**Pressure test (§A.31), for any WRITE-HOLD:**
- (a) (R) holds: the difference was not present before contact.
- (b) DESTRUCTIVE is flagged.
- (c) ROBUST or FRAGILE over READY phases.
- (d) Departure holds through the window, inside the ball.
- (e) MS3 and the provenance of the background.
- (f) The ready pattern is a pin, so the record is attainable from a designed pattern. Report its pin cost against PREP-REGRESS-1's budget.
- (g) The ℓ residue is not carrying the difference: R2 needs a block site.

## 7. Internal consequences (stated before results)

These are consequences internal to the model, not externally checkable predictions (§A.29).
- From S-THR: in Q at amplitude 1, a write needs a coincidence at the written site.
- From a RECORD: the W-readout separates the branches with certainty under H-RDY and H-BG. This is reported to AOP-INTERFACE-2 C-a(sharp) and BRIDGE-2 open question 3 (R5′) as a conditional input, not a closure.
- From MR-1's Lemma R: each record consumes one ready block, and re-arming the block exports the record's information.

No externally checkable consequence is claimed. The approved O-ACC unit's item 5 asked for one. This unit offers none, and that is open.

## 8. Invariant → checkpoint (§A.41)

| Invariant | Checkpoint |
| --- | --- |
| Data fixed as frozen | The wire is copied verbatim from UNIV-1 §3, and the block is defined explicitly in §4; the offset (8), phase convention, placements and cap are fixed; the reviewer checks them |
| The evaluation reproduces known evolutions | K1, K2 |
| Persistence can fail on its own | C-TRANS returns WRITE-TRANSIENT |
| The criteria can pass and can fail | C-PASS, C-TRANS, C-NULL |
| Readiness is not assumed | Readiness precondition; NOT-READY placements not scored |
| No tuning | All 8 placements reported; none added |
| Off-`main` content not used as a premise | Re-derived or omitted; the report carries a §A.42 item 8 table |
| Method as decided by the owner | OQ-3 recorded in the frozen plan |

## 9. Deliverables, stop and review

- **One report.** It contains S-AFF, S-COPY and S-THR; the 19 runs, with W-slices and deviation sets tick by tick through the horizon (or, under the exact option, their replay-matched outputs); labels; K1, K2 and the toys; the decision; the pressure test; what is not established; the §A.42 item 8 table; and the verification status (§A.46 item 4). Length about 12 pages.
- **Stop** at the first of: every component scored; VOID; a step needing a premise outside §3; the budget exhausted.
- **No widening.** No second family, rule or carrier is added without an owner decision.
- **Review.** Independent re-review of this plan before freeze, and an independent result review of the report. Landing and merge are separate owner decisions.
- **Planning outputs.** These are candidates for the owner's maintenance; none is made by the unit:
  - updates to the O-ACC row and an O-REC row (audit F-2);
  - notes to #1032, #866, #1062 and #1211.

## 10. Coordination, and the #1032 mapping

**#1032 (O-RET).** Codex is the coordination owner for "physical record write/retention/readout". D-07(a) says "The physical first-tick obligation is O-RET", and the matrix makes O-REC depend on O-RET for R2. Part B is a candidate retention mechanism in #1032's sense. Against #1032's stated requirements:

| #1032 item | Part B |
| --- | --- |
| 1 Physical rule, not access by declaration | The rule is fixed. W and H-cur are declared (K-8). The register is a configuration of the same field |
| 2 At least two independently available incoming carrier preparations | **Not met.** Part B compares signal against no signal, and neither preparation is independently available |
| 3 Full joint prior with its physical source | **Not met.** The prior is the posited pin H-RDY ∧ H-BG, with its cost booked. At best #1032's label CONDITIONAL (route II-type) |
| 4 Actual record versus passing field; window and budget | Addressed by (R), Departure, the block-site requirement in R2, and T_h |
| 5 No circularity | No observer, instrument, algebra or Born rule is assumed. The ready reservoir is assumed (H-RDY), so it is not generated |
| Countercontrol (a) H-2s copy | Excluded by D1 (P1) |
| (b) Static declarative decoder | The decoder is any function of W's current slice. W is declared, and that is not removed |
| (c) Quiet background imported through the prior | **This is H-BG itself.** Part B does not pass (c); it is conditional on it |
| (d) Pre-fixed moving readout | Not used: W is fixed |
| (e) Passive wake | Excluded by Departure and the block-site requirement |
| (f) Conditioning making the carrier indistinguishable | No conditioning is used |

Whether Part B runs under #914 (Claude) or under #1032 (Codex coordination) is OQ-4, an owner decision required before freeze. Either way the plan does not reopen NRR-1, O5, the classical-retention lead or cross-read coherence.

**Other boundaries.**
- Approximate LIFT (Codex QM): no real-wave lift and no q = 2 product-Haar instance.
- #1694 (Claude, parallel): no shared files.
- #1049, #873, #1220, #1556, UNIV-1/UNIV-2, DELIVER-1: no rule selection, energy, universality, turn, gate or confinement work. Their data and definitions are fixed inputs.

## 11. Non-goals

- Sourcing readiness, the wire or the block (O-RDY, #866, PREP-REGRESS-1's regress).
- An executing read (R3-exec), settings (O-SET), and repetition or re-arming (Lemma R).
- Noncommuting instruments, Born statistics, interference, composites and Bell structure.
- Adopting R_q, H-BG or H-RDY as framework premises (§A.29, §A.50 item 6).
- Other rules, backgrounds or registers, W1, and statistical laws.
- Manuscript, Lean, registry or census changes.

## 12. Owner questions

- **OQ-3 (primary; decide before freeze): method of Part B.**
  - Part B is a deterministic evaluation of 19 trajectories on a three-dimensional ball over about 100 ticks.
  - The owner must classify it under c.7307357374 ("No … experiments are authorized at this stage"). The earlier O-ACC authorization also barred "simulation".
  - Expected yield of Part B in any option: probably two scored placements (§4, expected readiness).
  - Option (i), hand evaluation under the deviation budget. Yield: Part A, plus Part B verdicts for the scored placements. Cost: about 19 runs × about 97 ticks by hand, with error risk; a reviewer can confirm it only by recomputing; no deterministic replay (§A.42 item 1).
  - Option (ii), a small exact integer check with replay, as UNIV-1 and UNIV-2 used. Yield: the same verdicts, replay-matched; the Code Review Rules prefer an exact check where one is available. Cost: the script is new verification machinery, which c.7307357374 excludes at this stage, so it needs its own owner authorization before it is written.
  - Option (iii), Part A only now, Part B held. Yield: S-AFF (ELABORATING), the S-COPY instance check and the disclosed S-THR, so probably a recorded non-gem. Cost: the write question stays open.
  - This plan does not decide the question.
- **OQ-4 (decide before freeze): the #1032 boundary.** Run Part B under #914 with Claude as writer, route it to #1032, or run it jointly. Part B meets neither #1032's requirement 2 nor its requirement 3, and is conditional on countercontrol (c) (§10). #1032's relevant row reads "blocked: native physical source" under a source-first scope, with Codex as coordination owner. Routing Part B there would place it behind that blocker unless the owner lifts it for this unit.
- **OQ-2: readiness as a posited hypothesis.**
  - H-RDY departs from the hard stop in item 4 of #914 c.6941836991, which was specific to that unit, and from #1032's source-first scope.
  - It is introduced under §A.29 "introduce, then challenge".
  - Challenge path:
    - satisfiability: does any listed placement meet the readiness precondition? Probably two do (§4);
    - necessity: is a write possible without a pinned ready block? This unit does not test it;
    - eliminability: would a sourced ready law from O-RDY replace the pin?
    - cost against PREP-REGRESS-1's budget.
- **OQ-1:** accept DS, the configuration-level reading of "distinct sub-state", together with the block-site requirement in R2?
- **OQ-5:** confirm that S-THR is reported as fixed in advance.
- **OQ-6:** update the planning block (audit F-2)?

## 13. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
| --- | --- | --- |
| #914 c.7307357374, c.6566997020 (D-07(a), K-8, K-16), c.6941836991 (relay) | Authorization; D1–D3; OQ-2 | Provenance (owner records), quoted with author and time |
| #914 c.6563978459, c.6563412926, c.6563413141; #1032 body | O-ACC and O-REC definitions; §10 mapping | Provenance. The audit's finite fact is on `main` as O-ACC2 S1⇐ and O-P2G D5 |
| COMP-2 `0cb7eab1`, STRING-2 `0f882924` | Provenance for S-AFF and S-THR; context | Provenance only; both statements are proved in the report |

## 14. Review disposition (review of rev 0: REJECT)

| Finding | Change |
| --- | --- |
| B1 window unreachable; C5 VOID | t_w = t_c + 1, with t_c the last contact tick (§2 D4). The toys get an explicit distance; C-PASS's known answer is recomputed (t_w = t₀+5) |
| B2 budget forces UNDETERMINED; free offset | Deviations are counted from the b = 0 reference run. Offset fixed at 8 (UNIV-2). The cap is derived from K0 with a margin (t_c ≤ t₀+72, horizon t₀+97). The budget applies only to hand evaluation (OQ-3) |
| B3 H-RDY misdescribed; unready phases | H-RDY restated as a designed junction pattern not verified by UNIV-1 (S2 cited). Phase convention fixed. Readiness precondition and NOT-READY added. ROBUST defined over READY phases only. NOT-READY-ALL added to the headline |
| B4 no persistence-failing control; no calibration | C-TRANS fails on R2 alone. K1 (UNIV-2 K0 / UNIV-1 E2) and K2 (UNIV-1 E3) added. Old C1, C3 and C4 dropped; C7–C9 relabelled procedural P1–P4; C-NULL added |
| B5 "native" departs from D-07(a), K-16; (R) re-created | D2 now requires sourced initial conditions. The positive label is `RR-AVAILABLE[H-RDY, H-BG]`. "Native-conditional" and the native RT claim are removed. DELIVER-1's (R) and NSC-1..7 are reused by name. §1 states what a Q positive adds beyond DELIVER-1. PREP-REGRESS-1 and the pin cost are cited (audit §2–§3) |
| B6 #1032 boundary understated | D-07(a)'s O-RET sentence quoted. §10 maps requirements 1–5 and countercontrols (a)–(f); (c) is H-BG. OQ-4 is now a decision required before freeze. Audit §4 updated |
| B7 verdict text stronger than proof | S-COPY narrowed to measure-class-preserving fibres under a prior equivalent to product Haar, R_q included, one direction, carrying O-P2G's model-review-only status. D3 narrowed to match. S-AFF, its bracket and the comparison now read "R1 and DS cannot both hold" |
| N1 MS3 attribution | MS3 is attributed to the wave form, with "does not count" (D3). The background caveat is stated separately; H-BG motivation given as the only background with a wave-like lift. Both carried into the RECORD text |
| N2 DS non-discriminating in Part B | Disclosed. R2 now needs a block site; Departure and CARRIER-RETAINED added; the ℓ residue is reported |
| N3 consequences internal | §7 relabelled as internal consequences. The missing external consequence is stated as open |
| N4 S-THR provenance and hypothesis | COMP-2 Stage 2 cited as provenance; the \|y\| ≤ 1 and ternary hypotheses stated |
| N5 audit hygiene | A5-FEAS TV scoped to q = 4, t ≤ 6. Substratum paths corrected. Legend gains [S], [W], [P]. Typo fixed. "Correction to the brief" reworded as a scope note. UNIV-1 S2 and Node 4 cited |
| N6 identifier collision | Part A renamed S-AFF, S-COPY, S-THR; O-ACC2's laws named as "O-ACC2's A1–A3" in the audit |
| N7 O-REC tier | Stated as a matrix row with no planning tier (Goal link; audit §1.2) |
| N8 quoting rulings | D-07(a), K-8 and K-16 quoted with author and time. c.6941836991 noted as a relay |
| N9 R2 narrowed | The narrowing to free evolution is stated in D4 |
| N10 introduce, then challenge | OQ-2 names the departed rulings and the challenge path |
| N11 R4 | Defined over single sites |
| Review §3 item 5 flag | OQ-3 is now the primary owner question on method, with three options. Not decided here |
| RN1 block not UNIV-1's object | The block is defined explicitly in §4 (two adjacent sites, both slices). Its orbit is cited to the rule and checked by K2. "UNIV-1's two-site memory block" is dropped from H-RDY and the data table; only the wire is copied verbatim |
| RN2 readiness disclosure | Replaced by the reviewer's corrected expectation: δ = 1 all NOT-READY, δ = 2 k = 0–1 READY. Probably two placements are scored. Placements unchanged. Noted in OQ-2 and OQ-3 |
| RN3 wording | "Some site of D(t) is at distance < 3 from W" for t_f and t_c. CARRIER-RETAINED reworded to D(t₀+72) or failed Departure. C-TRANS states block = {r, u}. Readiness precondition marked Part B only, and decidable in 4 ticks |
| RN4 (R) automatic in Part B | Stated in D4, with DS. The discriminating clauses are named as R1, R2 with a block site, and Departure |
| RN5 overstatements | "Untuned" replaced by "fixed before evaluation" (§1, productivity test). The DELIVER-1 statement narrowed to U₂, tuned patterns, pre-placed carriers, q = 2^16 open, in plan §1 and audit §2 item 4 |
| RN6 owner questions | OQ-3 gives each option its yield and cost, including that the exact script is new verification machinery needing its own authorization, and the two-placement expectation. OQ-4 adds #1032's "blocked: native physical source" row. OQ-2's "necessity" split into satisfiability and necessity |
