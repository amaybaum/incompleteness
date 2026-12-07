# RET-COST (#1794, #1147): result

**Status.** Execution record of `PLAN.md` in this directory (the plan of #1794 comment 7465396644,
verbatim). Authorization: "Execute; no conflict (Recommended)": "RET-COST is a distinct question
(cost of retention latitude), not a reopening of O-RET's source-gated scope; run as posted,
Lean-first, one independent result review." (owner `amaybaum`, #914 comment 7471785716, #1794
comment 7471786110, #1032 comment 7471786499). One independent non-author result review, the review
the plan requires, returned ACCEPT WITH FIXES; its fixes are applied. No posit-ledger entry changes.
Kernel file `lean/RetCost.lean`, namespace `RetCost`, Lean v4.33.0 with Mathlib and `OIBridge` at
`main` `2f8544bbd283031068d58b85402967915ad7ea9e`; no `sorry`, `admit` or `native_decide`; every
theorem's axioms are among `propext`, `Classical.choice`, `Quot.sound` (`lean/RetCost.out`, 69
theorems). Selected-rule results are conditional on posit-ledger items (viii), (x), (xiii).

## 1. Verdicts (plan section 9, generated over green controls)

All controls green (section 3). Layers are named per line.

- **RC1: proved** (kernel). For any maps `g_t : T × Z → R`, a law `ρ` on the medium keeps a record
  at every `t ∈ W` iff its support is W-compatible (`retains_iff_compat`, linked to
  `ReadinessBudget.HoldsRecord` by `retains_iff_holdsRecord`); `c*(W) = log|Z| − log α_W`, the lower
  bound for every retaining law (`cost_lower`) attained by the uniform law on a largest compatible
  set (`cost_attained`); no law retains when no medium keeps every `g_t(·, z)` injective
  (`no_law_of_not_feasible`; `α_W > 0` exactly when one does, `alphaW_pos_iff`); `α_W` is
  antitone in `W` (`alphaW_anti`); when the readings over `W` depend only on a factor `Z₁` of
  `Z ≃ Z₁ × Z₂`, `c*(W) ≤ log|Z₁|` (`cost_le_cone`). No-slack corollary (`|R| = |T|`, each
  `g_t(·, z)` injective): compatible sets are the subsets of the classes of the profile map, and
  `α_W` is the largest class (`compat_noslack`, `alphaW_noslack`).
- **RC2, no slack: proved** (kernel). For additive `g_t(a, z) = A_t a + B_t z` with every `A_t`
  (`t ∈ W`) injective and `|R| = |T|`: `α_W = |K_W|`, `K_W = ⋂_{t∈W} ker B_t` (`lin_alphaW`); over a
  finite field `K`, `|Z| / |⋂ ker B_t| = |K|^rank(B_W)` (`lin_rank`), so
  `c*(W) = rank(B_W) log q`. A non-injective `A_t` with `t ∈ W` gives `α_W = 0`, `c*(W) = ∞`
  (`lin_alphaW_zero`).
- **RC2, slack ("an affine set attains α_W"): refuted.** Kernel: an additive instance over
  `ZMod 2` (one target bit, four medium bits, three holder bits, three times) with `α_W ≥ 5` while
  every compatible coset of a subgroup has at most 4 elements (`slack_not_affine`). Exhaustive
  computation on the selected rule (ring `L = 4`, `q = 3`, holder sites 0–1, target site 2,
  `W = [3, 5]`): `α_W = 36`, largest compatible coset `27 = 3^3`.
- **RC4, ring formula: OPEN.** Strongest kernel result: for every even `L` and odd `q`,
  `c*({qL/2}) = 0` for the one-site holder and the antipodal one-site target
  (`ring_half_turn_free`, from `ObsFound.ring_half_turn`). Exhaustive exact computation: the
  formula `c*(W)/log q = min(L, |W|−1)` if `qL/2 ∈ W`, else `min(L, |W|+1, max_{t∈W}|t − qL/2|)`,
  matches on all 11,758 windows of the feasible run for `q ∈ {3, 5, 7}`, `L ∈ {4, …, 14}`
  (`q = 7` to `L = 12`), and the feasible run is exactly `[L/2+1, qL−L/2−1]` in each of those cases.
  The formula and the run are not kernel-proved.
