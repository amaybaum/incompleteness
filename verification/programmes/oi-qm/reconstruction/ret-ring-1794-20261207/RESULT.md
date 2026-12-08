# RET-RING (#1794, #1147): result

**Status.** Execution record of `PLAN.md` in this directory (the plan of #1794 comment 7478012233,
verbatim). Authorization: "Execute (Recommended)": "Run as posted on a research branch from
RET-COST's head, Lean-first, one independent result review, no merge, no posit or Main change."
(owner `amaybaum`, 2026-12-07T09:43:53Z, #914 comment 7478036302; the same decision at
2026-12-07T09:43:56Z, #1794 comment 7478037470). One independent non-author result review returned
ACCEPT WITH FIXES; its fixes are applied in this head. No posit-ledger entry changes. Kernel file
`lean/RetRing.lean` (2,673 lines), namespace `RetRing`, importing RET-COST's `RetCost.lean`, Lean
v4.33.0 with Mathlib and `OIBridge` at `main` `2f8544bbd283031068d58b85402967915ad7ea9e`; no
`sorry`, `admit` or `native_decide`; every reported theorem's axioms are among `propext`,
`Classical.choice`, `Quot.sound` (`lean/RetRing.out`, 36 theorems, no other output). Selected-rule
results, read as statements about OI's substratum, are conditional on posit-ledger items (viii),
(x), (xiii); the general-rule results (RL1, RL3, RR3) are statements about the update class named
in each.

## 1. Verdicts (plan section 6, generated over green controls)

The lines below transcribe the verdict lines `comp/retring.py` prints from the kernel report and
the computations (`comp/retring.out`, which also carries the control, `KERNEL` and
`KERNEL WEAKENING` lines).

- RL1 proved (K): for F = a s + b s⁻¹ + c, holder k, target k + d (d ≠ 0), every window on which
  every A_t is injective, c*(W) = (|W| + 1) log|Q|; feasibility forces W ⊆ [|d| + 1, ∞); hypotheses
  finite commutative ring Q, no unit hypothesis; ≤ for every medium; ≥ for every medium containing
  [k − M, k + M] less the target; injectivity of A_t forces |d| + 1 ≤ t for nontrivial Q; names
  `line_cost_le`, `line_cost_ge`, `line_feasible_ge`.
- RL2 proved (K): for the selected rule A_t is bijective iff t ≥ |d| + 1; hypotheses any commutative
  ring Q (⇒: Q nontrivial), d of either sign; names `line_feasible_of_ge`, `line_ge_of_feasible`.
- RL3 proved (K): with c = 0 and one-coordinate holder and target, α_W = 0 (c* = ∞) on every window
  containing two consecutive times; hypotheses commutative ring Q, nontrivial; a site group with a
  parity map onto ZMod 2 sending the step to 1 (the line; rings of even length); names
  `one_slot_infeasible`, `one_slot_line`, `one_slot_ring`.
- RR2 proved (K): on the ring of length L = 2h, A_(t+2) is bijective iff u_(t+1), or u_t and
  u_(t+2), by parity, are units; u_n = 2 m_n with m_n a natural number; A_0, A_1 are not bijective;
  hypotheses any commutative ring Q (`ring_small`: Q nontrivial), h > 0; names `feasible_of_units`,
  `units_of_feasible`, `counts_even`, `ring_small`.
- RR2 proved (K): A_T is bijective iff T mod qL lies in [L/2 + 1, qL − L/2 − 1]; hypotheses odd prime
  q, h > 0; names `run_of_mem`, `mem_of_run`, `run_iff`.
- RR2 proved (K): for odd q the feasible set in one period is an interval when q is prime, and is not
  an interval when q is composite; hypotheses odd q > 1, h > 0; names `run_interval_of_prime`,
  `run_gap_of_composite`.
- RR3 proved (K): for an additive update commuting with an action of a group G on the coordinates and
  a G-invariant additive holder reading, c*(W) ≤ (number of G-orbits meeting the medium) log|Q| on
  every feasible W; hypotheses finite additive group Q, finite coordinate set, any group G; no
  condition on q; names `sym_cap`.
- RR1 open: strongest proved weakening: c*(W) ≤ min(L, |R(W)| − |R(W) ∩ {T* − 1, T*}|) log q
  for every even L ≥ 2, odd q, every window [m, M], m ≥ 1, on which every A_t is injective
  (`ring_cost_le_gen`), in particular every window of the feasible run for odd prime q
  (`ring_cost_le`); equality for L ∈ {4, 6}, q ∈ {3, 5}, every window of the run
  (`ring_cost_4_3`, `ring_cost_4_5`, `ring_cost_6_3`, `ring_cost_6_5`); c*({T*}) = 0
  (`control_K_HT`); cost (|W| + 1) log q forces |W| + 1 ≤ L and R(W) disjoint from {T* − 1, T*}
  (`of_ring_full`); the edge identity y_t − y_(t−2) = x₁(t) + x₁(−t) − x₀(t − 1) − x₀(1 − t) for
  t ≥ 3 (`edge_identity`); the formula equals RET-COST's form (`formula_equiv`); target
  hypotheses even L ≥ 2, odd prime q; names `ring_cost_le`, `ring_cost_ge` (targets;
  `ring_cost_ge` not proved).
- Line: RUN; kernel for every finite commutative ring and every rule a s + b s⁻¹ + c (RL1), the
  selected rule (RL2); computed rules over GF(3), GF(5), Z/9.
- Ring: open; kernel for the upper bound at every even L, odd q; equality at L ∈ {4, 6},
  q ∈ {3, 5}; computed L ≤ 12.

Computations (X, within the sizes computed only):

- RR1: 4,486 windows of the feasible run (q = 3: L ≤ 12; q = 5: L ≤ 10; q = 7: L ≤ 8); the rank
  equals min(L, |R(W)| − |R(W) ∩ {T* − 1, T*}|) on all; RET-COST's form agrees for L ≥ 4; the
  feasible set in a period is exactly [L/2 + 1, qL − L/2 − 1].
- RR2: q ∈ {3, 5, 7, 9, 15, 21, 25, 27, 4, 6}, L ∈ 2..8, t < 2qL: A_t's entries are the counts u_t,
  −u_(t−1) (even), det A_t = u_(t−1)² − u_t u_(t−2), the feasible set is periodic in qL and equals
  [L/2 + 1, qL − L/2 − 1] for prime q, is empty for even q, and has gaps for every odd composite q
  tested.
- RL1: 1,580 rules (all a, b, c over GF(3) and GF(5); Z/9 with c ∈ {0, 1, 3}; d ∈ {±1, ±2}), 1,120
  with a feasible time; 11,928 feasible windows, cost (|W| + 1) log|Q| on all; no rule has a feasible
  t ≤ |d|.

No verdict states RR1 for composite q, or RL1 outside the rules a s + b s⁻¹ + c.

## 2. Controls

`comp/retring.py` prints verdict lines only when every control is green; `lean/RetRing.lean`
carries the kernel controls.

| Control | Form | Result |
|---|---|---|
| C-REPLAY | RET-COST `comp/retcost.out` ring and line lines regenerated byte for byte | green |
| C-BRUTE | L = 4, q = 3: α_W by grouping all 729 media equals q^(6 − RR1) on 28 windows | green |
| K-HT | kernel `control_K_HT` (c*({T*}) = 0, every even L, odd prime q, the fact of `ring_half_turn_free`, re-derived from `ObsFound.ring_half_turn` through `giter_leap` (`ring_half_turn_free` itself is not invoked)); computation, the rows y_(T*−1), y_T* vanish on the medium, q ∈ {3, 5, 7}, L ≤ 12 | green |
| K-LINE | kernel `control_K_LINE`: the selected rule is RET-COST's line update (`sel_eq_lineStep`) and the invisible subgroup's index equals that of `line_pair_exact` for the same window, d > 0 | green |
| CC-COMP | q = 9, L = 4: the feasible set in a period is not an interval; RR1 fails on 32 of 66 feasible windows of length ≤ 4 (first W = [3, 5]: cost 3.5 log 9 against 4) | green |
| CC-MUT | RR1 without the R(W) ∩ {T* − 1, T*} term fails on 552 windows, every one meeting T* − 1 or T* | green |
| CC-FRONT | Z/9, d = ±1, coefficient 3 on the far side: feasible t ∈ {2, 3, 4, 8}, 7 windows, cost (|W| + 1) log 9 on all, both orientations; on the target side: no feasible time | recorded, green |
| CC-PARITY | one-slot holder and target, q ∈ {3, 5}, unit a, b: two consecutive feasible times in 0 of 320 cases with c = 0 and in 320 of 320 with c = 1 | recorded, green |
| K-REPLAY | two runs of `comp/retring.py` and two kernel runs byte-identical (SHA-256 in section 8) | green |

## 3. What Lean exposed

1. **RL1 needs no unit hypothesis.** Injectivity of the target block at time t already forces t ≥
   |d| + 1 (`line_feasible_ge`: below the light cone the target block is zero), so the plan's
   fallbacks (a unit target-side coefficient; a and b units; the selected rule) were not needed. The
   unit condition is not dropped but derived: injectivity of any one A_t forces the target-side
   front coefficient (a for d > 0, b for d < 0) to be a unit (`unit_of_feasible`, used by
   `line_cost_ge`), so a rule whose target-side coefficient is not a unit has no feasible window,
   and RL1 is vacuous for it. The upper bound holds for every medium; the lower bound needs only
   that the medium contain the cone [k − M, k + M] less the target. CC-FRONT shows the content: over
   Z/9 a non-unit coefficient on the far side leaves feasible windows, each at cost (|W| + 1)
   log|Q|, while on the target side it leaves none.
2. **RL2's converse needs a nontrivial ring.** Over the zero ring every block is bijective; the
   direction "bijective ⇒ t ≥ |d| + 1" carries `Nontrivial Q`.
3. **RL3 is a parity statement.** The proof uses only a homomorphism from the sites onto ZMod 2 that
   sends the step to 1: with c = 0 the current slot of a one-site spike alternates parity, so the
   target coefficient vanishes at alternate times. It covers the line and every ring of even length
   at once; CC-PARITY shows that c ≠ 0 breaks it.
4. **RR2 over any commutative ring.** The 2 × 2 target block at time t + 2 has entries the walk
   counts u_(t+1), u_t, u_(t+2), each twice a natural number (`counts_even`), and exactly one parity
   class of them is nonzero, so feasibility is a unit condition read off parity (`feas_iff`). For
   q = p prime the counts are units exactly off the multiples of p, which gives the run; for
   composite odd q the least prime factor p < q opens a gap at T₂ = pL − L/2 + 1
   (`run_gap_of_composite`), for every odd composite q, not only the countermodel q = 9.
5. **The RR1 upper bound holds for every odd q.** `ring_cost_le_gen` proves the bound for odd q and
   every window [m, M], m ≥ 1, on which every A_t is injective (composite q included; CC-COMP shows
   the bound is strict there); primality enters `ring_cost_le` only through the
   feasible run. The two ingredients are the reflection cap (with 2 invertible, the reflection
   symmetrization bounds the row space by q^L, `card_range_rhoR_le_L`) and the half-turn (the rows at
   T* − 1 and T* vanish on the medium, transported from `ring_half_turn` by `giter_leap`).
6. **RR3 needs no target preservation.** `sym_cap` bounds the row space by the orbit-constant
   vectors directly, through a symmetrization, without `cost_le_cone`; it requires only that the
   update commute with the action and the holder reading be invariant.
7. **The edge identity follows from the walk counts.** `edge_identity` decomposes the configuration
   into one-site spikes and applies the two-step count recursion `cnt_two`; it does not use
   `leap_cheb`. What the general lower bound still needs is the independence of the edge differences
   together with the two base readings (plan section 4, routes (b) and (c)); this is the plan's named
   "assumption most likely wrong", and it remains open in the kernel.

## 4. Discrepancies with the plan

Recorded, not repaired; no target, control or decision rule was changed.

1. **RR1 fallback entered before 1,500 RR1 lines.** The remaining room under the 3,000-line cap
   could not hold both a general proof attempt of routes (b)–(c) and the fallback instances, so the
   fallback was taken first. RR1 is reported open with its strongest proved weakening; `ring_cost_ge`,
   `forest_indep` and `ring_full_of` are not proved. The edge identity and `formula_equiv` were
   proved afterwards within the cap.
2. **Fallback instances by certificate tables.** The kernel instances are proved by row-offset and
   medium certificates whose row values are triangular with unit diagonal (`ring_cost_ge_cert`),
   checked by `decide +kernel` over integer walk counts (no `native_decide`). The tables were
   generated outside this record and are checked by the kernel; the generator is not part of the
   evidence. Compiling the file peaks at about 10 GB of memory.
3. **RR2 indexing.** The general classification is stated for A_(t+2), with `ring_small` covering
   t < 2; the prime classification (`run_iff`) covers every T.
4. **RR3 route.** `sym_cap` is not derived from `cost_le_cone` (section 3 item 6).
5. **RL2 reflection.** The case d < 0 is covered directly; `line_reflect` was not needed.
6. **K-LINE** holds for d > 0, the orientation of `line_pair_exact`.
7. **`formula_equiv`** carries the hypotheses 1 ≤ qh and 1 ≤ m ≤ M.
8. **Route (a)** of RR1 is proved from the walk counts, not from `leap_cheb` (section 3 item 7).
9. **K-REPLAY** is established by comparing two runs of each program, not by a printed control
   line.
10. **RR3 sharpness.** The plan's "sharp: the ring's reflection gives L" is not derived from
    `sym_cap`; the ring's cap L is proved separately (`card_range_rhoR_le_L`), and attained on
    the kernel instances only.

## 5. Classification (§A.31)

- NEW: RL1 for every rule a s + b s⁻¹ + c over every finite commutative ring with no unit
  hypothesis, closing the gap RET-COST records as D-4 (RET-COST's own RC4 line verdict stands as
  recorded); RR2's composite gap for every odd composite q; RL3 as a parity
  obstruction on any site group with a parity map.
- ELABORATING: RR2 over any commutative ring; the RR1 upper bound for every even L and odd q; RR3.
- CONFIRMING: RR1 equality on the kernel instances and by computation to L ≤ 12; K-HT.

## 6. Open items

- RR1 lower bound (`ring_cost_ge`) for every even L and odd prime q: independence of the edge
  differences and the two base readings away from T* (`forest_indep`, route (c)); with it,
  `ring_full_of`.
- RR1 for odd composite q: CC-COMP shows the formula fails at q = 9; the cost on composite rings is
  not determined.
- RL2 for unit-front rules other than the selected rule.

## 7. Off-`main` references (§A.42 item 8)

| Reference | Claim it is attached to | Classification |
| --- | --- | --- |
| RET-COST `RetCost.lean`, `comp/` (245fe5e7) | cost identity, `lin_alphaW`, line lemmas, `ring_half_turn_free`; C-REPLAY; `comp/lin.py` imported by `comp/retring.py` | support off `main`: closed by landing with or after RET-COST |
| MEAS-MOVE `MeasMove.lean` (b461ae4e) | RR2 proof pattern | provenance: re-proved, not imported |
| SPAN-K plan; #1794 comment 7474031596 | scope; open items | provenance |
| #914 comment 7478036302; #1794 comment 7478037470 | authorization of the execution | provenance (authorization; no scientific claim uses it), quoted in Status |
| #1794 comment 7478012233 | the plan | support on `main` once landed: `PLAN.md` here, verbatim |
| `ObsFoundRecord.lean`, `ReadinessBudget.lean`, `OIBridge.SecondOrderCircuit` | half-turn (`ring_half_turn`), record notion | support on `main` at `2f8544bbd` |

## 8. Recipe and digests

Kernel, from `verification/lean-mathlib` at `2f8544bbd` with its packages built, with `OUT` an
empty directory:

```sh
LP="$(lake env printenv LEAN_PATH):$OUT"
R=../programmes/oi-qm/reconstruction
(cd $R/readiness-budget-1794-20261206/lean && LEAN_PATH=$LP lean --root=. -o $OUT/ReadinessBudget.olean ReadinessBudget.lean)
(cd $R/observer-foundations-1794-20261206/lean && LEAN_PATH=$LP lean --root=. -o $OUT/ObsFoundRecord.olean ObsFoundRecord.lean)
(cd $R/ret-cost-1794-20261207/lean && LEAN_PATH=$LP lean --root=. -o $OUT/RetCost.olean RetCost.lean)
(cd $R/ret-ring-1794-20261207/lean && LEAN_PATH=$LP lean RetRing.lean)
```

Expected: exit status 0 and exactly `lean/RetRing.out` (one axiom line per reported theorem, no
other output, which `comp/retring.py` requires: a kernel log with any other line is refused; about
3 min, peak memory about 10 GB). Computation: `python3 -I comp/retring.py` from `comp/` prints
exactly `comp/retring.out` (about 2 min); it reads `lean/RetRing.out` and RET-COST's `comp/`.

| File | SHA-256 |
|---|---|
| `PLAN.md` | `1fc67700aef452cb40c9b0ba048e1dd85d3a92dff9ed6d5797bc6c678ab5dc6d` |
| `lean/RetRing.lean` | `7e3dcc01521bb1b5661ea6c4edf8a68dbd7119f3710357a4bc0b78b9243a8503` |
| `lean/RetRing.out` | `7586b411d5d6794004f0959180107e030aafb715e42825e56fd6b2dd8f98071e` |
| `comp/retring.py` | `07b85c01a491730bf4de0e461355d9a16e148e542c8de1d03c9657eca876844f` |
| `comp/retring.out` | `22f5b02427282a4dbdee3a01828dee0b4ee063922f23eb9f1ae764e01448aa22` |
