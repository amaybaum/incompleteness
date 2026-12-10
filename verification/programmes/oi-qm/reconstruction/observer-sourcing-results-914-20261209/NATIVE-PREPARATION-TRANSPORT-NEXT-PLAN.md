# Transport of the load-dependent launch resource on the common F₃ ring

**Goal link (§A.47).** #914 (OI–QM reconstruction), through the shared stop of the loading,
Born-selection and kinematics lanes: "preparation of the load-dependent launch resource"
(`NATIVE-COMMON-LOADING-NEXT-RESULT.md`, *Physical sourcing decision*). The work decides, for every
loading horizon of the pinned update, whether the load-dependent content of a common loader can be
confined at an earlier time to a region separated from the donor hull, so that the fixed rule
transports it in; or whether it must reside inside the hull at every earlier time. It does not
decide whether any physical producer exists.

**Accountable Issues.** #866 (native preparation/request source row), #1147 (O-RDY; execution
not authorized, so this is planned as paper work only), #1794 (OI-OBS-FOUND: which preparation
capabilities follow from the dynamics for ordinary subsystems). Execution needs an independent plan
review and a separate owner execution decision; this plan authorizes nothing (§A.45 rule 3).

All paths below are at `origin/main` = `38e8460358ac91c4408cd7b5dde82321aad001bb`, with
`OSR = verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209`.

## 1. Question

On the 32-site ring over F₃ with the pinned update `M(p,c) = (c, Ac − p)`, `A = E + E⁻¹`, keep the
reviewed completed field `u_0(d, k_−, k_+)` (donors `d ∈ {0,1}^8` on `J = {±2,±4,±6,±8}`, stock
patterns at `±5, ±7`) and the six reviewed ordered record pairs (contacts `±5` at cuts 0, 2, 3, 4;
site 0 at cuts 8, 10). For a horizon `T ≥ 1` and a set `R` of cells of the pair
`(u_{−T−1}, u_{−T})` (64 cells: two slices × 32 sites), call `R` a **loading region at horizon T**
if there is a background `b(k_−, k_+)` at time `−T`, which may depend on the stock values but not on
the load, and, for each stock value and each load `d`, a configuration at time `−T` that differs from
`b(k_−, k_+)` only on `R`. Its forward evolution under `M` alone must have current slice
`u_0(d, k_−, k_+)` at time 0 and reproduce all six reference pairs. The stock-dependent supply, which
in the accepted witness sits inside `H` at `±5, ±7`, is carried by `b`. A variant whose background is
also independent of the stocks is a different question and is not posed here.

**Q.** Let `H = [−9, 9]` (the donor sites with their incident ports) and let `R_out` be all cells at
sites outside `H`, in both slices. Is `R_out` a loading region at some horizon `T`? Equivalently, can
the load-dependent content of a common loader, arranged or native, lie wholly outside the donor hull
at a single earlier time, with the ring then evolving on its own under `M` until time 0?

Secondary, decided by the same computation: for the nested families `R^J_g` (cells at circular
distance `> g` from `J`, `g = 0, 1, 2`) and `R^S_h` (cells at distance `> h` from the scored sites
`{−5, 5, 0}`, `h = 0, 1`), the set of horizons at which each is a loading region.

**Why this question is next.** The accepted four-cell result fixes the resource only for the single
update with blank current donor slots at launch, and leaves "other preparation horizons and
geometries" open (`OSR/NATIVE-COMMON-LOADING-NEXT-RESULT.md`, *Physical sourcing decision*). All
earlier native-source assessments stopped at one candidate producer each (§3). This question applies
to every producer of the stated form at once. A negative answer rules out every loader whose
load-dependent content lies outside `H` at a single earlier time and which then evolves autonomously
under the pinned update on this ring. That includes a ring-cell register outside the hull, at every
single horizon. Loaders that inject content at several times, and registers that are not cells of this
ring, are not covered (§8). A positive
answer converts the four lag cells into a transported packet of stated size and horizon, which is the
"specific earlier field the source must supply" that the accepted plan asked for
(`OSR/NATIVE-COMMON-LOADING-NEXT-PLAN.md`, *Physical matching, arm choice and readout*). The rule is
reversible: with `S(p,c) = (c,p)`, `S M S = M⁻¹`. A loading region at horizon `T` is therefore the
slot swap of a region into which the time-reversed launch differences can be collected in `T` steps.
This is an exact restatement of the same test as a recording question, and it carries no physical
content of its own. It is not a result about embedded observers. It is used only as control C3 and
for comparison with the hide/restore behaviour of reversible reads
(`hobs-native-access-memory-914-20261202/2-ACCESS.md`).

