# OI-POSTQM-1060 T2-H follow-up: result

Goal link (§A.47): as in `PLAN.md` (lane 5, #1060, BELL-SEL and BELL-QSET, under #868; #914 row
16). The unit decides whether stage 1's A5 verdict extends from NS-hist to NS-obs alone for
several-value heralds. Execution approved by the owner (`amaybaum`, #914 comment 7488341164):
"Approve the corrected search implementation, bounded Lean proof attempt and conditional
computation. Retain H6, the stage-1 class, as the main scope. Record the intermediate
translation-invariant class as a potential successor, not an additional execution target."
Verification status: kernel file compiled locally, fixture controls and pre-search controls green;
independent non-author result review: accept with fixes, the fixes applied in this text; next step:
owner decisions on the questions below; accountable Issue #1060.

## Verdicts (§5)

- **L-verdict: OPEN.** Proved: `t2h_p1_bound` (fallback P1, under H1–H4), `t2h_ns_imp_inv` and
  `t2h_inv_imp_ns` (T2H-N, both directions, under H1–H4), `t2h_stab_imp_ns` (T2H-S ⇐, readout
  level), the countercontrol `t2h_general_ce` and the instance `t2h_hyp_instance`. Gap: T2H-A under
  H1–H6, that is, the step from NS-obs of a several-value herald law (equivalently, by T2H-N,
  invariance of its class counts under the remote shifts) to a translation symmetry carrying the
  remote shifts (T2H-S ⇒) or to the coset condition of P1, in the stage-1 class. No proved step uses
  H6. T2H-R was not formalized in its `J`, `G₀` form; T2H-N is stated for an abstract additive readout `YA` and record `ρ`, of which the native law is the instance `YA = (regionRec F RA d).comp (leapIter F t)` with the shifts of stage 1's `ro_split` (an instantiation not stated as a theorem in the file).
- **T2-H/2: UNDECIDED.** The corrected search stops at the time limit with 712 of 909 types done,
  no realization and 1718912 undecided vertex evaluations (weighted by combinations), all of kind
  `undecided_eval` (measurement below). Whether a several-value herald under A5 with NS-obs alone
  realizes a non-coset law with |S| > 2 in the stage-1 class stays open.
- **Stage 1's T2-H: UNDECIDED**, cited unchanged (`postqm-1060-20261207/RESULT.md`); nothing in that
  record is edited.
- **H1–H5 without H6 (kernel fact about the class):** `t2h_general_ce` has NS-obs and CHSH 3. A
  proof of T2H-A must use H6. This is a fact about the class H1–H5, not REFUTED.

## Kernel

`lean/PostQMT2H.lean` (343 lines; cap 500), importing stage 1's `PostQM` (with NLREACH's `NLReach`
and NPREP's `NPrep`) unchanged; `lean/PostQMT2H.out` is its `#print axioms` output: six printed
theorems, each depending only on `[propext, Classical.choice, Quot.sound]`; no `sorry`, `admit` or
`native_decide` (finite checks use `decide +kernel`).

| statement | hypotheses | ⇒ | ⇐ |
|---|---|---|---|
| T2H-N: NS-obs of a wing iff its class counts modulo `N_A = YA (K₀ ⊓ ker ρ)` are invariant under the remote shift | H1–H4 (law uniform on `c + K₀`, herald `f ∘ ρ`, additive readout) | `t2h_ns_imp_inv` | `t2h_inv_imp_ns` |
| T2H-S: NS-obs iff invariance under `(p_b + tA_a, tB_b + q_a)` | readout level, any law | open (gap; false under H1–H4 alone by `t2h_general_ce` with `stab_local_chsh`) | `t2h_stab_imp_ns` |

- `t2h_p1_bound` (P1): herald set `f⁻¹(true)` a union of cosets of a subgroup `H₀` of the record;
  each remote kick's effect on the remote wing's complete readout equal to that of an initial
  perturbation in `K₀ ∩ ρ⁻¹ H₀`. Then |S| ≤ 2 for the herald-selected law (outcome functions fixed
  per wing, as `a5_cell_bound`). Composition of NPREP's `weighted_chsh_le_two`; stage 1's
  `a5_cell_bound` is the case `H₀ = 0` with `hist = ρ`.
- `hCount_inv`: the herald-weighted readout law is invariant under `N_A`; T2H-N follows from it. `classCount` sums the herald-weighted count over `K₀ ⊓ ker ρ` and equals `|K₀ ⊓ ker ρ|` times the point count (`classCount_eq`), so it is the class count modulo `N_A` up to a constant factor, and the content of T2H-N beyond the definition of NS-obs is `hCount_inv`.
- `t2h_general_ce`: Z_4, four sites, `F(c) = M c` with
  `M = [[0,2,1,1],[2,0,3,0],[1,2,0,1],[0,1,1,0]]` (zero diagonal; `M 0 1 ≠ M 1 2`, so not
  translation invariant), kicks `(0, 1)` on the pairs of sites 0 and 1 at `t = 0`, complete readouts
  of sites 0 and 1 three steps later from `leapIter`, `K₀` the pair of site 2, herald set
  `{(0,0), (0,1), (1,1), (1,2)}` (not a coset): NS-obs of both wings, and CHSH `12/4 = 3` with fixed
  outcome functions (`ceFA` is −1 on `(2,3)` and `(3,1)`, `ceFB` −1 on `(1,3)` and `(2,0)`, both +1 elsewhere). The readout table
  is checked against the update (`ce_table`). This re-derives the plan reviewer's countermodel.
- `t2h_hyp_instance`: Z_4 ring of four sites, `F_i = c_(i−1) + c_(i+1)` (H6), wings 0 and 2, two
  steps, herald site 1 with herald set `{(0,0), (2,0)}`, the other sites arranged at 0, kicks `(0, 1)`
  on both wings: NS-obs holds and B's kick moves A's complete readout (remote shift `(0, 2)`). The
  hypotheses H1–H6 with NS-obs are not vacuous at a several-value herald. The herald set is a
  subgroup of Z_4 × Z_4, so the instance is a coset herald; it does not show that a non-coset
  herald set with NS-obs exists in the stage-1 class.

Lean resources: 9 invocations (cap 30): three rebuilt the imported files from `D` (`PostQM`'s
axioms output identical to `PostQM.out` at `D`), six compiled `PostQMT2H.lean`. Measured wall
time 512 s; one invocation's wall time was not recorded (its output pipe closed early): its Lean
process ran at most 900 s by the per-invocation timeout, and its wait for the lock was not measured
(at most 20 minutes in all by the session log). Total at most 29 minutes (cap 3 hours).

## Search corrections (§4) and controls

`comp/t2h2.py` is a copy of stage 1's `t2h.py` with X1–X3 applied (search space and method
unchanged); `comp/t2h2_fixtures.py` holds the fixture controls. It imports stage 1's `plib.py`,
`controls.py` and `t2h.py` from `../../postqm-1060-20261207/comp/` unchanged.

