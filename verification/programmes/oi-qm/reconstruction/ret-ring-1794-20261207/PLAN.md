# RET-RING (#1794, #1147): kernel cost of retention on the ring and the line, Lean-first (plan, draft)

**Status.** Unit plan, not authorized; successor to RET-COST (RC4 ring and line, open). Planning only under #914 c.7461487579; Lean-first per c.7465078572, c.7465392532. No posit, manuscript, frozen-record or status change; RET-COST's verdicts stand.

**Goal link (§A.47).** #914, through #1794 and #1147 (Q2: limits from embedding). The unit decides whether the zero-error retention cost c*(W) of a fixed no-slack holder has an exact kernel form on the ring and the line, and which hypotheses it needs. Scope: fixed holders, sufficient, not universal (c.7465392532); SPAN-K's span targets (SK1–SK5) and moving holders (MEAS-MOVE) are excluded.

## 1. Setting

RET-COST's: rule cur′ = F cur − prev, F = s + s⁻¹, over ZMod q; holder and target both slots of one site each; medium everything else, the holder's initial state included; c*(W) = rank(B_W)·log q without slack (RC2). Ring: L even, q odd, antipodal target, T* = qL/2. y_t is the holder's current-slot reading; R(W) = [min W − 1, max W] are the |W| + 1 reading times.

## 2. Exploratory probe (session-local, exploratory, not evidence)

- **Ring formula, restated.** On 3,258 windows (q = 3, 5, 7 to L = 12, 10, 6) the rank equals c*(W)/log q = min(L, |R(W)| − |R(W) ∩ {T* − 1, T*}|); the feasible set is [L/2 + 1, qL − L/2 − 1].
- **Mechanism.** By Chebyshev, D_t = y_t − y_{t−2} = (x₁(t) + x₁(−t)) − (x₀(t − 1) + x₀(1 − t)): edges forming two paths, one target coordinate in each; the readings at T* − 1 and T* are pure target.
- **Feasibility.** det A_t = u_{t−1}² − u_t u_{t−2}, u_t the walk count to the antipode. For q = 9, 15, 25 the feasible set has gaps.
- **Line, general rules.** F = a s + b s⁻¹ + c, a, b units, over GF(3) and GF(5), d ∈ {1, 2, −2}, t < 12: cost |W| + 1 on every feasible window (276 rule–distance cases); feasibility on every t ≥ |d| + 1 in 62 only.
- **One-slot targets.** Feasible times alternate.

## 3. §A.19 search (reused, not re-proved)

- On `main`: `leap_cheb`, `ring_half_turn`, `ring_window_fwd`, `ring_window_bwd` (feasible on T* ± (L/2 − 1)), `HoldsRecord` (`ObsFoundRecord.lean`); the rule's d'Alembert form (observer-foundations `RESULT.md`, R3-2). No retention-cost result on `main`.
- RET-COST `RetCost.lean` (245fe5e7): `lin_alphaW`, `lin_alphaW_zero`, `ring_half_turn_free`, `line_run`, `line_pair_exact`, `line_box`, `tri_surj` (imported).
- MEAS-MOVE `MeasMove.lean` (b461ae4e): `cnt`, `cnt_mid` (RR2 pattern; not imported).
- Literature: window ranks are observability (Kalman); edge-difference rank is vertices minus components. Novelty only for the retention reading.

## 4. Lean targets (module `RetRing.lean`, importing `RetCost.lean`)

One-directional unless both directions are named (§A.34).

- **RR1, ring cost (exact).**
  - Claim: for even L ≥ 2, odd prime q, every window (interval) W inside the feasible run, c*(W) = min(L, |R(W)| − |R(W) ∩ {T* − 1, T*}|)·log q.
  - Witnesses: `ring_cost_le` (≤) and `ring_cost_ge` (≥); `formula_equiv` gives RET-COST's form.
  - Route: (a) `edge_identity`, from `leap_cheb`; (b) `forest_indep`, general: edge differences on a forest with at most one grounded vertex per component are independent; (c) the two base readings modulo the edges, with `ring_half_turn`.
  - Corollary (`ring_full_of`, `of_ring_full`): cost (|W| + 1)·log q exactly when |W| + 1 ≤ L and R(W) avoids T* − 1 and T*.
- **RR2, ring feasibility (classification).**
  - Over any commutative ring: A_t is invertible iff u_{t−1}, or u_t and u_{t−2}, by parity, are units (`feasible_of_units`, `units_of_feasible`); the counts are even.
  - For odd prime q: iff t mod qL ∈ [L/2 + 1, qL − L/2 − 1] (`run_of_mem`, `mem_of_run`).
  - For odd q, the feasible set in a period is an interval iff q is prime (`run_interval_of_prime`; `run_gap_of_composite`, every odd composite q; fallback, the countermodel q = 9, reported as such).
- **RR3, symmetry cap (general).**
  - For any additive update commuting with a group G of site permutations fixing the holder's sites, c*(W) ≤ (number of G-orbits meeting the medium)·log|Q| for every feasible W (`sym_cap`, from `cost_le_cone`); no condition on q; slack allowed. Sharp: the ring's reflection gives L, attained for prime q (RR1).