## 2. Reduction (to be re-derived by the executor)

Fix a stock value `(k_−, k_+)`. All eight load contrasts below are taken at that stock value, and the
background `b(k_−, k_+)` absorbs every stock-dependent field. The reduction uses the exact identity
`u_0(d,k) − u_0(0,k) = Σ_i d_i e_i` (checkpoint CP1a). Write `(p, c) = (u_{−1}, u_0)` and
`K = {a : rows(a, 0) = 0}`, the kernel of the linear map from the
previous slice to the twelve scored fields at fixed `u_0`. The backward reference `(0, u_0(d))`
passes every row for every load and stock (`OSR/NATIVE-COMMON-LOADING-NEXT-RESULT.md`,
*Fixed-geometry controls*), so the admissible launch pairs for load `d` are exactly
`{(a, u_0(d)) : a ∈ K}`. Let `V_R` be the configurations supported on `R`. Then `R` is a loading
region at horizon `T` iff

  `(0, e_i) ∈ M^T V_R + (K ⊕ 0)`  for each of the eight `i ∈ J`.

Necessity uses the eight single loads against the blank load. This holds for arbitrary nonlinear
dependence of the preparation on `d`, because the achievable differences form a subspace and the
binary support spans F₃^8. Sufficiency follows by linearity. Each test is one F₃ rank comparison.
Since `M` is invertible of finite order `n` on the 64-dimensional space, horizons `T = 1, …, n`
exhaust all horizons. A dimension count gives `|R| ≥ 8` for any loading region, so every family
tested below has enough cells for counting alone not to decide it.

## 3. Prior results and what is ruled out

- `OSR/NATIVE-COMMON-LOADING-NEXT-RESULT.md` and its review: single update, blank current donors;
  at least four load-dependent donor lag cells are needed, and four suffice with an arranged launch.
  Used here as the regression control (§7). Not reopened.
- `OSR/COMMON-F3-INTERFACE-NEXT-RESULT.md`: stock constraints, the finite-cone formula
  `u_t = Q_t c − Q_{t−1} p`, the six reference pairs, the witness stocks. Reused unchanged.
- `OSR/BORN-SELECTION-NEXT-RESULT.md` (*Physical scope and stop*): the common eight-donor law is the
  first unsupported link. This plan tests a necessary condition on that link. It does not supply the
  link.
- Single-candidate source screens that stopped unsourced:
  `native-preparation-source-1-20261110/PREPARATION-SCREEN.md`,
  `native-producer-2-20261117/SOURCE-SCREEN.md` (no qualifying candidate),
  `controller-preparation-1-20261108/SELECTION.md`,
  `native-preparation-quantum-behaviour-914-20261202/1-NATIVE-PREPARATION-RESULT.md`, and
  `verification/programmes/oi-qm/born/physical-law-selection-1059-20261201/RESULT.md` (preload
  stop). Their shared lesson: "reversibility supplies a formal predecessor of a designed state",
  and choosing a preimage supplies the resource that admission must trace. This plan proposes no
  candidate and claims no producer. It tests a localization constraint that every candidate of the
  stated form must meet. That is a materially new question: no prior record poses a horizon-uniform
  or region-uniform test.
- `hobs-native-access-memory-914-20261202/SYNTHESIS.md`: reversible processes can hide and restore
  local distinctions. Used only to compare with the time-reversed reading. P-indivisibility is not
  used. Wolpert-type limits are invoked only to state that the result concerns where the loader must
  act, never whether an embedded device can know the load.
- Excluded by the brief: collision-routing feedback, and any scale-dependent study. The ring size,
  donor layout and stocks stay fixed.

**Scoping disclosure.** While drafting, the plan author ran an unreviewed scratch rank test (not on
the repository, no certificates, no independent checker) to confirm that the question and controls
are well posed. The independent plan reviewer re-ran the test with separate code. The two runs agree
on the following:
- the order of `M` is 96;
- `R_out` fails at every `T ≤ 96`;
- C2 reproduces the four-cell bound;
- C5 passes from `T = 8`.