- **RC4, line: OPEN.** The plan's rule for `RUN` requires a kernel proof of growth for every
  no-slack `|R| = |T| ≤ 2`; the kernel proves growth in index form, for whole-site targets.
  Strongest kernel results: under the selected second-order rule on the line `ℤ` over a finite `Q`,
  for any finite set of target sites, any holder containing a slot of site `k`, and `n` consecutive
  times whose right-edge sites `k + u` are medium sites, every subgroup of the medium invisible to
  the holder over those times has index at least `|Q|^n` (`line_run`). For the one-site holder
  (both slots of `k`) over `W = [u₀+1, u₀+1+w]`, with the left-edge site `k − u₀` and the
  right-edge sites medium sites, `K_W` has index exactly `|Q|^(|W|+1)` (`line_pair_exact`). Not
  kernel-proved: the identification of these indices with `c*` (RC2 on the finite cone medium that
  `line_box` gives, composed on paper, section 5 D-4); feasibility (`A_t` invertible for
  `t ≥ |d|+1`, computation only); one-slot targets (`|T| = 1`); the mirror case `d < 0` at window
  start `|d|+1`. Exhaustive computation on a ring of 48 sites before wrap (`q ∈ {3, 5}`, target
  distance `1, 2, 3` on both sides): cost `(|W|+1) log q` on 1,852 windows from `t = |d|+1`; target
  block singular for `t ≤ |d|`.
- **RC3: COUNTER** (kernel counterexample). With the holder disjoint from the target (plan section
  2), H-CAGE's "if" direction fails in reading D1: the identity update has a permutation cage around
  any holder and target, and every holder disjoint from the target has `α_W = 0` on every nonempty
  window (`identity_cage_no_record`). More generally, a holder inside a finite permutation cage
  reads at every multiple of the cage's period what it read at time 0 (`permCage_return`), so with
  the holder disjoint from the target every window containing such a time is infeasible
  (`permCage_no_record`): cages bound the window length, not the cost. In the additive class the
  left side of H-CAGE never holds for a no-slack holder: for any additive bijective update of `T ×
  Z`, any carrier `Z`, a holder disjoint from the target with a finite-index invisible subgroup over
  `[s, ∞)` cannot keep the target block injective at every `t ≥ s` (`add_no_bounded_eternal`);
  bounded window indices are equivalent to that finite index (`bounded_index_iff`). Reading D2
  therefore also fails in its "if" direction (the identity has D2 cages). A related equivalence,
  both directions kernel-witnessed (`Kinf_finite_iff_cage`): the holder's readings from `s` on have
  a finite-index joint invisible subgroup iff some finite-index subgroup `N` with `φ⁻¹ N = N`
  carries readings that vanish from `s` on. It characterizes bounded readout of the medium, not
  retention, and is the classical analogue of information-preserving structures (Blume-Kohout, Ng,
  Poulin and Viola 2008); no novelty is claimed for it.
- **RC5: OPEN.** Computation only (line proxy, `q = 3`, holder sites 0–1, target site 3): the best
  affine projection of the two-site holder onto two coordinates, chosen greedily per time, costs
  the same as the no-slack one-site holder on every window tested (19 windows). This is an upper
  bound on the slack cost; RC2's slack refutation shows that non-affine compatible sets can be
  larger, so it does not decide RC5.

## 2. Definitions fixed before RC3 execution

The plan (section 5, H-CAGE) requires "fixed boundary class" to be defined before execution and
does not define it. Fixed here (commit `a6c4fa062`), before any RC3 kernel statement or computation
was run:

- **D1 (cage, region form).** A finite region `C` of the carrier with `T ∪ R ⊆ C`, a finite set
  `∂` of sites outside `C`, and a set `B` of configurations of `∂` (the fixed boundary class), such
  that for every configuration `x` with `x|∂ ∈ B`: `(φ x)|∂ ∈ B`, and `(φ x)|C = F (x|C)` for one
  map `F` of the configurations of `C`. A *permutation cage* has `F` bijective.
- **D2 (cage, observable form, additive dynamics).** A subgroup `N` of the carrier of finite
  index with `φ N = N`, such that the holder's readings from time `s` on vanish on `N` (they
  factor through the finite quotient by `N`). D1 with `F` additive and `B` a subgroup gives D2.
- **D3 (bounded-cost retention over unbounded windows).** For one holder and target: some `s`
  and `c < ∞` with every window `[s, s + w]` feasible and `c*([s, s + w]) ≤ c` for all `w`.

H-CAGE is tested in both readings: D3 for some holder iff a D1 cage; D3 for some holder iff a D2
cage (additive class). Holder and target are disjoint (plan section 2: the holder's own initial
state is medium). In the kernel, D1 is the abstract `PermCage` (the cage coordinate evolves by a
permutation on an invariant class) and D2 is the right side of `Kinf_finite_iff_cage`.

## 3. Controls

`comp/retcost.py` prints verdict lines only when every control is green; `lean/RetCost.lean`
carries the kernel controls.