- **RL1, line growth (general rule).**
  - For F = a s + b s⁻¹ + c over a finite commutative ring, no unit hypothesis, holder site k, target site k + d (d ≠ 0), every window on which every A_t is invertible: c*(W) = (|W| + 1)·log|Q|, as one statement for every finite medium containing the cone. Feasibility forces W ⊆ [|d| + 1, ∞). This closes RET-COST's D-4 and drops the selected-rule hypothesis.
  - Witnesses: `line_cost_le`, `line_cost_ge` (extending `line_run`). Fallbacks, in order: target-side coefficient a unit; a and b units; the selected rule.
- **RL2, line feasibility (selected rule).** Over any commutative ring Q, A_t is invertible iff t ≥ |d| + 1, since det A_t = ±1 there and 0 below (`line_feasible_of_ge`, `line_ge_of_feasible`; Q nontrivial); the case d < 0 by reflection (`line_reflect`). General unit-front rules: stretch.
- **RL3, one-slot impossibility.** For any rule with c = 0, on the line or an even ring, with one-coordinate holder and target, the target coefficient vanishes at alternate times, so every window of two or more times has c* = ∞ (`one_slot_infeasible`).

## 5. Controls and countercontrols (run first)

| Control | Required outcome |
| --- | --- |
| C-REPLAY: against RET-COST `comp/retcost.out`, ring and line lines | identical |
| C-BRUTE: L = 4, q = 3, α_W by grouping all media, every window | equals RR1 |
| K-HT: RR1 at W = {T*} | c* = 0, recovering `ring_half_turn_free` |
| K-LINE: RL1 at the selected rule | recovers `line_pair_exact` |
| CC-COMP: q = 9, L = 4 | feasible set not an interval, and RR1 fails on a feasible window |
| CC-MUT: RR1 without the R(W) ∩ {T* − 1, T*} term | fails on windows meeting T* |
| CC-FRONT: RL1 over ZMod 9, coefficient 3 on the far side, then the target side, d = ±1 | recorded: feasible windows and their cost on the far side; none on the target side |
| CC-PARITY: RL3 with c ≠ 0 | recorded; consecutive feasible times make c = 0 load-bearing |
| K-REPLAY | byte-identical reruns |

## 6. Decision rule and verdict templates

Verdicts are generated from kernel status and computed booleans over green controls; a failed control voids dependents.

- **Labels.** Targets: proved (K); refuted (counterexample named, K or X); open (strongest proved weakening stated). Computations: X, within the sizes computed only.
- **Line.** RUN (this unit's rule; RET-COST's RC4 line verdict stays OPEN) if RL1 (selected rule at least), RL2 and RL3 are proved; otherwise open.
- **Ring.** Proved if RR1 and RR2's prime bullet are; otherwise open.
- **Templates.** "RR{n}/RL{n} {label}: {statement as proved}; hypotheses {list}; names {theorems}." "Ring: {label}; kernel for {L, q class}; computed L ≤ {L}."

No verdict states RR1 for composite q, or RL1 for rules outside the proved class.

## 7. Record, branch, trace

- **Record.** `verification/programmes/oi-qm/reconstruction/ret-ring-1794-20261207/`: `PLAN.md`, `RESULT.md`, `lean/RetRing.lean` (.out), `comp/retring.py` (.out).
- **Branch.** `research/ret-ring-1794-20261207`, cut from the RET-COST head 245fe5e74f16071fbdf39e13a946e6687bd3232b.

| Reference (§A.42 item 8) | Claim it is attached to | Classification |
| --- | --- | --- |
| RET-COST `RetCost.lean`, `comp/` (245fe5e7) | RC1, RC2 cost identity; line lemmas; C-REPLAY | support off `main`: closed by landing with or after RET-COST |
| MEAS-MOVE `MeasMove.lean` (b461ae4e) | RR2 proof pattern | provenance: re-proved, not imported |
| SPAN-K plan; #1794 c.7474031596 | scope; open items | provenance |
| `ObsFoundRecord.lean`, `ReadinessBudget.lean`, `OIBridge.SecondOrderCircuit` | half-turn, `leap_cheb`, record notion | support on `main` |

## 8. Risks, resources, stops

- **Assumption most likely wrong.** That the two base readings stay independent of the edge span away from T* for every L (computed to L = 12).
- **Value.** RR1 moves consistency only and is hardest; it runs last. RL1 and RR2 carry the new content.
- **Lean line stop.** At most 3,000 new lines; there Lean work stops, unproved targets are reported open with their strongest proved weakening, and continuing needs a recorded owner decision. If RR1(c) is not closed within 1,500 lines, RR1 falls back to kernel instances L ∈ {4, 6}, q ∈ {3, 5} (no `native_decide`) and is reported open.
- **Resources.** One writer; `lake env lean` as for RET-COST; computations under 15 minutes in total; one independent non-author review; no dispatch or merge.
- **Stops.** A wrong control outcome; a definition change after a result; a provenance anomaly (§A.26); any step into span or moving holders.
