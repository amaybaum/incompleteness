# OI-POSTQM-1060 stage 1: result

Goal link (§A.47): as in `PLAN.md` (lane 5, #1060, BELL-SEL and BELL-QSET, under #868; #914 row 16).
Stage 1 decides T1, T2 and T2-H of `PLAN.md` §3 under its decision rule (§4); stage 2 (T3, T4) is
not part of it. Resumed past a disk-space stop by owner decision (`amaybaum`, #914 comment
7482199278, 2026-12-07T12:35:32Z): "OI-POSTQM may speed up its T2-H search within the same
15-minute limit and the same method." Verification status: kernel files compiled locally, controls
green; independent non-author result review pending; accountable Issue #1060.

## Verdicts (§4)

- **(b0) BELL-LOCAL, P = {ROB}.** Under ROB, every native law on the support is Bell-local
  (kernel: `rob_iff_local`, `rob_chsh_le_two`); a value above 2 requires no-signalling at a
  fine-tuned law only. Composition of known results (Valentini 2002; Wood and Spekkens 2015); the
  sharp companion `admixture_sig` gives signalling ε under admixture ε.
- **(b0) BELL-LOCAL, P = {A5, kick settings, NS-hist}.** Under A5 with kick settings and NS-hist,
  every herald-conditioned native law has |S| ≤ 2, for any herald set (kernel: `a5_cell_bound`,
  `herald_factors`; single-value herald under NS-obs: `a5_single_herald_bound`); a value above 2
  requires a several-value herald without NS-hist, or a rule that is not additive. Composition of
  NPREP's `coset_chsh_le_two`; agrees with Main §3.3 (option (a)'s update is not linear).
- **T2-H: UNDECIDED.** The preregistered exhaustive search does not complete within the 15-minute
  limit (measurement below). Whether a several-value herald under A5 with NS-obs alone realizes a
  non-coset law with |S| > 2 is open; so is whether the A5 (b0) verdict extends from NS-hist to
  NS-obs alone.
- **(a) BEYOND-Q, (b) QBOUND:** not assessed in stage 1 (T3, T4 are stage 2).

## Kernel (T1, T2)

`lean/PostQM.lean` (429 lines; stop at 450), with `lean/PostQM.out` its `#print axioms` output: 14
theorems, each depending only on `[propext, Classical.choice, Quot.sound]`; no `sorry`, `admit` or
`native_decide`. Direction witnesses (§A.34):

| statement | ⇒ | ⇐ |
|---|---|---|
| T1 `rob_iff_local`: ROB at a law iff every support state has a local table | `rob_imp_local` | `local_imp_ns_all` |
| T2 `pad_transfer_iff`: uniform coset law with additive kick response: NS-obs iff a local model | `pad_local_model` (with `pad_witness`) | `pad_local_imp_ns` |

Bounds: `rob_chsh_le_two` (outcome functions into [−1, 1] that may depend on the local setting),
`pad_chsh_le_two` (fixed outcome functions), `a5_cell_bound`, `a5_single_herald_bound`, and the T2-H
certificate `stab_local_chsh` (a law invariant under translations carrying the remote shifts gives
|S| ≤ 2 for setting-dependent outcome functions). Instance of T1's hypotheses: `t1_instance`.

## Controls (§5)

`comp/controls.py`: CONTROLS GREEN (exit 0, 80 s). K1 classical control: 65536 kick pairs, max
CHSH 2. K2: W fails CONE, ROB, A5, (x) and (xi)'s translation clause; bias 1/100 on two states
gives CHSH 76/25 and 4 with signalling 1/50; the one-time-pad law has NS-obs and CHSH 4 and fails
NS-hist. K3: W at CHSH 3 and 4. K4: admixture identity at every support state. K5: 256 tables, 16
local. K6: T2's local model reproduces 2274 P4 boxes exactly. Named instances of the hypotheses of
`a5_cell_bound` / `a5_single_herald_bound` and of `pad_transfer_iff`.

## T2-H measurement

`comp/t2h.py` runs the controls above, then C1 (double description on the Birkhoff cones of order 3
and 4: 6 and 24 rays) and C2 (linearity, 246 ring–rule pairs), then the search: 8704 (Z_4) and 13600
(Z_5) combinations in 909 types. Run on this commit (wall 901 s, exit 1): controls, C1 and C2 pass;
the search stops at the limit with 713 of 909 types done (instances: Z_4 198736, Z_5 159424), 94810
distinct vertex evaluations, no realization and 1960832 undecided (instance-weighted counts), and
prints `T2-H VERDICT: UNDECIDED`. Controls C3–C8 run after the search and were not reached; the
counts are diagnostics, not a verdict over them.

The undecided count shows a second limit: vertex laws whose readout alphabets exceed 12 values on
both wings are not evaluated (example: Z_4, ring (6, 3, 3), F_i = c_(i+1), herald site 2, arranged
sites 0, 3 and 4, remote shifts (0, 1) and (0, 0): a vertex law on 256 states), so under the
preregistered rule this space can return REALIZED or UNDECIDED but not NOT REALIZED, whatever the
time allowed.

Cause: the vertex sets are too large for exact per-vertex evaluation in the limit. Single cones
reach 3125 extreme rays (5^5), type 841 alone 109,375; distinct vertex evaluations exceed 346,778
by type 800 of 909. Speed-ups within the same method (exact vertex enumeration, exact evaluation):
evaluations memoized on their full input; the double description preceded by exact reductions
(forced zeros, merging of variables tied by w_u = w_v, splitting into blocks), which agreed with the
plain double description on all 3568 of 3800 distinct cones it solved within 1 s (0 mismatches);
stabilizer and coset tests replaced by equivalent forms, checked against their pairwise reference
forms by control C8. A quotient of the vertex sets by symmetry would be a change of method and is
not made.

## Discrepancies

1. `PLAN.md` §3 and §5 (K2) attribute the one-time-pad law to NPREP `6dbe6c5b`. It is NLREACH's K5
   and REACH-NS's K4; NPREP's C2 is a PR coset law, which fails NS-obs.
2. `a5_cell_bound` needs less than NS-hist: no-signalling in the single cell, containing the
   reference state, of any record that refines the herald. The hypothesis that the herald fires
   there was unused and is removed.
3. CHSH is computed with outcome functions that may depend on the local setting; values with fixed
   functions are reported alongside.
4. T2-H's rules are F_i = α c_(i−1) + β c_(i+1), with no own-site term, as (xi) requires.

## Reproduction

From the commit that adds this file: `python3 comp/controls.py` (expected `CONTROLS GREEN`, exit
0); `python3 comp/t2h.py` (expected: controls, C1 and C2 pass, then the time-limit abort above).
Lean: `lake env lean lean/PostQM.lean` with NLREACH's `NLReach` and NPREP's `NPrep` on the search
path (run with Lean v4.33.0 and the Mathlib repository's revision `db584cd6`); expected output
`lean/PostQM.out`.

## References off `main` (§A.42 item 8)

As in `PLAN.md` §7: NLREACH `bc9caaa4`, REACH-NS `ee047804` and NPREP `6dbe6c5b` are support off
`main` for the imported kernel results and for W; this branch descends from them and lands no
earlier. Issue comments are provenance; the owner decisions quoted above are quoted with author and
time.

## Remediation

T2-H stays open (#1060). What would resolve it: a search that completes within the limit, which
needs a quotient by the symmetries of the vertex sets and an exact evaluator for alphabets above 12
values (changes of method, needing owner approval), or a proof. The kernel results need the independent result review and a CI build.