| Control | Form | Result |
|---|---|---|
| K-ID | reading D-1 (holder = target, outside plan section 2): kernel `control_K_ID`; computation, identity update, every window | green |
| K-SHIFT | pure shift, by direct simulation: the target value reaches holder sites `1..r` exactly at `t ≤ r` (the rank computation is not exercised) | green |
| K-BRUTE | `L = 4`, `q = 3`: `α_W` by grouping all media under the integer update equals `q^dim ker B_W` on 28 windows; slack instance `α = 36` of 729 media by exact search, witness re-checked by direct simulation | green |
| K-HT | kernel `ring_half_turn_free` (first half, all even `L`, odd `q`); computation, both halves, `q ∈ {3,5,7}`, `L ≤ 12` | green |
| K-SM | holder pair determines target pair on `ring_window_fwd`'s window | green |
| K-PER | `M^{qL} = 1`, `q ∈ {3,5,7}`, `L ≤ 12` | green |
| K-CONE | kernel `cost_le_cone`; computation, cost never exceeds the medium coordinates within distance `max W` of the holder (on the ring every feasible time exceeds `L/2`, so the cone is the whole medium and the computational check is not restrictive) | green |
| K-REPLAY | two runs of `comp/retcost.py` and two kernel runs byte-identical (SHA-256 in section 8) | green |
| GEN | embedded `L = 4` cage beside an uncoupled 10-site ring: cost at most 4 of 6 cage coordinates over windows inside the cage's feasible run; the outer ring adds zero columns, so invariance under it holds by construction | green |

Hypothesis countercontrols for `add_no_bounded_eternal`: with the holder equal to the target the
invisible subgroup is everything and the target block injective at all times
(`cc_nogo_holder_is_target`); with a non-bijective copy map a disjoint holder keeps an exact record
from `t = 1` on (`cc_nogo_copy`). Both hypotheses are needed.

## 4. What Lean exposed

1. The plan's slack conjecture fails: optimal retention sets need not be affine, already over
   `ZMod 2`, and on the selected rule (exhaustive). The no-slack formula `rank(B_W) log q` is
   therefore not the slack cost, and RC5 cannot be decided by affine projections.
2. A permutation cage returns its holder to the initial reading at the period. A disjoint holder in
   a cage is blind at those times, so a cage cannot support retention over unbounded windows: the
   physical property H-CAGE names (cheap retention inside a closed substructure) has the opposite
   sign for windows longer than the cage period.