Where the scratch run differed, the reviewer's numbers are given here: `R^J_1` fails at every horizon,
and `R^J_0` passes at `T = 7–12` and fails at `T = 13–16`. None of these numbers is evidence. The
decision rule is indifferent to them. The executor rederives the reduction and code independently,
and the result review checks both.

## 4. Inputs and premises (no new premise adopted)

| Item | Status | Source |
|---|---|---|
| Update `M`, ring `Z/32`, alphabet F₃ | posited (pinned model, existing) | `OSR/NATIVE-COMMON-LOADING-NEXT-PLAN.md` |
| Reviewed `u_0`, `J`, stock patterns, six reference pairs | justified within the accepted comparison | `OSR/COMMON-F3-INTERFACE-NEXT-RESULT.md` |
| Finite-cone formula, pair convention | justified (accepted derivation) | same |
| Fixed stocks during load variation, stocks supplied | arranged supply, existing | same |
| Locality and setting independence for R-SEL (D1) | conditional, open | R-SEL record cited in the loading result |
| Physical producer of any region's content | open, not addressed | §3 |

No physical premise, mechanism or selection principle is adopted or tested as adopted. The region
families are bookkeeping choices fixed here in advance, not physical posits.

## 5. Method (in order; paper first, bounded script second)

1. **Paper reduction.** Re-derive §2 in the result file: the admissible set, the necessity of the
   eight single-load contrasts under nonlinear preparation, and sufficiency.
2. **Order of M.** Compute the order `n` of `M` exactly. Record `M^n = I` by direct check on all 64
   basis vectors.
3. **Rank tests.** Freeze the six regions `{R_out, R^J_0, R^J_1, R^J_2, R^S_0, R^S_1}` as explicit
   cell lists before any rank test. Sites are indexed mod 32, and the circular distance is
   `dist(j, x) = min((j − x) mod 32, (x − j) mod 32)`. For each `T = 1, …, n` and each region, decide
   membership by exact F₃ elimination. Store the full 6 × n verdict table in a stated JSON schema
   (§A.44), with every passing horizon recorded.
4. **Certificates.** For every failed test, output a dual vector `y = (y_p, y_c)` together with
   multipliers `λ ∈ F₃^12` such that `y_p = Σ_r λ_r · row_r|_a` over the 12 scored rows, and a stated
   load `i`. The checker never takes `K` from the solver and never recomputes a kernel. It rebuilds the
   12 rows itself and verifies `y_p` from `λ`, so that `yᵀ(K ⊕ 0) = 0` holds by construction. With its
   own propagator it checks `yᵀ M^T e_c = 0` for every cell `c ∈ R`, and it checks `y_c(i) ≠ 0`. For
   every pass, output explicit configurations at time `−T` for the eight single loads. Both kinds of
   output are verified by a separate checker that imports nothing from the solver (§7).
5. **Positive witnesses, if any.** Forward-simulate the witness from time `−T` through cut 10 for all
   256 loads × 9 stock pairs and compare all twelve scored fields and `u_0`. Report the minimal
   horizon and the cell count of the load-dependent support.
6. **Structural reading (paper, time-capped at 25 min).** For a negative `R_out` verdict, try to
   identify the certificate family as a functional determined by the light cone and the parity
   structure of `Q_t`, giving a horizon-uniform argument. For a positive verdict, identify the
   transported packet, using the decomposition into left- and right-moving fields (`u_t = E^{∓t} f`
   solves the update), and state the time-reversed recorder. If no structural reading is found
   within the cap, the exhaustive certificates stand as the evidence, at the layer "exhaustive finite
   computation", and the uniform argument is recorded as open.
7. **Ablation.** Repeat step 3 for `R_out` and `R^J_1` with `K` replaced by all of F₃^32, which drops
   the scored rows and keeps only the exact `u_0`. This identifies whether a negative verdict comes
   from the rows or from the support of `u_0` alone.

## 6. Preregistered decision rule

Applied only if every control in §7 is green; otherwise the verdict is **VOID**.

- **POSITIVE (transportable):** `R_out` is a loading region at some `T ∈ {1, …, n}`, with a witness
  verified exhaustively in step 5. The result states the minimal such `T`, the witness support and
  its time-reversed recorder. The shared stop is restated as sourcing that remote content.