Expected output of `python3 comp/t2h2_fixtures.py` (about 30 s, exit 0), every line `PASS`:
- X1 control: the fixture (one herald vertex, |S| = 3, coset support; no other vertex above 2) is
  `undecided_coset_above2` and the verdict function gives UNDECIDED. Countercontrol: the stage-1
  logic, transcribed with its source lines (`t2h.py` lines 396–424 and 530–539 at `D`), gives
  `coset_support_above2` and NOT REALIZED. Amended C6 on a constructed instance (the fixture's
  vertex record over the count space of the four readout points of `t2h_general_ce`, where a
  non-coset NS-obs herald law has |S| = 3, `b = 3`): passes under the corrected classification and
  fails under the stage-1 classification. The vertex records are the fixture's, not vertices of
  that instance, so this is a test of the C6 predicate, not an end-to-end test of the search on an
  instance with the defect. In this search a vertex with coset support is uniform on the coset and
  so stab-certified (the C3 and C4 note below), so no instance of the search has a coset-support
  vertex above 2.
- X2 control: the review instance (Z_4, ring (6, 3, 3), α = 0, β = 1, herald site 2, arranged sites
  0, 3, 4, remote shifts (0, 1) and (0, 0)), built through the stage-1 pipeline: 256 states, 16
  readout values per wing, one ray (1, 1), `chsh_box` None, `stab_cert` True; `undecided_eval` in
  the stage-1 order, `stab_certified` in the corrected order. Countercontrol: one weight changed,
  `stab_cert` False, `undecided_eval`.