3. `no_eternal_record` extends from finite carriers to any carrier in the additive class under
   bounded cost: bounded invisible-subgroup index yields a finite invariant quotient (`Nstat_cage`),
   on which the finite-carrier return argument applies. For a fixed no-slack holder disjoint from
   the target under additive reversible updates, zero-error retention over unbounded windows has
   unbounded window index, hence, where the update is local and the cost is read on the finite cone
   medium (RC2, the composition of D-4), unbounded cost. Retention in one fixed holder is the record
   notion of plan section 2; it is sufficient, not universal (#914 comment 7465392532), and nothing
   here bounds retention by a record that moves between holders.
4. The line's running cost uses only the light-cone edge: the front coefficient of a spike is a
   unit (`line_edge_right`, `line_edge_left`), and the rows are then triangular (`tri_surj`). No
   other property of the selected rule enters the proof; whether the same growth holds for every
   additive nearest-neighbour rule with a unit front coefficient is not formalized.

## 5. Discrepancies with the plan

- **D-1 (K-ID).** As preregistered, K-ID ("uncoupled site: cost 0 for every W") does not hold in
  plan section 2's setting, where the holder's own initial state is medium and the holder is
  disjoint from the target: there an uncoupled site gives `α_W = 0` and `c* = ∞`
  (`identity_cage_no_record`). K-ID is run with the uncoupled site as its own holder
  (`g_t(a, z) = a`), a check of the decoder and cost computation outside section 2's setting; no
  verdict uses that configuration. RC3's counterexample uses section 2's disjointness: a holder
  allowed to contain the target, taken equal to a permutation cage, retains on every window at no
  cost beyond confining the boundary to its class.
- **D-2 (H-CAGE).** "Fixed boundary class" was undefined; D1–D3 (section 2) were fixed before RC3
  execution.
- **D-3 (computation, before any verdict).** The first control run printed K-HT red: the script's
  medium omitted the holder's own initial state, contrary to plan section 2, which makes it medium
  (cost `L − 2` instead of `L − 1` at `n = L`). The medium was corrected to the plan's definition;
  no control, target or decision rule changed. The slack instance's exact independent-set search
  was replaced by a colouring-bound branch and bound because the plain search had not finished
  after 20 minutes; the control (exact search on one slack instance) is unchanged, and a second
  exact run without the symmetry reduction, outside the record, also gave 36. The K-CONE count was
  rewritten to count medium coordinates within distance `max W` of the holder before the run.
- **D-4 (RC4 line).** The index results rest on `line_run` and `line_pair_exact` (index form),
  `line_box` (the readings over `W` depend only on sites within `max W` of the holder) and RC2 on
  the resulting finite medium; the restriction of the medium to that finite cone is a paper step not
  assembled as one kernel statement. Under the plan's rule the verdict is therefore OPEN.
  Feasibility on the line (`A_t` invertible for `t ≥ |d|+1`) is computational only.
  `line_pair_exact` does not cover a target at `d < 0` for the window starting at `|d|+1` (its
  mirror case is not formalized), and `line_run` treats targets of whole sites.
- **D-5 (RC2 slack).** The kernel instance is abstract (not an iterated bijection); the
  selected-rule instance is exhaustive computation, not kernel.
- **D-6 (RC1 cone form).** The cone bound is stated for any product split `Z ≃ Z₁ × Z₂` with the
  readings depending only on `Z₁`.

## 6. Classification (§A.31)

- NEW: the additive no-go for bounded-index retention by a fixed disjoint holder over unbounded
  windows on any carrier (section 4 item 3), and the cage-return obstruction (item 2).
- NEW for the programme: non-affine optimal retention sets, abstract (kernel) and on the selected
  rule (computation); that optimal zero-error codes need not be linear is classical in coding
  theory.
- ELABORATING: RC1 and RC2 (no slack); the corrected equivalence `Kinf_finite_iff_cage`.
- CONFIRMING: the ring formula and the line formula by exhaustive computation; the line's growth
  in index form (kernel).

## 7. Open items

- RC4 ring formula and feasible run: kernel proof.
- RC4 line: one kernel statement for `c*` on the cone medium; kernel feasibility; one-slot targets
  (`|T| = 1`); the mirror case `d < 0` at window start `|d|+1`.
- RC5: the slack cost on the line and the ring.
- RC3 outside the additive class: whether a non-additive bijective local update admits bounded-cost
  retention over unbounded windows.

## 8. Off-`main` references (§A.42 item 8)

| Reference | Claim it is attached to | Classification |
|---|---|---|
| MEAS-REC M2(w), branch `research/meas-rec-914-20261206` at `3751555b` | record notion of plan section 2 | provenance: restated (retention at every time of `W`, one decoder per time); no code or result imported |
| HMT `d1ba2697`, MEAS-EXIST `a19d9842` | plan sections 13–14 | provenance |
| #914 comment 7463632907 (arranged configurations admissible) | scope of `c*` | provenance: no result uses it |
| #914 comment 7465056591 (owner direction 4) | plan section 2 | provenance |
| #914 comment 7465392532 (same-holder retention sufficient, not universal) | scope of every verdict (fixed holder) | provenance: no result uses it; it limits the negative results to a fixed holder |
| #1794 comment 7465396644 | the plan | support on `main` once landed: `PLAN.md` here, verbatim |
| `ReadinessBudget.lean`, `ObsFoundRecord.lean` | RC1 link, K-HT | support on `main` at `2f8544bbd` |

## 9. Recipe and digests

Kernel, from `verification/lean-mathlib` at `2f8544bbd` with its packages built (`OIBridge`
unchanged since `4a2c1d9b`), with `OUT` an empty directory:

```sh
LP="$(lake env printenv LEAN_PATH):$OUT"
R=../programmes/oi-qm/reconstruction
(cd $R/readiness-budget-1794-20261206/lean && LEAN_PATH=$LP lean --root=. -o $OUT/ReadinessBudget.olean ReadinessBudget.lean)
(cd $R/observer-foundations-1794-20261206/lean && LEAN_PATH=$LP lean --root=. -o $OUT/ObsFoundRecord.olean ObsFoundRecord.lean)
(cd $R/ret-cost-1794-20261207/lean && LEAN_PATH=$LP lean RetCost.lean)
```

Expected: exactly `lean/RetCost.out` (one axiom line per theorem, no other output). Computation:
`python3 -I comp/retcost.py` prints exactly `comp/retcost.out` (about 2 min).

| File | SHA-256 |
|---|---|
| `PLAN.md` | `42a07f758eb8ba8d74f9daeb58e7b93da9723427ddb1ba04dce81f109631342d` |
| `lean/RetCost.lean` | `6750c64ad00b78712e56b958473b35f355ea1b9efdf1ed997f61420c9e6c5099` |
| `lean/RetCost.out` | `9e91f31d85b44dd2d7e0808c8efb2f818c2dc001ebb4de7f21db0aa7f6ed6ac3` |
| `comp/lin.py` | `7054158a3b9ed62d3a37003dac8a0c5552573695184b734f04ca620107ddccc3` |
| `comp/retcost.py` | `0a89d323f52533ae51ffc28012d65ea1fe0668bfcad8678453c822358242d95a` |
| `comp/retcost.out` | `9d3686f17dd44d7f7ed44e42ab71dc1d4225f8820d896add9b737c687ea88680` |
