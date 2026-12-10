# Structural form of the hull bound: antipodal refocusing windows for exterior loaders on the F_q ring

**Goal link (§A.47).** #914 (OI–QM reconstruction), through the shared stop of the loading,
Born-selection and kinematics lanes: preparation of the load-dependent launch resource
(`OSR/NATIVE-COMMON-LOADING-NEXT-RESULT.md`, *Physical sourcing decision*). The work decides whether
the hull bound of the native preparation-transport result follows, at every horizon, from structural
properties of the pinned update (the half-turn refocusing, light-cone reach and the scored rows), so
that it constrains every embedded preparer outside the donor hull by a stated rule of footprint and
delay; or whether it is an arithmetic property of this field, which then constrains nothing beyond the
computed instance. It does not decide whether any physical producer exists.

**Accountable Issues.** #866 (native preparation/request source row), #914 (reconstruction),
#1794 (OI-OBS-FOUND: preparation capabilities of ordinary subsystems). Execution needs an
independent plan review and a separate owner execution decision; this plan authorizes nothing
(§A.45 rule 3).

Paths: `OSR = verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209`.
The predecessor plan is preregistered at `7a3dfe24` on `research/native-preparation-transport-866-20261210`
(PR #1864). Its result and result review (ACCEPT WITH CHANGES, record edits only) are committed on
that branch at `7d67ac5d55cd9245ded16881ed4413d15219d3ed`:
`OSR/NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT.md` (SHA-256
`3c5a58375607c80aa50a6e8db8c555ef7ffc2353058f165b060a97e46442c936`) and `-RESULT-REVIEW.md`
(SHA-256 `e0f43d2e1d14f93802effa71faaf562f64198f6a6ba2515b555717934f160317`); table digest
`d63659d5…b11b`. Neither is on `main`; this plan's citations of them are support off `main` until the
predecessor lands (§A.42 item 8), and stop S3 covers any change before execution.

## 1. Question

Setting exactly as in `NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT.md` (ring Z/32, `M(p,c) = (c, Ac − p)`,
`A = E + E⁻¹`, the reviewed `u_0(d,k)`, the twelve scored rows `ρ_{j,s}` with kernel `K`, the loading
test (★) `(0, e_i) ∈ M^T V_R + (K ⊕ 0)` for all `i ∈ J`). For `a ∈ {0, …, 15}` let `R_{>a}` be all
cells (both slices) at sites of circular distance `> a` from 0; `R_{>9} = R_out`.

**Q (primary, q = 3).** Is there a paper proof, uniform in the horizon `T`, of the exact pass set of
(★) for `R_{>a}`, `5 ≤ a ≤ 9`, whose `a = 9` case is the hull bound (empty pass set), built from
(i) the half-turn identity `M^{qL/2} = E^{L/2}` on both slices, (ii) light-cone reach of the
propagator `Q_t` and (iii) the scored rows; or does the pass set of some `R_{>a}` resist every
argument from (i)–(iii), so that the hull bound rests on certificates alone?

**Q′ (secondary, comparator fields).** The same rank test, with the same ring, layout, `u_0`,
loads and rows (all defined by integer formulas), read over `F_q` for the odd primes
`q ∈ {5, 7, 11, 13, 17}`. Does the structural statement of Q, with `qL/2` in place of 48, hold for
each? These fields are mathematical comparators, not alternative substrata; the pinned update stays
`q = 3`.

**Why this is the highest-yield successor.** The predecessor leaves exactly one open item inside its
own scope: a horizon-uniform structural explanation (`…-RESULT.md`, *Structural reading*; review
finding 8 makes clear coverage of all `T` is already exact by `M^96 = I`, and what is open is the
explanation). Its two other open directions are not discovery questions on this ring (§3, finding
F1–F2). The structural question has high instrumental yield (§A.31 trigger 3): every native
preparation candidate in the loading, Born-selection and kinematics lanes must meet the same
localization constraint, and a rule stated in terms of footprint radius and delay replaces a
per-instance certificate table with a stated rule for lanes that share this exact interface (ring,
layout, `u_0`, loads, rows; §8). If the bound is instead arithmetic, the structural reading of the
lane's negative fails, and that is equally decisive for planning.

**Productivity test (§A.31, fixed in advance).** At `q = 3` every horizon and every `R_{>a}` is
decidable by exhaustive computation, so a `q = 3`-only structural proof is an explanation. The
result is a gem only if the frozen statement is proved (a) uniformly in odd `q` for at least the
near-cone and near-antipode regimes, or (b) for the middle regime. Otherwise it is recorded as
ELABORATING or CONFIRMING, whatever the verdict line.

**Scoping disclosure.** While drafting, the plan author ran unreviewed scratch rank tests (not on the
repository, no certificates, no independent checker; not evidence). The complete list of
invocations, each computing only full passes (all eight loads) unless stated:
- `probe.py`, `q = 3`: rank of rows, `dim K`; Krylov span of `V_{R_out}`; `R_out` per-load string at
  `T = 20`; two-time `R_out` search over `T_1 ≤ 48`, `T_2 ≤ T_1 + 48` (stopped at the first pass, `(4, 20)`).
- `probe2.py`, `q = 3`: minimal intrusion of `H`-cells into `R_out` at `T ∈ {1, 7, 20, 30, 48}`; killed
  before any output. Treated as seen for those `(q = 3, T)`.
- `probe3.py`, `q ∈ {3, 5, 7}`: order of `M`; full-pass sets of `R_out` and `R^J_1` over one period.
- `probe4.py`, `q ∈ {3, 5}`: order; full-pass sets of `R_{>a}`, `a ∈ {8, 7, 6, 5, 3}`.
- `probe5.py`, `q = 11`: order; full-pass sets of `R_{>a}`, `a ∈ {9, 8, 7, 5, 4}`.

No case with `q ∈ {13, 17}` was run, and no per-load string was computed outside `probe.py`. Every
`(q, a)` named above is treated as seen. They reproduced the predecessor's
`R_out` and `R^J_1` verdicts at `q = 3` (order 96, no pass) and showed: over `q ∈ {5, 7, 11}` the order of
`M` is `qL` and `R_out` has no pass; at `q = 3` the pass sets of `R_{>8}, R_{>7}, R_{>6}, R_{>5}` are
`{49,50}`, `{48–51}`, `{47–52}`, `{46–53}`, and at `q = 5, 11` the same windows sit around
`qL/2 = 80, 176`; for `a ≤ 4` an additional family with period 32 appears (`a = 3`, `q = 3`:
14–17, 20–23, 78–81, besides 44–55). The suggested pattern, a window
`qL/2 + [1 − (8 − a), 2 + (8 − a)]` that is empty at `a = 9`, is a conjecture to be derived or refuted, not an
input. Because these numbers are known, §6 rests the verdict on holdout cases not run in scratch.

## 2. Reduction (re-derived by the executor; reused unchanged)

The predecessor's reduction is reused: admissible launch pairs `{(a, u_0(d,k)) : a ∈ K}`; (★) is
necessary for any preparation, nonlinear in `d` included, whose load-dependent part lies in `R` at one
time `−T` and which then evolves under `M` alone; sufficiency by linearity; failure certificates
`(y, λ, i)`. Over `F_q` the same derivation holds verbatim: it uses only linearity, invertibility of
`M`, the closed-form identity `u_0(d,k) − u_0(0,k) = Σ d_i e_i` and the finite-cone formula
`u_t = Q_t c − Q_{t−1} p`, all field-independent. The executor re-derives this for general odd `q`
(CP-R) before any test.

## 3. Prior results and what is ruled out

- `NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT.md` (PR #1864, uncommitted at drafting): NEGATIVE
  (hull-bound) at every horizon, 720 certificates; ablation: rows cause the failure at the 36 C5
  horizons, the exact `u_0` at the other 60; structural facts `M^48 = E^16`, symplecticity,
  light-cone certificate only at `T ∈ {1, 46–49, 94–96}`. Not reopened; its table is the postdiction
  target.
- `OSR/NATIVE-COMMON-LOADING-NEXT-RESULT.md`: four lag cells, sharp at `T = 1`. Not reopened.
- `OSR/COMMON-F3-INTERFACE-NEXT-RESULT.md`: finite-cone formula, reference pairs. Reused.
- `verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/RESULT.md` and
  `lean/MeasMove.lean` (on `main`): kernel theorems for every additive second-order update —
  `region_holds_iff`, `least_region` (least region holding a pair = propagator support), and on the
  ring with even `L`, odd `q > 1`: `half_turn_back`, `supp_period`, `MM6_ring` (light cone, whole
  ring, antipodal cone), `MM6_whole_ring`. These are the recording-direction statements whose
  loading-direction analogue Q asks for. Ingredient (i) is `ring_half_turn` (R3-2,
  `verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean`,
  imported by MeasMove through `MeasRec`): `(ringφ L q)^[q*L/2] x i = x (i + L/2)`, both slots (CP-HT).
- Light-cone / mover structure in `d = 1`: `verification/audits/foundations/r1-inf-20261119/RESULT.md`
  (movers), `verification/programmes/oi-qm/reconstruction/law-lift-914-20261130/REPORT.md` (d'Alembert precedents).
  Attribution only.
- Not reopened: single-candidate source screens (`native-producer-2-20261117/SOURCE-SCREEN.md`,
  `native-preparation-source-1-20261110/PREPARATION-SCREEN.md`, `controller-preparation-1-20261108/SELECTION.md`).
- Excluded by the brief: collision-routing feedback and any scale-dependent study. The ring size
  `L = 32`, layout, stocks and rows stay fixed; `q` varies only as a comparator (§8 stop S4).

**Findings on the other candidate successors (not planned).**
- **F1. Multi-time injection is not a distinct native question on this ring.** Under the native
  criterion adopted by the owner (#914 c.7463632907; applied programme-wide, #866 c.7463633294:
  every component evolves under the same update, no separate law or external observer), a loader is
  part of the ring configuration. Its state at its earliest time is a single configuration at `−T`,
  so a loader whose load-dependent content lies outside `H` at several times is a special case of
  one that does so at one time, which the predecessor excludes ("at every single earlier time, the
  load-dependent content … intersects the donor hull"). An external source acting at several times is
  outside that criterion and is trivially sufficient: scratch rank tests give a Krylov span
  `Σ_t M^t V_{R_out}` of dimension 64, and injections at `T = 4` and `T = 20` already load all eight
  donors. Its yes-answer is standard controllability and decides nothing for the lane.
- **F2. An embedded observer acting inside the hull is admissible and already loads.** Arranged
  configurations are admissible under the same criterion, and the predecessor's `R^J_0`, `R^S_0`,
  `R^S_1` pass sets exhibit loaders whose content lies inside `H` off the donor and scored sites.
  Whether such content can be an embedded observer's record, rather than an arrangement, is the
  question of the MEAS-EXIST reassessment (#866 c.7464081167), approved and separate; not
  duplicated here.

## 4. Inputs and premises

| Input | Status |
|---|---|
| Pinned update `M` on Z/32 over `F_3`; `u_0`, loads, stocks, six reference pairs | reviewed inputs of the predecessor, statuses as in its plan §4; R-SEL conditional on D1 |
| Reduction to (★) and certificates | paper derivation, reviewed (predecessor review finding 3) |
| `ring_half_turn` (ObsFoundRecord R3-2); `half_turn_back`, `supp_period`, `MM6_ring` (MeasMove) | kernel-checked on `main`, for even `L`, odd `q > 1` |
| `F_q`, `q ≠ 3` | mathematical comparator; no physical status |
| Native criterion (#914 c.7463632907) | owner-adopted measurement criterion; used only in F1–F2 |

**No new premise is adopted.** No posit-ledger entry is touched. The window pattern of §1 is a
conjecture under test, labelled as such.

## 5. Method (in order)

1. **CP-R, CP-HT.** Re-derive the reduction for odd `q`, stating the load alphabet over `F_q`
   (binary loads `d_i ∈ {0, 1}` embedded in `F_q`; stocks `k_± ∈ F_q`, all `q²` pairs) and
   regenerating CP1's reference table for each `q` from the closed-form COMMON-F3 formulas read
   mod `q` (entered independently in solver and checker, compared with the forward trajectory of
   `(0, u_0(d, k))` for all `256 · q²` load and stock values), and recording, for each `q`, the rank of the twelve
   integer row formulas and `dim K` (K differs with `q`; K3 depends on it). State
   `M^{qL/2} = E^{L/2}` (both slices) as a direct corollary of `ring_half_turn`
   (`ringφ = leap (waveHom 1 L q 1)`, `leap F (p, c) = (c, F c − p)`, which matches `M` slot for slot);
   check on all 64 basis vectors for each `q`.
2. **Regime split.** By `supp_period`/periodicity reduce `T` modulo `qL`, and by the half-turn reduce
   `T = qL/2 + t` to horizon `t` for the shifted region `R_{>a} + L/2` (the central interval
   `[−(15 − a), 15 − a]`), with the time reversal `S M S = M⁻¹` and `half_turn_back` for `t < 0`.
   This yields three regimes per `MM6_ring`: near-cone (`|T mod qL| ≤ L/2`), near-antipode
   (`|T − qL/2| ≤ L/2`), and the middle (whole-ring) regime.
3. **Near-antipode lemma (paper).** For the central interval of radius `r = 15 − a` at horizon `t`,
   derive the condition for `(0, e_i)`, `i ∈ J`, to lie in `M^t V + (K ⊕ 0)`, using light-cone reach
   (`e_{±8}` needs `t ≥ 8 − r` to be reachable; the excess support of `Q_t` must be cancelled within
   `K`). Derive the window, or the obstruction, in closed form in `a` and `t`.
4. **Near-cone lemma (paper).** Same for `R_{>a}` at small `T`, where the rows near `±5` and `0`
   meet the incoming cone; identify the condition under which the second (period-`L`) family
   appears, and show it is absent for `a ≥ 5`.
5. **Middle regime.** Attempt a uniform argument in the recording direction (the predecessor's
   symplectic restatement: a configuration on `H` at `−T` whose evolution has previous slice nonzero
   at `i` and current slice in the row span), using `MM6_whole_ring`. If no uniform argument is found
   within the cap, record the middle regime as covered by certificates only.
6. **Freeze the statement.** Before step 7, write the derived theorem (or the partial statement)
   with explicit predictions: the pass set of `R_{>a}` for each `a ∈ {4, …, 9}`, the per-load pass
   strings of `R_out` in the windows (the analogue of the predecessor's `T = 44–53` strings), and the
   C5 (rows-dropped) pass set, each as a function of `q`. Record its SHA-256 in the result.
7. **Holdout computation.** Two scripts, a solver and a checker importing nothing from it, compute
   (★) exactly (integer arithmetic mod `q`) for the holdout cases H1–H3 (§6) and compare with the
   frozen predictions. Certificates for every failed test, witnesses for every pass, as in the
   predecessor.
8. **Kernel (optional, CI only, §A.40).** If cheap, state the step-1 corollary and the step-3 lemma
   in Lean over MeasMove. Not required for any verdict; a failed or absent build changes no outcome.

## 6. Preregistered decision rule

Holdout cases (not run in scratch): **H1** `q ∈ {13, 17}`, `a ∈ {5, …, 9}`, full-pass sets, all `T` in one period;
**H2** per-load pass strings of `R_out` and `R_{>8}` for `q ∈ {13, 17}` at every horizon; **H3** `a = 4`
full-pass and per-load sets for `q ∈ {13, 17}`. All are disjoint from the disclosure list of §1. The
predicted values come only from the frozen statement of step 6, which carries its own derivation of
any window and cites no scratch number.

- **POSITIVE (structural, horizon-uniform):** the frozen statement covers all three regimes by
  paper proof, its `q = 3` case reproduces the predecessor's table for `R_out`, `R^J_1`, `R^J_2` and
  the C5 set, and every H1–H3 prediction matches the checker's verified table.
- **PARTIAL (structural outside the middle regime):** the proof covers the near-cone and
  near-antipode regimes only; the statement's predictions for those regimes match H1–H3 there; the
  middle regime rests on certificates.
- **NEGATIVE (not structural):** some H1–H3 entry contradicts the frozen statement in a regime the
  proof claims, after CP-R/CP-HT are green, including any contradicted `a = 9` prediction. Every
  NEGATIVE trigger is a mismatch with the frozen statement. The verdict names the first contradicting case. The `q = 3` hull bound itself is unaffected; the
  structural reading is refuted for the stated case.
- **UNDECIDED:** no statement covering at least one regime is frozen within the cap, or a required
  control fails.

Verdict text is generated by the checker from its verified comparison table and exit status
(§A.44), never from log text.

## 7. Controls

| Control | Purpose | Requirement |
|---|---|---|
| K1 replay | `q = 3` main mode agrees with the predecessor | the predecessor's own script rerun at `7d67ac5d` gives digest `d63659d5…b11b`, and the new solver's `q = 3` entries equal that table's canonical content field by field |
| K2 half-turn | CP-HT on all 64 basis vectors, each `q` | `M^{qL/2} = E^{L/2}`; order of `M` computed, not assumed |
| K3 countercontrol (rows dropped) | statement must predict non-vacuous passes | C5-mode pass set for each holdout `q` matches the frozen prediction and is non-empty |
| K4 symmetry | `j → −j` | per-load verdicts symmetric under `i → −i` |
| K5 exactness | no floating point | integer mod `q`; every pass has a forward-simulated witness, every failure a certificate verified through the rebuilt rows |
| K6 independence | checker imports only the standard library, rebuilds `M`, rows, `u_0`, regions | mutation tests: one corrupted certificate and one corrupted prediction each make it exit nonzero |
| K7 reach-only comparator | a statement using only light-cone reach (no rows) must fail to explain the C5/main difference | the ablation split (36/60 at `q = 3`) is reproduced from the statement's row term, not from reach alone |

**Invariant → checkpoint (§A.41).**

| Invariant asserted | Checkpoint |
|---|---|
| Reduction valid over every `F_q` used | CP-R (paper) + K5 witnesses |
| Half-turn identity with matched slot convention | CP-HT, K2 |
| Predictions fixed before holdout computation | step-6 SHA-256 recorded before the solver's first holdout run (commit order on the branch) |
| `q = 3` instance unchanged | K1 |
| Holdout not run in scratch | every H1–H3 `(q, a)` is checked against the §1 invocation list: no `q ∈ {13, 17}` appears there |
| Verdict from structured data | checker exit status and JSON table (schema stated), K6 |

## 8. Scope and stops

A POSITIVE result would establish, for this ring, layout, `u_0`, loads, stocks and rows, a structural
proof of the hull bound at every horizon and a closed-form footprint–delay rule for exterior loaders
(`R_{>a}`, `5 ≤ a ≤ 9`), for `q = 3` and for each comparator field the proof covers. It would not
establish anything about other ring sizes, layouts, record sets or updates, any physical producer,
common loading across physically selectable arms, joint readout or Born-rule content. It is a
consistency-axis result (§A.23). A NEGATIVE leaves the `q = 3` hull bound intact as an exhaustive
finite result and records that its structural reading fails. No premise is adopted.
**Physical measurement sourcing remains NOT PASSED.**

Stops: **S1** CP-R fails for some `q` (the reduction is not field-independent): drop that `q`, record
why. **S2** CP-HT fails at `q = 3`: stop, report. **S3** the predecessor's result changes in review
before execution: re-freeze this plan against it. **S4** an owner or coordinator finding that the
`q`-comparator overlaps the excluded scale-dependent study: run Q at `q = 3` only, with H1–H2 replaced
by `q = 3` per-load strings for `a ∈ {4, …, 8}` computed after the freeze; only those per-load
strings are unseen (the full-pass sets for `a ∈ {5, …, 8}` were seen), and the verdict is then capped
at PARTIAL. **S5** cap reached:
report the partial statement under the rule above.

## 9. Budget

Executor: 90 min paper work (steps 1–6), 30 min scripts and checks (steps 7). Compute: two
standard-library Python scripts, under 10 min CPU in total (the predecessor's full run was 12 s at
`q = 3`; period `qL ≤ 544` at `q = 17`). Lean step optional, CI only, and not cited as support unless it builds in CI. One independent
non-author result review, which re-runs the checker and one mutation test and checks each regime's
paper proof line by line (a holdout match checks predictions, not the proof).

## 10. Deliverables

In `OSR/` (§A.36), on the lane's guiding PR:
- `HULL-BOUND-STRUCTURE-NEXT-PLAN.md` (this plan) and `-PLAN-REVIEW.md`;
- `HULL-BOUND-STRUCTURE-NEXT-RESULT.md` with the frozen statement and its SHA-256, the proofs, the
  verdict, and a §A.42 item 1 reproduction recipe; `-RESULT-REVIEW.md`;
- `checks/hull_bound_structure.py`, `checks/hull_bound_structure_verify.py`,
  `checks/hull_bound_structure_table.json` (schema `hull-bound-structure-table/1`).

## Revision 1 (response to the independent plan review)

| Finding | Change |
|---|---|
| B1 holdout contamination | §1 disclosure now lists every scratch invocation (script, `q`, regions). H2 and H3 move to `q ∈ {13, 17}`, H1 unchanged; all three are disjoint from the list. The §7 checkpoint checks the holdouts against the list. Step 6 must derive any window itself, citing no scratch number. |
| B2 NEGATIVE trigger | "`R_out` passes for some holdout `q`" replaced by a contradicted `a = 9` prediction; every NEGATIVE trigger is a mismatch with the frozen statement. |
| B3 citations | Predecessor cited at `7d67ac5d` with the SHA-256 of the result and of its review; the start condition is replaced by a note that both are off `main` (§A.42 item 8), with S3 kept. `ring_half_turn` attributed to ObsFoundRecord R3-2 (imported by MeasMove) in §3, §4 and step 1; CP-HT is a direct corollary. |
| N1 productivity | Productivity test fixed in advance in §1 (gem only if uniform in odd `q` for the near-cone and near-antipode regimes, or if the middle regime is proved; otherwise ELABORATING/CONFIRMING). The yield sentence is restricted to lanes sharing this exact interface. |
| N2 S4 fallback | S4 states that only per-load strings are unseen and caps the verdict at PARTIAL. |
| N3 K1 | K1 reruns the predecessor's script at `7d67ac5d` and compares canonical content field by field. |
| N4 proof check | §9: the result review checks each regime's proof line by line; Lean not cited unless it builds in CI. |
| N5 alphabet and K | Step 1 states the load alphabet over `F_q` and records the row rank and `dim K` for each `q`. |

No further probes were run for this revision.

## Revision 2

| Finding | Change |
|---|---|
| Re-check, non-blocking: stock alphabet and CP1 over `F_q` | Step 1 (CP-R) states `k_± ∈ F_q` and regenerates CP1's reference table for each `q` from the closed-form formulas mod `q`, checked against the forward trajectory for all `256 · q²` values. |