- X3: each of the mutants `is_coset` ≡ True, ≡ False, `stab_cert` ≡ True, ≡ False fails C8, and
  `stab_cert` ≡ True fails X2's countercontrol.
- C8 (also run by `t2h2.py` before the search): on 3000 seeded laws (1000 uniform on a coset, 1000
  invariant under a translation carrying the remote shifts), the fast tests agree with their
  reference forms; `is_coset` True/False 1317/1683, `stab_cert` True/False 1434/1566.

## T2-H/2 measurement

`python3 comp/t2h2.py` was run once on commit `27164a5c` (wall 853 s, exit 0). Before the search:
K1–K6 of stage 1 (`controls.py`, unchanged), C1, X1–X3 and C8 pass (198 s); then C2 passes and the
search covers 8704 (Z_4) and 13600 (Z_5) combinations in 909 types. It stops at the time limit
(checked between types once 840 s have passed since the start of the program, as in stage 1) with
712 of 909 types done. Over the types done:

| | instances | R1 (kernel-certified) | vertices | stab-certified | bounded | realizations | undecided (evaluation) | undecided (non-herald) | undecided (coset, above 2) |
|---|---|---|---|---|---|---|---|---|---|
| Z_4 | 198736 | 178878 | 133054 | 51614 | 74528 | 0 | 6912 | 0 | 0 |
| Z_5 | 159324 | 147052 | 1779504 | 43504 | 24000 | 0 | 1712000 | 0 | 0 |

Vertex counts are weighted by the type's number of combinations; 82310 distinct vertex evaluations.
C3 (5022 distinct stab-certified vertices evaluated, each |S| ≤ 2), C4 (5022 distinct vertices
uniform on a coset, each |S| ≤ 2), C5 (600 laws) and amended C6 (294 brute-forced instances) pass
over the types done; C7 had no witness to re-simulate. C3 and C4 examine the same vertices: in
the NS-obs cones of this search a vertex is stab-certified exactly when it is uniform on a coset
(an extreme ray invariant under a translation group carrying the remote shifts is uniform on one
coset of it, and a uniform coset law with NS-obs has such a stabilizer), so their equal counts are
one check, not two. The independent result review's scan without CHSH evaluation, over the first
713 types in build order (94810 distinct vertices), found the two sets equal (6154 vertices each)
and no vertex with coset support and non-uniform weights; 5022 is the subset that `chsh_box` could
evaluate. The verdict printed is
`T2-H/2 VERDICT: UNDECIDED (the search exceeds the 15-minute limit; ...)`.

Compared with stage 1 (713 types, 1960832 undecided), the X2 order certifies vertices that stage 1
left unevaluated; every remaining undecided vertex is one whose readout alphabets exceed 12 values
on both wings and which `stab_cert` does not certify, almost all over Z_5. No evaluated vertex in
the types done has |S| > 2. These counts cover part of the space and are not a verdict.

## Literature (Step 4)

No result was found on Bell correlations of herald-selected laws in additive (linear) cellular
automata or finite-field linear dynamics under no-signalling of the readouts alone. Related: 't
Hooft's cellular-automaton discussion of Bell's argument (arXiv:0908.3408) and the post-selection
literature (Branciard, arXiv:1010.1178: post-selected local correlations form a polytope larger than
the local one when the selection depends on the settings). The herald here is a pre-setting record
and does not depend on the settings. In `t2h_general_ce` the remote kick changes a wing's complete
readout for individual herald values, while the herald-selected marginals do not change (NS-obs);
the selection does not depend on the settings.

## Discrepancies and deviations

1. The plan names T2H-R as an expected identity; it was not formalized. T2H-N is proved for an
   abstract additive readout and record in the form `hCount`/`classCount`, which does not need it;
   its instantiation to the native law is by stage 1's `ro_split` and is not a theorem of the file.