- **NEGATIVE (hull-bound):** `R_out` fails at every `T ∈ {1, …, n}`, each failure carrying a
  certificate verified by the independent checker. The result states that at every earlier time
  the load-dependent content of any common loader of this form intersects the donor hull. The
  secondary table then states the sharpest localization established (largest `g`, `h` with a pass
  at some horizon).
- **UNDECIDED:** the computation does not complete within budget, a certificate or witness fails
  independent verification, or the order of `M` cannot be established. Report the completed
  horizons only; no class-wide statement.

In every outcome, the result reports the full set of passing horizons in `{1, …, n}` for each of the
six regions, not only a minimal horizon. No region is described as passing "from `T` onward" unless
it passes at every later horizon up to `n`.

The verdict text is generated from the stored verdict table and checker exit statuses (§A.44), not
written in advance.

## 7. Controls and invariant→checkpoint table

Controls (each must pass before any verdict is printed). C1, C3 and C4 are **implementation
controls**: C1 passes trivially because `M^T` is invertible, and C3 and C4 check exact identities.
They test the code, not the verdict, and a green result on them is not independent support for any
verdict. The substantive controls are C2 and C5, together with the independent checker C6.

- **C1 positive control (implementation):** the full 64-cell region passes at every `T`. A failure means a defect in
  the propagator or the elimination.
- **C2 regression to the accepted result (T = 1):** with `R_w` = the accepted witness's
  load-dependent cells (`u_{−1}` ports at distances 1, 3, 7, 9 per side; `u_{−2}` at
  `−8, −6, −2, 6` and `±10`), `R_w` passes. `R_w` minus any one of the four lag cells fails (four
  tests). `R_w` with `u_{−2}|_J` removed fails. This must reproduce the sharp four-cell bound.
- **C3 time-reversal control (implementation):** recompute every verdict in the recording form, using `S M S = M⁻¹`
  and the slot-swapped regions. The two verdict tables must agree entrywise.
- **C4 mirror control (implementation):** the reflection `j → −j` preserves `J`, `H` and the six rows (contacts
  swap) and commutes with `M`. Verdicts for mirrored regions must agree.
- **C5 countercontrol (the test can say yes for remote regions):** with the scored rows dropped and
  `u_0` required only on `J` (off-`J` values free), `R_out` must pass at some `T`. If it never passes,
  remote negativity is not distinguishable from a test defect, and the verdict is VOID.
- **C6 exactness:** all arithmetic is integer mod 3, with no floating point. Certificates and
  witnesses are checked by a second script that imports nothing from the solver and rebuilds `M`,
  the rows and `u_0` from their definitions.

| Invariant asserted | Checkpoint |
|---|---|
| The trajectory of `(0, u_0(d,k))` matches the closed-form table of `OSR/COMMON-F3-INTERFACE-NEXT-RESULT.md` (*Witness and controls*: `(0, k_±)`, `(r_{±5}, 0)`, `(0, s_±)`, `(s_±, 0)`, `(0, s)`), with the table entered independently of the propagator, for all 2304 load/stock pairs | CP1, exhaustive check before step 3 |
| `u_0(d,k) − u_0(0,k) = Σ_i d_i e_i` exactly, for all loads and stocks | CP1a, exhaustive check before step 3 |
| Rank of the 12 scored rows on `a` and `dim K`, recorded by the solver and recomputed by the checker | CP1b, before step 3 |
| The six regions are frozen as explicit cell lists under the stated circular-distance convention | CP1c, list digest recorded before step 3 |
| `M^n = I` on all basis vectors | CP2, step 2 |
| Reduction matches the accepted T = 1 result | CP3, C2 |
| Loader and recorder verdicts agree | CP4, C3 table diff = empty |
| Mirror invariance | CP5, C4 table diff = empty |
| Test can return remote positives | CP6, C5 |
| Every negative has a dual certificate verified through the 12 rebuilt rows (`λ`), not through `K` | CP7, checker exit status 0 per entry |
| Every positive witness reproduces all rows and `u_0` on the full support | CP8, step 5 exhaustive comparison |
| Verdict generated from structured data | CP9, verdict-table JSON + checker statuses only |
| Full set of passing horizons reported for every region | CP10, verdict table has all `6 × n` entries |

## 8. Scope and stops

**A positive result establishes** that the fixed rule can transport the load-dependent launch
resource from outside the donor hull for the reviewed comparison, with a stated packet and horizon.
It does **not** establish a physical producer of that packet, a selected donor law, common loading
across physically selectable arms, joint readout or any Born-rule content. The packet is arranged
input, and preimage-choice is not admission (§3).

**A negative result establishes**, at the layer of exhaustive finite computation with exact
certificates, that no loader whose load-dependent content is confined outside `H` at any single
earlier time reproduces the reviewed records on this ring. It rules out that class of producers
for this geometry. It does **not** show that loading is impossible, that a local producer is
impossible, or anything for other ring sizes, layouts, stock families, updates or record sets.
It does not address loaders that inject load-dependent content outside `H` at several times, whose
combined effect lies in `Σ_k M^{T_k} V_R`, or registers that are not cells of this ring. That choice
is fixed before execution, and no multi-horizon row is added. An observer-level extension that acts
inside the hull remains open (Code Review Rules, "Bridge and
no-go scope").

Neither outcome changes the status "Physical measurement sourcing remains NOT PASSED".

**Stops.** Stop and report UNDECIDED at the first failed control. Stop at the time cap with the
completed horizons. Stop if the reduction in §2 fails re-derivation (for example, if the admissible
set is not `K`-affine). Report the failure. Do not substitute another formulation. Do not add
region families after seeing results. Do not vary ring size, layout or stocks.

## 9. Budget

- Executor: 75 min paper work, of which at most 25 min for step 6.
- Compute: one bounded exact script (expected seconds; hard cap 10 min CPU locally, per §A.40),
  plus one independent checker script. No CI dispatch.
- Reviews: one independent plan review before the execution decision, and one independent non-author
  result review.
- Placement: the request for an execution decision states that this plan proposes no candidate lead,
  as the #866 row asks for. It tests a necessary localization condition on every candidate, so the
  owner can place it under #866 or under the #914 loading lane.

## 10. Deliverables (if execution is approved)

Under `OSR/` (§A.36, alongside the loading round it extends):

- `NATIVE-PREPARATION-TRANSPORT-NEXT-PLAN.md` (this plan as accepted) and `…-PLAN-REVIEW.md`;
- `NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT.md`: the reduction, the verdict table, the certificates
  or witness summary, the controls, scope, and a §A.42 item 1 recipe (commit, command, expected
  verdict table digest);
- `checks/native_preparation_transport.py` and `checks/native_preparation_transport_verify.py`, plus
  the verdict-table JSON. These are retained because the result's claim rests on them (§A.42, §A.28);
- `NATIVE-PREPARATION-TRANSPORT-NEXT-RESULT-REVIEW.md`.

No manuscript edit is planned. If a verdict bears on manuscript text, propagation is a separate
§A.25 unit.

## Revision 1 (response to the independent plan review)

- **B1:** §1 and §2 define the background as `b(k_−, k_+)`, which is load-independent and may depend
  on the stocks. Load contrasts are taken at each fixed stock value. A stock-independent variant is
  not posed.
- **B2:** the §1 negative is narrowed to single-time loaders that then evolve autonomously under `M`
  on this ring. §8 adds that multi-time injection and registers outside the ring are not addressed,
  and that no multi-horizon row is added.
- **B3:** CP1 compares the trajectory of `(0, u_0)` against the independently entered closed-form
  table values for all 2304 pairs.
- **R1:** failure certificates carry multipliers `λ` over the 12 rows. The checker rebuilds the rows
  and does not use the solver's `K` (step 4, CP7).
- **R2:** checkpoints CP1a (linearity in the loads), CP1b (row rank and `dim K`) and CP1c (frozen
  cell lists with the distance convention) are added. Step 3 states the convention.
- **R3:** C1, C3 and C4 are labelled implementation controls. C2, C5 and C6 are named as the
  substantive controls.
- **R4:** the full set of passing horizons is reported for every region (§6, CP10). "From `T`
  onward" is barred unless it holds up to `n`.
- **N1:** the §3 scoping disclosure now gives the reviewer's numbers where the two runs differed
  (`R^J_1` fails at every horizon; `R^J_0` passes at `T = 7–12` and fails at `T = 13–16`). The
  decision rule is unchanged and indifferent to them.
- **N2:** §9 states how the plan fits #866 for the execution request.
- **N3:** §1 states the time-reversal reading as an exact identity with no physical content.