2. The amended C6's defect instance is constructed by pairing the X1 vertex records with a count
   space, as stated above; it tests the C6 predicate only, since no instance of the search has a
   coset-support vertex above 2.
3. On a time-limit stop, C3–C6 are reported over the types completed; stage 1 did not reach them.
4. The plan's Lean command (`lake env lean` in the shared environment under its lock) was run with
   the environment's `LEAN_PATH` extended by a local directory holding the three imported files
   rebuilt from `D`.

## Potential successor (owner decision, not an execution target)

The intermediate class between H1–H5 and H6, translation invariance without the ring restriction,
is recorded as a potential successor target. The available facts bearing on the owner's question
of which additional physical property makes the difference: the countermodel at CHSH 3 departs
from H6 both in translation invariance (`M 0 1 ≠ M 1 2`) and in coupling range (`M 0 2`, `M 2 0`
and `M 3 1` couple sites that are not neighbours on the four-site ring); in the stage-1 class, no
evaluated vertex in 712 of 909 types exceeds 2, and 1718912 vertex evaluations in those types were
not completed. Neither establishes translation invariance, or any other single property, as the
deciding one.

## Owner questions

Research expansion is paused; each item needs its own authorization.

1. Change of method for T2-H in the stage-1 class: whether to authorize an exact evaluator for
   readout alphabets above 12 values on both wings, or a quotient of the vertex sets by symmetry,
   to evaluate the vertices the time-limited search left undecided.
2. Successor class: whether to authorize a unit on the class between H1–H5 and H6 (translation
   invariance without the restriction to the stage-1 rings and rules), recorded above as a
   potential successor.

## Reproduction

From the commit that adds this file: `python3 comp/t2h2_fixtures.py` (expected `FIXTURES GREEN`,
exit 0); `python3 comp/t2h2.py` (expected: every pre-search control passes, then on a machine no
faster than the one used, the time-limit stop and UNDECIDED; where it stops depends on the
machine, and the counts of the measurement table are reproduced only by a run that completes the
same 712 types). Lean: `lake env lean lean/PostQMT2H.lean` with stage 1's `PostQM`, NLREACH's `NLReach` and
NPREP's `NPrep` on the search path (Lean v4.33.0, Mathlib revision `db584cd6`); expected output
`lean/PostQMT2H.out`.

## References off `main` (§A.42 item 8)

| reference | claim | classification |
|---|---|---|
| stage-1 head `410e59ff`: `PostQM.lean` (`nCorr`, `ro_eq`, `leap_bijective`, `stab_local_chsh`), `t2h.py`, `plib.py`, `controls.py` | kernel imports; base and pipeline of `t2h2.py` and the fixtures; K1–K6 | support off `main`; this branch descends from it and lands no earlier |
| NPREP `6dbe6c5b`: `weighted_chsh_le_two`, `corrW`, `leapIter`, `regionRec` | `t2h_p1_bound`, the update in `t2h_general_ce` and `t2h_hyp_instance` | support off `main`, ancestor of `D`, as above |
| NLREACH `bc9caaa4`: `upd_bijective` (through `leap_bijective`) | `t2h_p1_bound` | support off `main`, ancestor of `D`, as above |
| stage-1 `RESULT.md` at `D` | stage-1 verdict cited; X1–X3 defect statements | support off `main`, as above |
| plan reviewer's countermodel computation | none: `t2h_general_ce` re-derives it in the kernel | provenance |
| result review's scan of the C3 and C4 vertex sets | the stated equality of the two sets; the argument in the text carries the claim | provenance |
| #914 comment 7488341164, #914 comment 7487438236 | authorization and direction | provenance; quoted with author |
| Main §3.3, ledger (xi), (xiii), Lemma 3 | the class H1–H6 | support on `main` |

## Remediation

T2-H stays open (#1060). What would resolve it: a proof of T2H-A in the stage-1 class (the gap
above), or an evaluation of the remaining vertices, whose readout alphabets exceed 12 values on
both wings; an exact evaluator for such alphabets or a quotient of the vertex sets by symmetry would
be a change of method needing owner approval. The kernel results need a CI build.

Resources: unit wall time about 1 hour 10 minutes (cap 6 hours); one search run (853 s); Lean as
above; one sparse worktree.
